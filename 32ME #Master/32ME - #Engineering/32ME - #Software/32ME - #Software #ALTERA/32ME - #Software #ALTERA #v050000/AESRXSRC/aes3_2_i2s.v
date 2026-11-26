//--------------------------------------------------------------------------------------------------
// (c)2005 Altera Corporation. All rights reserved.
//
// Altera products are protected under numerous U.S. and foreign patents,
// maskwork rights, copyrights and other intellectual property laws.
//
// This reference design file, and your use thereof, is subject to and governed
// by the terms and conditions of the applicable Altera Reference Design License
// Agreement (either as signed by you or found at www.altera.com).  By using
// this reference design file, you indicate your acceptance of such terms and
// conditions between you and Altera Corporation.  In the event that you do not
// agree with such terms and conditions, you may not use the reference design
// file and please promptly destroy any copies you have made.
//
// This reference design file is being provided on an “as-is” basis and as an
// accommodation and therefore all warranties, representations or guarantees of
// any kind (whether express, implied or statutory) including, without
// limitation, warranties of merchantability, non-infringement, or fitness for
// a particular purpose, are specifically disclaimed.  By making this reference
// design file available, Altera expressly does not recommend, suggest or
// require that this reference design file be used in combination with any
// other product not provided by Altera.
//-------------------------------------------------------------------------------------------------


//======================================================================================
//       Module : aes_2_i2s
// This module takes 1 channel of AES signal and convert it to a channel of 
// I2S format.  Channel A/B of AES corresponds to channel L/R of I2S.
// The module resets and restarts itself if the frequency alters too much,
// or if there is no preambles detected in the right places.
// Parity errors are generated accordingly, but would not reset the operation
// and is up to external logics to decide if the channel should be reset
//----------------------------------------------------------------------
`define count_msb 9		// minimum 8 for no 'double_resolution', minimum 9 for 'double_resolution'
`define double_resolution	1  // Needed for 128Khz input sample rate and above.
								// use both positive and negative edges of the clock to sample aes data
							   // using double_resolution would increase jitter tolerance with added logics.
`timescale 1ps/1ps

module aes3_2_i2s #(
	parameter check_aes3_validity_bit = 0	//
	) (
	input reset,
	input	clk_in,		// system clock
	input	aes3_in,	// aes input

	// AES physical status
	output reg aes3_input_detected,
	output reg aes3_phy_err,		// physical layer error, input pulse width are too narrow (less than half-bit-width)
						// or too wide, due to jitter or change of frame rate.
	output reg aes3_preamble_err,  // asserted when preambles are not detected.

	// I2S output
	output reg i2s_sdata,	// only 24-bit audio is output, MSB first.  Preamble and status bits are not output.
						// last 8 bits are zero.
	output reg i2s_sclk,	// sdata and ws clocked by i2s_sclk falling edge
	output reg ext_i2s_sclk,	// same as above, but for external use.
	output reg i2s_ws,	// word select, low for channel left or A.

	// raw aes bit output
	// With data bit, valid bit, address and channel info, any bit within a frame can be easily extracted
	output aes3_vbit_left_out,
	output aes3_vbit_right_out,
	output aes3_ubit_left_out,
	output aes3_ubit_right_out,
	output aes3_csbit_left_out,
	output aes3_csbit_right_out,
	output aes3_cs_left_enable_out,
	output aes3_cs_right_enable_out,
	output reg aes3_perr_left_out,		// Channel A parity error
	output reg aes3_perr_right_out,		// Channel B parity error
	output reg aes3_start_of_block_rx_out,		// Start of Channel Status Block, or first of the 192 frames.
	
   	output [23:0] aes3_audio_left_out,  // 24-bit audio, bit 23 is MSB for audio
   	output [23:0] aes3_audio_right_out  //  audio data, bit 23 is MSB of audio data
		);

//parameter count_msb = 8;
localparam valid_pos = 24;
localparam user_pos = 25;
localparam csb_pos = 26;

reg aes3_latched_data;	// AES serial data output, valid when aes3_latched_datavalid==1
reg aes3_latched_datavalid;
reg [4:0] aes3_bit_addr;	// position of the extracted bit within the AES subframe
reg ChannelA;	//Covering Aux, Audio, V,U,C,P bits of ChannelA
reg ChannelB;
reg SoA;		//Start of Aux, Audio, the first bit after preamble

reg [26:0] subframe_a;  // storage for 24-bit audio, 4 bit status, and 4 bit preamble
reg [26:0] subframe_b;  // bit 0-3 : aux or 4 LSB of audio
                               // bit 4-23 : audio data, bit 23 is MSB of audio data
                               // bit 24 : valid
                               // bit 25 : user data
                               // bit 26 : Channel Status Data
assign aes3_audio_left_out = subframe_a[23:0];
assign aes3_audio_right_out = subframe_b[23:0];

reg sample_1;
reg sample_2;
reg sample_3;
reg sample_4;
reg sample_5;
reg sample_1n;
reg sample_2n;
reg sample_3n;


always @ (posedge clk_in)
	begin
	// aes3_in is clocked at least twice before used by other logics to resolve metastability
	sample_1  <= aes3_in;
	sample_2  <= sample_1;
	sample_2n  <= sample_1n;
	sample_3 <= sample_2;
	sample_3n <= sample_2n;
	sample_4 <= sample_3;
	sample_5 <= sample_4;

	end

`ifdef double_resolution
always @ (negedge clk_in)
	begin
	sample_1n  <= aes3_in;
	end
`endif

// count the longest width of 1 or zero that spanned across 3 half-bit-width.
// This should appear at least four times per frame at preamble x.	
reg [`count_msb:0] longest_count, pulse_width, last_pulse_width;
reg [1:0] sm_longest_pulse;
reg [`count_msb-2:0] min_pulse_width, shortest_count;
reg  [`count_msb-1:0] pulse_12_thres ;
reg  [`count_msb:0] pulse_23_thres ;
wire  [`count_msb:0] pulse_4_width;
reg [`count_msb-1:0] pulse_2_width;
wire [`count_msb-2:0] pulse_1_width;
reg [`count_msb-1:0] last_i2s_clk_period;
reg  [8:0] pulses_examined;
wire aes3_in_active = (pulses_examined[8:4] != 'h0);
reg edge_detected;

reg [2:0] sm_get_half_bits;
localparam sg_measure_0 = 3'b000;
localparam sg_measure_1 = 3'b010;
localparam sg_measure_1b = 3'b011;
localparam sg_measure_2 = 3'b100;
localparam sg_measure_2b = 3'b101;
localparam sg_measure_3 = 3'b110;

reg add_pulse;
reg aes_pulse_toggle;	// toggle whenever a valid aes (half-bit) pulse is detected
reg [7:0]chunk_8pulses;  // 8 half-bit pulses or 4 bit values

//==========================================================================
//    Step 1 - Determine pulse (half bit of bi-phase encoding) width
//  by examining the longest stationary width that are 3 half-bit wide in the 
//  preamble.
//---------------------------------------------------------------------
assign pulse_4_width = longest_count + shortest_count;		
assign pulse_1_width = pulse_2_width[`count_msb-1:1];

always @ (posedge clk_in or posedge reset)
if (reset)
	begin
	longest_count <= `count_msb'b0;
	shortest_count <= 6'h3f;
	pulses_examined <= 9'b0;
	last_pulse_width <=`count_msb'b0;
	pulse_width <= `count_msb'b0;
	aes3_phy_err <= 1'b0;
	pulse_2_width <= 'h0;
	end
else begin 
	if (aes3_phy_err || aes3_preamble_err)
		begin
		longest_count <= `count_msb'b0;
		shortest_count <= 6'h3f;
		pulse_width <= `count_msb'b0;
		pulses_examined <= 9'h0;
		last_pulse_width <=`count_msb'b0;
		aes3_phy_err <= 1'b0;
		pulse_2_width <= 'h0;
		end
	
	else begin

`ifdef double_resolution
	// continuously measure the pulse width of the incoming signal
	// Coding for both phases of clk_in
	if ((sample_2 == sample_2n) && (sample_2!=sample_3) && (sample_3 == sample_3n))	
			// transition happened, at the even count
			begin
			last_pulse_width <= pulse_width;
			pulse_width <= 'h2;
			edge_detected <= 'h1;
			if (~pulses_examined[8])  // if not saturated
				pulses_examined <= pulses_examined + 1'h1;
			end
		else if ((sample_2 != sample_2n)) 	//&& (sample_3 == sample_3n))
			// transitioned at odd count
			begin
			if (~pulse_width[`count_msb])  // if not saturated
				last_pulse_width <= pulse_width + 1'h1;
			pulse_width <= 'h1;
			edge_detected <= 1;
			if (~pulses_examined[8])  // if not saturated
				pulses_examined <= pulses_examined + 1'h1;
			end
		else begin
			if (~pulse_width[`count_msb])  // if not saturated
				pulse_width <= pulse_width + 2'h2;
			edge_detected <= 0;
			end
	if ( (pulses_examined > 9'h2) && (longest_count < last_pulse_width))
			   longest_count <= last_pulse_width;
	if ((pulses_examined > 9'h2) && (shortest_count > last_pulse_width))
			   shortest_count <= last_pulse_width[`count_msb-2:0];

`else
		// Coding for only posedge edge of clk_in
		if (sample_2 == sample_3)
			begin
			if (~pulse_width[`count_msb])  // if not saturated
			pulse_width <= pulse_width + 'h2;
			edge_detected <= 1'b0;
			end
		else if (sample_2 != sample_3)
			begin
			last_pulse_width <= pulse_width;
			
			if ((pulses_examined > 9'h2) && (longest_count < pulse_width))
			   longest_count <= pulse_width;
	      	if ((pulses_examined > 9'h2) && (shortest_count > pulse_width))
			   shortest_count <= pulse_width;
			
			pulse_width <= 'h2;
			edge_detected <= 1'b1;
			if (~pulses_examined[8])  // if not saturated
				pulses_examined <= pulses_examined + 1'b1;
			end
`endif

	//derive pulse widths thresholds based on longest_count
	//longest_count should be 12 or more for the algorithm to work safely with margin for jitter
	// Jitter tolerance (JT) below are based on typical longest_count or 3 pulses, 
	// a worse longest_count would further reduce JT.
    min_pulse_width <= pulse_4_width[`count_msb:2] >>2'h1;
	pulse_12_thres <= (pulse_4_width[`count_msb:1]) - (pulse_4_width[`count_msb:1] >>2'h2);  //may be larger than perfect
    pulse_23_thres <= (pulse_4_width >> 1'b1) + (pulse_4_width >> 2'h3);	// may be smaller than perfect
	pulse_2_width <= pulse_4_width[`count_msb:1];
 
	// Check basic pulse width requirement - within min_pulse_width and pulse_4_width

	if  (pulses_examined[8] && ( (shortest_count < (pulse_4_width[`count_msb:2] >>2'h1))
			|| (pulse_width >= pulse_4_width) ) )		// not useful to check longest count,
								// as it needs a transition to terminate.
			aes3_phy_err <= 1'b1;

	end	// else
end // always

always @ (posedge clk_in or posedge reset)
if (reset)
	aes3_input_detected <= 1'b0;
	else aes3_input_detected <= pulses_examined[8];

//==================================================================================
//    Step 2 - Determine the position and width of the data bit
//---------------------------------------------------------------------------------	
//Based on pulse width, extract half bit values from sample_2 into chunk_8pulses in order to search for preambles
// The value of the half-bit is extracted when an edge is met or the max width for the pulse is reached.
//outputs : aes_pulse_toggle, chunk_8bits,

always @ (posedge clk_in or posedge reset)
if (reset)
	begin
		sm_get_half_bits <= sg_measure_1;
		add_pulse <= 1'b0;
		chunk_8pulses <= 8'h0;
		aes_pulse_toggle <= 1'b0;
	end
else begin
	if (aes3_phy_err || aes3_preamble_err)
		begin
		sm_get_half_bits <= sg_measure_1;
		aes_pulse_toggle <= 1'b0;
		add_pulse <= 1'b0;
		end
	else begin
	case (sm_get_half_bits)
	sg_measure_0 : 	
		if (pulse_width >= min_pulse_width)
			begin
			sm_get_half_bits <= sg_measure_1;
			add_pulse <= 1'b0;
			end
		else begin
			add_pulse <= 1'b0;
			end

	sg_measure_1 :
		if (edge_detected)
			begin
			add_pulse <= 1'b1;
			sm_get_half_bits <= sg_measure_0;
			end
		//else 	if (pulse_width > pulse_12_thres)
		else 	if (pulse_width >= pulse_1_width)
			begin
			add_pulse <= 1'b1;
			sm_get_half_bits <= sg_measure_1b;
			end
		else 
			add_pulse <= 1'b0;

	sg_measure_1b :
		begin
			add_pulse <= 1'b0;
			if (edge_detected)
				begin
				sm_get_half_bits <= sg_measure_0;
				end
			else if (pulse_width >= pulse_12_thres)
				sm_get_half_bits <= sg_measure_2;
		end
	sg_measure_2 :
		if (edge_detected)
			begin
			add_pulse <= 1'b1;
			sm_get_half_bits <= sg_measure_0;
			end
		else if (pulse_width >= pulse_2_width)
			begin
			sm_get_half_bits <= sg_measure_2b;
			add_pulse <= 1'b1;
			end
		else begin
			add_pulse <= 1'b0;
			end
	
	sg_measure_2b : 
		begin
			add_pulse <= 1'b0;
			if (edge_detected)
				begin
				sm_get_half_bits <= sg_measure_0;
				end
			else if (pulse_width > pulse_23_thres)
				sm_get_half_bits <= sg_measure_3;
			end
			
	sg_measure_3 :
		if (edge_detected)
			begin
			add_pulse <= 1'b1;
			sm_get_half_bits <= sg_measure_0;
			end
		else
			add_pulse <= 1'b0;

	endcase
	
	if (add_pulse) 
		begin
		chunk_8pulses <= {sample_5, chunk_8pulses[7:1]};
		aes_pulse_toggle <= ~aes_pulse_toggle;
		end
		
	end
		
end //always

//==========================================================
//   Step 3
//   Extract the values of the bitstream
//   search for preambles
//   Align bits with preambles, channels
//   Check parities
//-------------------------------------------------------

// Try to match chunk_8pulses with the preambles.  If they are matched, the signals are reasonably good.
// Decode or generate aes_bit_good, aes_bit_data, aes3_start_of_block_rx_out, ChannelA, ChannelB, SoA, 
reg aes_pulse_toggle_1clkdly;
reg aes_pulse_good;
reg bit_completed;
reg preamble_z, preamble_x, preamble_y;
reg preambles;
reg EofPreamble;
reg EofChannel;
reg aes_pulse_early_valid ;
reg aes_bit_data;
reg aes_bit_good;
localparam aes_x = 8'b10111000;
localparam aes_z = 8'b11101000;
localparam aes_y = 8'b11011000;

// check preamble and generate various status signals.
always @ (posedge clk_in or posedge reset)
if (reset)
	begin
	preamble_z <= 1'b0;
	preamble_x <= 1'b0;
	preamble_y <= 1'b0;
	aes_bit_good <= 1'b0;
	aes_bit_data <= 1'b0;
	aes_pulse_toggle_1clkdly <= 1'b0;
	aes3_start_of_block_rx_out <= 1'b0;
	ChannelA <= 1'b0;
	ChannelB <= 1'b0;
	SoA <= 1'b0;
	bit_completed <= 1'b0;
	end

else begin
	aes_pulse_toggle_1clkdly <= aes_pulse_toggle;

	//active at the same clock as aes_pulse_early_valid, one clock after new data shifted in
	preamble_z <= ((chunk_8pulses == aes_z) || (chunk_8pulses == ~aes_z) );
	preamble_y <= ( (chunk_8pulses == aes_y) || (chunk_8pulses == ~aes_y) );
	preamble_x <= ( (chunk_8pulses == aes_x) || (chunk_8pulses == ~aes_x) );
	aes_pulse_early_valid <= aes_pulse_toggle ^ aes_pulse_toggle_1clkdly;

	// two clocks after
	preambles <= (preamble_z || preamble_y || preamble_x);
	aes_pulse_good <= aes_pulse_early_valid;
	
	if ((preamble_z || preamble_y || preamble_x) && aes_pulse_early_valid)
		begin
		bit_completed <= 1'b1;
		end
	else if (aes_pulse_early_valid) 
		bit_completed <= ~ bit_completed;

	// Three clocks after
	aes_bit_good <= aes_pulse_good && bit_completed;

	aes_bit_data <= (chunk_8pulses[7] ^ chunk_8pulses[6]) && aes_pulse_good && bit_completed
				|| (aes_bit_data && ~ aes_pulse_good);

	if (aes_pulse_good && bit_completed)
		begin
		if (EofPreamble) //covered the first bit of AUX too.
			aes3_bit_addr <= 5'b0;
			else
			aes3_bit_addr <= aes3_bit_addr + 1'b1;
		end
		
			
	// four clocks after, prepare sub-frame information for later processing
	// Start of Channel Status Block
	aes3_start_of_block_rx_out <= (aes_bit_good && preamble_z) 
			|| (aes3_start_of_block_rx_out & ~preamble_x);

	ChannelA  <= (aes_bit_good && (preamble_z || preamble_x))
			|| ( ChannelA & ~ EofChannel);
	ChannelB  <= (aes_bit_good && (preamble_y))
			|| ( ChannelB & ~ EofChannel);

		
	// Start of Audio, to signal the next valid bit would be the LSB of Audio.
	EofPreamble <= preambles || (EofPreamble & ~aes_bit_good);

	SoA <= EofPreamble && aes_pulse_good && bit_completed;

	end
		
//==========================================================================
//Check parities for Channel A, B
//==========================================================================
reg [5:0] bit_count;
reg parity;
always @ (posedge clk_in or posedge reset)
if (reset)
	begin
	aes3_perr_left_out <= 1'b0;
	aes3_perr_right_out <= 1'b0;
	bit_count <= 6'h0;
	EofChannel <= 1'b0;
	end
else begin
	if (SoA) begin
		parity <= aes_bit_data;
		bit_count <= 6'h0;
		end
	else if (aes_bit_good && (bit_count <28))
	   // including parity bit in parity calculation when "bit_count <28"
	   begin
		bit_count <= bit_count + 1'b1;
		parity <= parity ^ aes_bit_data;
		end

   // issue parity error at next bit position, errored when parity is odd
	if (~EofPreamble && ChannelA && (bit_count == 28) && (parity))
		aes3_perr_left_out <= 1'b1;
		else aes3_perr_left_out <= 1'b0;

	if (~EofPreamble && ChannelB && (bit_count == 28) && (parity))
		aes3_perr_right_out <= 1'b1;
		else aes3_perr_right_out <= 1'b0;

	if (bit_count ==27) 
		EofChannel <= 1'b1;
		else EofChannel <= 1'b0;

   if (aes_bit_good && (aes3_bit_addr==5'h1f) && ~preambles)
      aes3_preamble_err <= 1'b1;
      else aes3_preamble_err <= 1'b0;

	end

//==========================================================================
//    Generate I2S output	
//-------------------------------------------------------------------------
reg [`count_msb-2:0] cnt_min_pulse;
reg [4:0] cnt32;
// Note that AES is LSB first, while I2S is MSB first
// record the audio data of chA and ChB
always @ (posedge clk_in or posedge reset)
if (reset)
	begin
	subframe_a <= 0;
	subframe_b <= 0;
	end
else begin
	if (aes_bit_good && ChannelA && (aes3_bit_addr<= csb_pos))
	subframe_a[aes3_bit_addr] <= aes_bit_data;
	if (aes_bit_good && ChannelB && (aes3_bit_addr<= csb_pos))
	subframe_b[aes3_bit_addr] <= aes_bit_data;
	end

always @ (posedge clk_in or posedge reset)
if (reset)
	i2s_ws <= 'h0;
else begin
	if (aes_bit_good && (preamble_x || preamble_z))	// reading Ch.A, so, write Ch. B
		i2s_ws <= 1'b1;
		else if (preamble_y && aes_bit_good)
		i2s_ws <= 1'b0;

	if (preambles && aes_bit_good)
			begin
			cnt32<= 5'd23;
			end
		else if (aes_bit_good)
			cnt32 <= cnt32-1'b1;
	end
generate if (check_aes3_validity_bit==1)
	begin
	always @ (posedge clk_in or posedge reset)
	if (reset)
		i2s_sdata <= 1'b0;
	else begin
		if (aes_bit_good && i2s_ws && (cnt32 < 24) && ~subframe_b[valid_pos]) // validity-bit is active low
		   i2s_sdata <= subframe_b[cnt32];
		else if (aes_bit_good && ~i2s_ws && (cnt32<24) && ~subframe_a[valid_pos]) // validity-bit is active low
		   i2s_sdata <= subframe_a[cnt32];
		else if (aes_bit_good)
		   i2s_sdata <=1'b0;
		end
	end
else 	//generate
	begin
	always @ (posedge clk_in or posedge reset)
	if (reset)
		i2s_sdata <= 1'b0;
	else begin
		if (aes_bit_good && i2s_ws && (cnt32 < 24) /*&& ~subframe_b[valid_pos]*/) // validity-bit is active low
		   i2s_sdata <= subframe_b[cnt32];
		else if (aes_bit_good && ~i2s_ws && (cnt32<24) /*&& ~subframe_a[valid_pos]*/) // validity-bit is active low
		   i2s_sdata <= subframe_a[cnt32];
		else if (aes_bit_good)
		   i2s_sdata <=1'b0;
		end
	end
	endgenerate

// Generate i2s_sclk
always @ (posedge clk_in or posedge reset)
if (reset)
	begin
	cnt_min_pulse <= 'h0;
	i2s_sclk <= 'b0;
	end
else begin
    // create falling edge of i2s_sclk
	
	// generate a i2s_sclk and a sustaining i2s_sclk that keeps toggling even
	// when AES input signal is gone
	if (aes_bit_good && aes3_in_active)
	   begin
		ext_i2s_sclk <= 'b0;
		i2s_sclk <= 1'b0;
		cnt_min_pulse<=7'h2;
		last_i2s_clk_period <= (pulse_2_width);	
		end
		else if (~aes3_in_active && (cnt_min_pulse >= last_i2s_clk_period))
			begin
			ext_i2s_sclk <= 'b0;
			cnt_min_pulse <= 7'h2;
			end
		else if (cnt_min_pulse >= (last_i2s_clk_period>>1) )
			begin
			ext_i2s_sclk <= 1'b1;
			i2s_sclk <= 1'b1;
			`ifdef double_resolution		
			   cnt_min_pulse <= cnt_min_pulse + 2'h2;
			`else		
			   cnt_min_pulse <= cnt_min_pulse + 1'b1;
			`endif
			end
		else 
			`ifdef double_resolution		
			   cnt_min_pulse <= cnt_min_pulse + 2'h2;
			`else		
			   cnt_min_pulse <= cnt_min_pulse + 1'b1;
			`endif
	end

// read out the V,U,C bit
assign aes3_vbit_left_out = subframe_a[valid_pos];
assign aes3_vbit_right_out = subframe_b[valid_pos];
assign aes3_ubit_left_out = subframe_a[user_pos];
assign aes3_ubit_right_out = subframe_b[user_pos];
assign aes3_csbit_left_out = subframe_a[csb_pos];
assign aes3_csbit_right_out = subframe_b[csb_pos];
assign aes3_cs_left_enable_out = ChannelA && EofChannel;	//one single clock cycle
assign aes3_cs_right_enable_out = ChannelB && EofChannel;
endmodule			
