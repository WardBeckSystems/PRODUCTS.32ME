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
// This reference design file is being provided on an ?as-is? basis and as an
// accommodation and therefore all warranties, representations or guarantees of
// any kind (whether express, implied or statutory) including, without
// limitation, warranties of merchantability, non-infringement, or fitness for
// a particular purpose, are specifically disclaimed.  By making this reference
// design file available, Altera expressly does not recommend, suggest or
// require that this reference design file be used in combination with any
// other product not provided by Altera.
//-------------------------------------------------------------------------------------------------


//======================================================================================
//         RESAMPLER
//    TOP LEVEL MODULE
//-------------------------------------------------------------------------------------

`timescale 1ps/1ps
				
`define poly_order_8 1	// use 8th order polynomial for the polyphase filter
						// Necessary to achieve about 120dB SNR for the worse case.
						// If not enabled, 6th order polynomial will be used.
						// must be set to 1
// altera message_off 10274 		//add 10720 14131 for Q8.0

module resampler # (
	parameter num_of_ch_pair = 4,		// 1-32, number of stereo channels. Maximum 16 for 98.3Mhz, or 32 for 196.6Mhz
	parameter device = "CycloneIII",	// Options are ?CycloneII?, ?CycloneIII?, ?Stratix?, ?StratixGX?,  
										// ?StratixII?, ?StratixIIGX?,  ?ArriaGX?, ?StratixIII?, and ?StratixIV?
	parameter sys_clk_freq = 2,			// 3 for 196.608Mhz, 2 for 98.304Mhz
	parameter async_ch_indicator = 32'h000000f,	
										// From LSB to MSB, indicating if a channel (say ch3) is asynchronous
										// to its previous channel (ch2). LSB for channel 0 must be one.  
										// 8'b00000001 means all channels are sync to the first channel
										// 8'b11111111 means successive channels are async.
	parameter audio_TDM_input = 1'b0,  	// 0 for i2s input, 1 for 24-bit parallel TDM bus input.
	parameter soft_start_ena = 0,		// when set to 1, audio data are replaced with 0 
							// before the resampler engine is ready.  When resampling is ready,
							// the zeros will be processed first.  The net effect is slow ramp up
							// of amplitude to the signal level.
	parameter keep_phase_for_i2sout	= 1,// When set to 1, phase relationships among input channels are preserved
										// at I2S output.  When set to 0, they are preserved at TDM output. 					
	// following parameters should not be changed by user.
	// filter parameter
	parameter signed fir_48k_gain_pwr = 3'h2,	
	parameter signed fir_96k_gain_pwr = 3'h0,	
	parameter fir_48k_taps_const = 7'd63,
	parameter fir_96k_taps_const = 7'd63,

	parameter order_num_of_ch_pair = (log2s(num_of_ch_pair)<3)? 3 : log2s(num_of_ch_pair),
	parameter num_of_dithering_bits = 0	// should set to 0 for deployment, don't see much benefits.

	)(
	input reset,
	input clk_src,		//assume 98.304Mhz
	input [2:0]out_sa_rate_divider,	// output sample rate divider based on 192k
									// 1 : 192khz
									// 2 : 96khz
									// 3 : 64khz
									// 4 : 48khz
									// 5 : 38.4khz
									// 6 : 32khz
	// upstream i2s interface
	input wire [num_of_ch_pair -1 : 0] src_i2s_sd_in,	
	input wire [num_of_ch_pair -1 : 0] src_i2s_ws_in,	
	input wire [num_of_ch_pair -1 : 0] src_i2s_sck_in,	
	output wire [num_of_ch_pair-1 : 0] src_i2s_input_detected,

	// upstream parallel TDM bus interface
	input tdm_in_clk,
	input tdm_in_sop,
	input tdm_in_valid,
	input tdm_in_eop,
	input [23:0] tdm_in_data,
	output tdm_started,

	// downstream I2S output
	output  [num_of_ch_pair - 1 : 0] src_i2s_sd_out,
	output  src_i2s_ws_out,			// 0 for left or A channel, 
									// 1 for right or B channel
	output  src_i2s_sck_out,
	
	// parallel bus output, optional
    output reg audio_enable_out,
	output reg [order_num_of_ch_pair - 1 : 0]	audio_channel_index_out,
	output audio_valid_out,		// same as audio_valid_mpx_out, multiplexed signal
	output [23:0]	audio_left_out,
	output [23:0]	audio_right_out,


	// Status output, optional
	//output reg mu_sync_adj_mpx,	// When 1, indicates that mu_denom is adjusted to accomodate heavy
									// low frequency jitter or wander, or adapting to a new input sampling rate.
									// This option or output is for experimental only.
	output audio_sync_err  		// A status bit.
								// indicates that input serial bit rate has changed
								// and affected the input sample rate tracking circuitry
								// to a point that it resets and restarts itself.   
								// No actions are required from user.
	);

`include "log2s.v"
	
(* enable_verilog_initial_construct *) initial 	// Altera specific, check parameters compatibility
begin
 	if ( (sys_clk_freq==3) && ((device=="CycloneII") || (device=="CycloneIII")) )
		$display("Error: %s device does not support SRC operating clock of 180.6/196.6 Mhz. Please adjust audio SRC parameters.",device); 
	if ( (num_of_ch_pair>4) && (sys_clk_freq!=3) )
		$display("Warning: Only the channels 0-3 out of %d channels can support 192/176.4 kHz.",num_of_ch_pair); 
	if (async_ch_indicator[0] != 1'b1)
		$display("Error: First channel or aysnc_ch_indicator[0] must be set to 1");
	if ( (num_of_ch_pair>16) && (sys_clk_freq!=3) )
		$display("Error: Supporting more than %d channels requires system clock of 192/176.4 kHz.",num_of_ch_pair); 
	if (!async_ch_indicator[0]  && audio_TDM_input)
				$display("Error: async_ch_indicator[0] must be parameterized to 1 in audio_TDM_input mode."); 		
end		

localparam mu_width = 26;
localparam mu_denom_width = 26;
localparam coeff_width = 28;



//================================================================
// Section 0 - pilots and index preparation
//================================================================

// Prior to June 2010, ch_pair_period_cntD is calculated based on dynamic out_sa_rate_divider
// to adapt to different output sample rate.  Maximum number of channel is fixed to 8.

//													num_of_ch<=8						num_of_ch<=16	num_of_ch<=32
// sys_clk_freq	out_sa_rate		max_out_sa		ch_pair_period		dyn_max_ch 		ch_pair_period	ch_pair_period
//							_divider		_rate				_cnt for 8 			(2010)with 128 _cnt (limited_ 	_cnt for 32
//																channels				period_cnt		dyn_max_ch)
//	3-196.608M		1-192k 			3-192K				128					8				128	(8)			128 (8)
//	3-196.608M		2-96k				3-192K				256					16				128	(16)		128 (16)
//	3-196.608M		3-64k				3-192K				384					16				192	(16)		192 (16)
//	3-196.608M		4-48k				3-192K				512					32				256	(16)		128 (32)
//	3-196.608M		6-32k				3-192K				768					32				384	(16)		192 (32)

//	2-98.304M		1-192k 			3-192K 4ch only	128	(4)			4				128 (4)			128 (4)
//	2-98.304M		2-96k				3-192K				128					8				128 (8)			128 (8)
//	2-98.304M		3-64k				3-192K				192					8				192 (8)			192 (8)
//	2-98.304M		4-48k				3-192K				256					16				128 (16)			128 (16)
//	2-98.304M		6-32k				3-192K				384					16				192	(16)		192 (16)

//	2-98.304M		2-96k 			2-96K					128					8				128 (8)
//	2-98.304M		3-64k 			2-96K					192					8				192 (8)
//	2-98.304M		4-48k 			2-96K					256					16				128 (16)
//	2-98.304M		6-32k 			2-96K					384					16				192 (16)


// (4) special case - limited to 4 channels
// (8) special case - limited to 8 channels
// Since June 2010, max_ch_idx is calculated based on dynamic out_sa_rate_divider
// to adapt to different output sample rate.  ch_pair_period_cntD is fixed to 128.
localparam modulus_ch_pair_num = 2**(log2s(num_of_ch_pair));
// use qualified_modulus_ch_pair_num for backward compatibility, only allows 8, 16, 32 channels
localparam qualified_modulus_ch_pair_num = (6'h8 > modulus_ch_pair_num) ? 6'h8 : modulus_ch_pair_num;  

localparam [9:0] ch_pair_period_cntA = (10'h80 >> (4'h3-sys_clk_freq)) * 4'h8 /qualified_modulus_ch_pair_num;

reg [5:0] dyn_max_ch;	
reg [5:0] limited_dyn_max_ch;	
reg [2:0] modified_out_sa_rate_divider;
reg	audio_valid_mpx_out;
	assign audio_valid_out = audio_valid_mpx_out;
reg [23:0]	audio_chA_mpx_out;
reg [23:0]	audio_chB_mpx_out;
	assign audio_left_out = audio_chA_mpx_out;
	assign audio_right_out = audio_chB_mpx_out;
reg mu_sync_err_mpx;
	assign audio_sync_err = mu_sync_err_mpx;
reg [9:0] clk_divider;	// needs 13 bits or 8191 to cover one period of 24khz output at 197Mhz	
						// 10bits from clk_divider, 3 bits from ch_idx
		
reg [order_num_of_ch_pair-1:0] ch_idx;

reg [9:0] ch_pair_period_cntB;
reg [9:0] ch_pair_period_cntC;
reg [9:0] ch_pair_period_cntD;
// Adjust/Calculate ch_pair_period_cntD
always @ (posedge clk_src or posedge reset)
	if (reset) begin
		ch_pair_period_cntB <= 10'h80;
		ch_pair_period_cntC <= 10'h80;
		ch_pair_period_cntD <= 10'h80;
		end
	else begin
		ch_pair_period_cntB <= ch_pair_period_cntA * out_sa_rate_divider;
		ch_pair_period_cntC <= (ch_pair_period_cntB<10'd64) ? ch_pair_period_cntB<<2 : 
									(ch_pair_period_cntB<10'd128) ? ch_pair_period_cntB<<1 : ch_pair_period_cntB;
		modified_out_sa_rate_divider <= (out_sa_rate_divider==3'h3)? 3'h2 : (out_sa_rate_divider== 3'h6)? 3'h4 : out_sa_rate_divider;
		dyn_max_ch <= modified_out_sa_rate_divider << sys_clk_freq;
		if ((ch_idx == 'h0) && (clk_divider[9:6] == 'h0))
			begin
			ch_pair_period_cntD <= ch_pair_period_cntC - 1'b1;
			// pick the smaller of num_of_ch_pair and dyn_max_ch
			limited_dyn_max_ch <= (qualified_modulus_ch_pair_num<dyn_max_ch) ? qualified_modulus_ch_pair_num : dyn_max_ch;
			end
		end

//-----------------------------------------------------------------------------------
reg so_ch_pair_period_fast; 	// This signal is present for every slot/ch regardless the channel
								// is enabled or not as preprocessing of a certain channel starts
								// one slot earlier.  

reg ch_en_mpx;			// channel enable multplexed
reg ch_next_en_mpx;
wire [order_num_of_ch_pair-1 :0] ch_pair_rd_idx = ch_idx;
wire [order_num_of_ch_pair-1 :0] ch_pair_next_rd_idx = ch_idx + 3'h1;
wire [order_num_of_ch_pair-1 :0] ch_pair_next2_rd_idx = ch_idx + 3'h2;

		
always @ (posedge clk_src or posedge reset)
	if (reset) begin
		ch_idx <= 'h0;
		clk_divider <= 'h0;
		so_ch_pair_period_fast <= 0;
		ch_en_mpx <= 1'b0;
		ch_next_en_mpx <= 1'b0;
		end
	else begin
		if (clk_divider == ch_pair_period_cntD)
			begin
			clk_divider <= 'h0;
			so_ch_pair_period_fast <= 1'b1;
	
			if (ch_idx < limited_dyn_max_ch -1)
				ch_idx <= ch_idx +1'b1;
				else ch_idx <= 'h0;
			if (ch_pair_next_rd_idx < qualified_modulus_ch_pair_num)
				ch_en_mpx <= 1'b1;
				else ch_en_mpx <= 1'b0;
			if (ch_pair_next2_rd_idx < qualified_modulus_ch_pair_num)
				ch_next_en_mpx <= 1'b1;
				else ch_next_en_mpx <= 1'b0;
			end
		else begin
			clk_divider <= clk_divider + 1'b1;
			so_ch_pair_period_fast <= 1'b0;
			end
		end


//================================================================================
// Local signal declarations

wire signed [3:0]fir_gain_ary_const[3:0];
//wire [coeff_width+2:0]fir_gain_ary_const[3:2];
   assign fir_gain_ary_const[3] = fir_96k_gain_pwr;
   assign fir_gain_ary_const[2] = fir_48k_gain_pwr;
   assign fir_gain_ary_const[1] = 'h0;
   assign fir_gain_ary_const[0] = 'h0;

//wire [6:0] fir_taps_ary_const[3:0];
//   assign fir_taps_ary_const[3] = fir_96k_taps_const; 
//   assign fir_taps_ary_const[2] = fir_48k_taps_const; 
//   assign fir_taps_ary_const[1] = 'h0; 
//   assign fir_taps_ary_const[0] = 'h0;

// per paired channel variable
wire [num_of_ch_pair-1 : 0] sdata_samp;
wire [num_of_ch_pair-1 : 0] sdata_samp_valid;
wire [4:0] serial_bit_addr [num_of_ch_pair-1 : 0];
//wire [num_of_ch_pair-1 : 0] wsel;
//wire [num_of_ch_pair -1 : 0] EofCh;
wire  [1: 0] in_fsamp [num_of_ch_pair-1 : 0];  // 0-3 representing sampling rate 32,48,96,192 Khz
wire [1:0] filter_map[3:0];
	assign filter_map[3] = 2'h3;	// 192khz input sample rate map to filter 3;
	assign filter_map[2] = 2'h3; 	// 96khz input sample rate map to filter 3;
	assign filter_map[1] = 2'h2; 	// 44.1/48khz input sample rate map to filter 2;
	assign filter_map[0] = 2'h2; 	// 32khz input sample rate map to filter 2;
//wire [6:0] word_waddr [num_of_ch_pair-1 : 0];      //2 m4k per stereo channel
//rd port interface of dual-ported SRAM
wire [num_of_ch_pair-1 : 0] ready_4farrow;	//4 samples are ready, can be resampled
wire [mu_denom_width-1:0] mu_numer [num_of_ch_pair-1 : 0];	//Mu numerator
wire [mu_denom_width-1:0] mu_denom [num_of_ch_pair-1 : 0];	//Mu denominator
//wire [num_of_ch_pair-1 : 0] mu_sync_adj ;	
wire [num_of_ch_pair-1 : 0] mu_sync_err ;	
wire [6:0] initial_raddr [num_of_ch_pair-1 : 0];
wire [31:0] dpram_out_32b [num_of_ch_pair-1 : 0];
wire [23:0] dpram_out_24b [num_of_ch_pair-1 : 0];


// non clock related, multiplexed data
wire unsigned [mu_width-1:0]mu_mu;  //define at output temporary
reg ready_4farrow_mpx;
reg [6:0] initial_raddr_mpx;  // take initial_raddr from mu_gen to form initial_raddr_mpx
wire [7:0] word_raddr_mpx;	// generated by fir_vary_taps, 2 m4ks
wire [order_num_of_ch_pair-1:0] fir_ch_rd_idx;
reg [23:0] dpram_out_mpx;
wire mu_done;
wire [1+coeff_width+2-1:0] fir_coeffs;
wire [23:0] firA_out_mpx;
wire [23:0] firB_out_mpx;


//=====================================================================
//      Section 1
//
// Generate code for each necessary channel for AES RX. Each decoded bit
// is written serially in to a dual ported ram.  One M4K is shared for a 
// maximum of 16 audio channels (8 AES channels).  
// During the process, the numerator and denominator of the Mu is also generated for each channel.

reg [num_of_ch_pair-1:0] rdy4farrow_sync2wr;

generate if (audio_TDM_input ==0)  // i2s input
	begin
	wire [num_of_ch_pair-1 : 0] wsel;
	wire [6:0] word_waddr [num_of_ch_pair-1 : 0];      //2 m4k per stereo channel
	wire [num_of_ch_pair -1 : 0] EofCh;
		//generate
		genvar chpr;
		for (chpr= 0; chpr<num_of_ch_pair; chpr=chpr+1)
		begin : prch
		i2s_rx_phy i2s_rx(
			.reset(reset),
			.clk_src(clk_src),
			.i2s_sdata(src_i2s_sd_in[chpr]),
			.i2s_early_ws(src_i2s_ws_in[chpr]),
			.i2s_sclk(src_i2s_sck_in[chpr]),
			.sdata_samp(sdata_samp[chpr]),
			.sdata_samp_valid(sdata_samp_valid[chpr]),
			.serial_bit_addr(serial_bit_addr[chpr]),
			.wsel(wsel[chpr]),
			.EofCh(EofCh[chpr]),
			.i2s_good(src_i2s_input_detected[chpr])
			);

		if (async_ch_indicator[chpr])
			begin
				//assign lead_chpr = chpr;
				// Notice that individual ready_4farrow and in_fsamp are used outside the generate loop.
				// mu_numer, mu_denom, word_raddr, initial_raddr and mu_sync_err are multiplexed right the way.
				// wsel, word_waddr are used individually within the generate loop.
				mu_gen_dpram_intf 	
				// mu_gen_wrapper	
					#(	.sys_clk_freq(sys_clk_freq),
						.keep_phase_for_i2sout(keep_phase_for_i2sout),
						.fir_48k_taps_const(fir_48k_taps_const),
						.fir_96k_taps_const(fir_96k_taps_const),
						.mu_denom_width(mu_denom_width),
						.order_num_of_ch_pair (order_num_of_ch_pair)
						) 
				mu_gen(
				.reset(reset),
				.clk(clk_src),
				.i2s_good(src_i2s_input_detected[chpr]),
				.ch_pair_ID(chpr[order_num_of_ch_pair-1:0]),		
				.ch_pair_next_rd_idx(ch_pair_next_rd_idx),
				.so_ch_pair_period_fast (so_ch_pair_period_fast),
				.EofFrame(EofCh[chpr]),
				// output
				.word_waddr(word_waddr[chpr]),
				.ready_4farrow(ready_4farrow[chpr]),
				.mu_numer(mu_numer[chpr]),
				.mu_denom(mu_denom[chpr]),
				.word_raddr(initial_raddr[chpr]),
				.in_fsamp(in_fsamp[chpr]),
				//.mu_sync_adj(mu_sync_adj[chpr]),
				.mu_sync_err(mu_sync_err[chpr])
				);
				end
			else begin
				assign word_waddr[chpr] = word_waddr [chpr-1];
				assign ready_4farrow[chpr] = ready_4farrow [chpr-1];
				assign in_fsamp[chpr] = in_fsamp [chpr-1];
				end
				
			// Bug fix, 6/8/10, synchronize ready_4farrow to the I2S input end of word.
			always @ (posedge clk_src or posedge reset)
			if (reset)
				rdy4farrow_sync2wr[chpr] <= 1'b0;
				else if (EofCh[chpr]) 
					rdy4farrow_sync2wr[chpr] = ready_4farrow[chpr];

		// one m4k/m9k per AES channel (audio A & B)
		audio_m4k_dpram	dpram_chAB (
			//.data ( (sdata_samp[chpr] && ready_4farrow[chpr] && (soft_start_ena==1))	// bug, caused a blip when ready_4_farrow is true in the middle of serial word write
			.data ( (sdata_samp[chpr] && rdy4farrow_sync2wr[chpr] && (soft_start_ena==1))	// bug fix, 
								// write 0 when the channel is not ready, doing so produce a cheap soft start effect.
								// However, it is not the job of resampler to do soft start, it is more the responsibility of the system design.
					|| ((soft_start_ena==0)&& sdata_samp[chpr]) ),
			.wren ( sdata_samp_valid[chpr] ),
			.wraddress ( {wsel[chpr], word_waddr[chpr], serial_bit_addr[chpr]} ),
			.rdaddress ( word_raddr_mpx ),
			.rden ( fir_ch_rd_idx==(chpr) ),   //2/14/08
			.wrclock ( clk_src ),
			.rdclock ( clk_src ),
			.q ( dpram_out_32b[chpr] )
			);

		assign dpram_out_24b[chpr] = dpram_out_32b[chpr][31:8];
		end
		//endgenerate
	end
endgenerate

generate if (audio_TDM_input == 1)
	begin
	wire  wsel;
	wire [6:0] word_waddr ;      //2 m4k per stereo channel
	wire [num_of_ch_pair-1:0] wren;
	wire [23:0] wdata;
	wire EofCh;
	
		tdm_in_rx #(
			.num_of_ch_pair (num_of_ch_pair),
			.order_num_of_ch_pair (order_num_of_ch_pair)
			)  tdm_rx(
			.reset(reset),
			.tdm_in_clk (tdm_in_clk),
			.tdm_in_sop (tdm_in_sop),
			.tdm_in_valid (tdm_in_valid),
			.tdm_in_eop (tdm_in_eop),
			.tdm_in_data (tdm_in_data),
			.word_waddr (word_waddr),
			.wsel(wsel),
			.wren (wren),		// a vector or length equal to num of dpram
			.wdata (wdata),
			// clk_src domain
			.clk_src(clk_src),
			.soft_start_ena (soft_start_ena),
			.ready_4farrow (ready_4farrow[0]),
			.EofCh(EofCh),
			.tdm_started(tdm_started)	// overloading i2s_good with src_i2s_input_detected
			);


			//begin
				//assign lead_chpr = chpr;
				// Notice that individual ready_4farrow and in_fsamp are used outside the generate loop.
				// mu_numer, mu_denom, word_raddr, and mu_sync_err are multiplexed right the way.
				// word_waddr are used individually within the generate loop.
				mu_gen_dpram_intf 	
				// mu_gen_wrapper	
					#(	.sys_clk_freq(sys_clk_freq),
						.keep_phase_for_i2sout(keep_phase_for_i2sout),
						.fir_48k_taps_const(fir_48k_taps_const),
						.fir_96k_taps_const(fir_96k_taps_const),
						.mu_denom_width(mu_denom_width),
						.order_num_of_ch_pair (order_num_of_ch_pair)
						) 
				mu_gen(
				.reset(reset),
				.clk(clk_src),
				.i2s_good(tdm_started),
				.ch_pair_ID('h0),		
				.ch_pair_next_rd_idx(ch_pair_next_rd_idx),
				.so_ch_pair_period_fast (so_ch_pair_period_fast),
				.EofFrame(EofCh),
				// output
				.word_waddr(),		// use word_wraddr from tdm_in_rx.v
				.ready_4farrow(ready_4farrow[0]),
				.mu_numer(mu_numer[0]),
				.mu_denom(mu_denom[0]),
				.word_raddr(initial_raddr[0]),
				.in_fsamp(in_fsamp[0]),
				//.mu_sync_adj(mu_sync_adj[chpr]),
				.mu_sync_err(mu_sync_err[0])
				);
			//	end
			//else begin
			assign ready_4farrow[num_of_ch_pair-1:1] = {num_of_ch_pair-1{ready_4farrow [0]}};
			assign in_fsamp[num_of_ch_pair-1:1] = '{(num_of_ch_pair-1){in_fsamp [0]}};
				//end

		genvar chpr;	
		for (chpr= 0; chpr<num_of_ch_pair; chpr=chpr+1)
		begin : prch
		audio_in_dc_dpram	dpram_chAB (
			.data ( wdata ),
			.wren ( wren[chpr] ),
			.wraddress ( {wsel, word_waddr} ),
			.rdaddress ( word_raddr_mpx ),
			.rden ( fir_ch_rd_idx==(chpr) ),   //2/14/08
			.wrclock ( tdm_in_clk ),
			.rdclock ( clk_src ),
			.q ( dpram_out_24b[chpr] )
			);
		end

	end
endgenerate
//===================================================================
//          Section 2
//
// The multiple serial channels in the previous section is being converted to
// a single time-multiplexed parallel (data) stream.
// The same is also true for Mu.

reg		[mu_denom_width-1 : 0] mu_numer_mpx; //multiplexed Mu numerator
reg		[mu_denom_width-1 : 0] mu_denom_mpx; //multiplexed Mu denominator
//reg   [6:0] fir_taps_num_mpx;  // Number of taps of the filter that is currently used
wire   [6:0] fir_taps_num_mpx;  // change to wire as it is now a constant
// multiplex mu_numer and mu_denom of multiple channels into 
// one set of mu_numer and mu_denom for one divider instantiation
//reg signed [mu_denom_width:0] mu_diff;
always @ (posedge clk_src or posedge reset)
	if (reset)
		begin
		mu_sync_err_mpx <= 'h0;
		//mu_sync_adj_mpx <= 'h0;
		end
	else begin
		if ((ch_pair_next_rd_idx < num_of_ch_pair) && async_ch_indicator[ch_pair_next_rd_idx])
		  begin
				mu_numer_mpx <= mu_numer[ch_pair_next_rd_idx];
				mu_denom_mpx <= mu_denom[ch_pair_next_rd_idx];
				mu_sync_err_mpx <= mu_sync_err[ch_pair_next_rd_idx];
				//mu_sync_adj_mpx <= mu_sync_adj[ch_pair_next_rd_idx];
			end
//			else
//			begin
//				mu_numer_mpx <= 'h0;
//				mu_denom_mpx <= 'h0;
//			end
	end

always @ (posedge clk_src)
   if ((ch_pair_rd_idx < num_of_ch_pair) && async_ch_indicator[ch_pair_rd_idx])
      begin
			ready_4farrow_mpx <= ready_4farrow[ch_pair_rd_idx];
			initial_raddr_mpx <= initial_raddr[ch_pair_rd_idx];
			end
//	    else 
//			begin
//			ready_4farrow_mpx <= 1'b0;
//			initial_raddr_mpx <= 7'h0;
//			end
			
always @ (posedge clk_src)
   if (fir_ch_rd_idx < num_of_ch_pair) 
 			dpram_out_mpx <= dpram_out_24b[fir_ch_rd_idx];
	    else 
			dpram_out_mpx <= 'h0;

// determine for each channel if input sampling rate is 32khz-44.1khz or 48-96khz
// Nominal value of 1.5 bitwidth for 32k, 44.1k,48k, and 96k are 72,52.24, 48, and 24
//reg [1:0]in_fsamp_mpx;
reg [1:0]filter_map_mpx;
reg [3:0] fir_gain_pwr_mpx;
wire [order_num_of_ch_pair-1:0] fir_ch_idx_mpx;	// output from fir_vary_taps

assign     fir_taps_num_mpx = fir_96k_taps_const;  // both filters are 63 taps long anyway

always @ (posedge clk_src)
      //fir_gain_pwr_mpx <= fir_gain_ary_const[filter_map[in_fsamp[fir_ch_idx_mpx]]];   // caused a bug
      //fir_gain_pwr_mpx <= fir_gain_ary_const[filter_map[in_fsamp[ch_pair_rd_idx[2:0]]]];  // bug fixed on 5/8/09
      fir_gain_pwr_mpx <= fir_gain_ary_const[filter_map[in_fsamp[ch_pair_rd_idx]]];  // bug fixed on 5/8/09

always @ (posedge clk_src)
	if (ch_pair_rd_idx<num_of_ch_pair)
			filter_map_mpx <= filter_map[in_fsamp[ch_pair_rd_idx]];
		else
			filter_map_mpx <= 'h0;

//=======================================================================
//     Section 3
//  All audio, control signals are TDM'ed now.  The TDM'ed signals will go 
//  through the following processing blocks.

wire [3:0] mu_sdpram_waddr;
wire [mu_width-1:0] mu_pwr_to_sdpram;
wire mu_sdpram_wren;
wire [3:0] mu_raddr_ab, mu_raddr_cd, mu_raddr_ef;
wire [mu_width-1:0] operand_mu_ab, operand_mu_cd, operand_mu_ef;
wire align_signal;
wire latch_fir_result_mpx;
wire fir_out_valid_mpx;

// quotient (poly_mu) is presented as Mu * (2 ** Mu_width)
fraction #(
         .mu_width(mu_width),
         .mu_denom_width(mu_denom_width)
		)     mu_divide (
		.clk(clk_src),
		.reset(reset),
		.ch_en_mpx(ch_next_en_mpx),
		.load_data (so_ch_pair_period_fast),
		.numer( mu_numer_mpx),
		.denom(mu_denom_mpx),
		.poly_mu(mu_mu)
		);

mu_pwr_gen #(
	.mu_width(mu_width)
	)	mu_pwr_gen(
	.clk(clk_src),
	.reset(reset),
	.ch_en_mpx(ch_next_en_mpx),
	.so_ch_pair_period (so_ch_pair_period_fast),
	.clk_cnt(clk_divider[6:0]),
	.mu_in(mu_mu),
	// output
	.mu_sdpram_wren(mu_sdpram_wren),  
	.mu_sdpram_waddr(mu_sdpram_waddr),
	.mu_pwr_out(mu_pwr_to_sdpram)
	);

`ifdef poly_order_8
wire [mu_width-1:0] operand_mu_gh;
wire [3:0] mu_raddr_gh;
mu_all_sdpram	mu_sdpram_gh (
	.data ( mu_pwr_to_sdpram ),
	.wren ( mu_sdpram_wren && ch_next_en_mpx),
	.wraddress ( {ch_pair_next_rd_idx[0], mu_sdpram_waddr} ),
	.rdaddress ( {ch_pair_rd_idx[0], mu_raddr_gh} ),
	.clock ( clk_src),
	.q ( operand_mu_gh )
	);
`endif	
mu_all_sdpram	mu_sdpram_ef (
	.data ( mu_pwr_to_sdpram ),
	.wren ( mu_sdpram_wren && ch_next_en_mpx),
	.wraddress ( {ch_pair_next_rd_idx[0], mu_sdpram_waddr} ),
	.rdaddress ( {ch_pair_rd_idx[0], mu_raddr_ef} ),
	.clock ( clk_src),
	.q ( operand_mu_ef )
	);
mu_all_sdpram	mu_sdpram_cd (
	.data ( mu_pwr_to_sdpram ),
	.wren ( mu_sdpram_wren && ch_next_en_mpx),
	.wraddress ( {ch_pair_next_rd_idx[0], mu_sdpram_waddr} ),
	.rdaddress ( {ch_pair_rd_idx[0],mu_raddr_cd} ),
	.clock ( clk_src ),
	.q ( operand_mu_cd )
	);
mu_all_sdpram	mu_sdpram_ab (
	.data ( mu_pwr_to_sdpram ),
	.wren ( mu_sdpram_wren && ch_next_en_mpx ),
	.wraddress ( {ch_pair_next_rd_idx[0], mu_sdpram_waddr} ),
	.rdaddress ( {ch_pair_rd_idx[0],mu_raddr_ab} ),
	.clock ( clk_src),
	.q ( operand_mu_ab )
	);

// Generate FIR coeff based on polynomial of farrow filter
// It also instantiate the polynomial coefficient stored in M4k
coeff_gen  #(	
	.coeff_width(coeff_width), 
	.mu_width(mu_width)
	) coeff_gen  (	
	.clk(clk_src),
	.reset(reset),
	.ch_en_mpx(ch_en_mpx),
	.so_ch_pair_period_fast(so_ch_pair_period_fast),
	.ready_4farrow_mpx(ready_4farrow_mpx),
	//.in_fsamp_mpx(in_fsamp_mpx),
	.filter_map_mpx(filter_map_mpx),
	.fir_taps_num_mpx(fir_taps_num_mpx),
	.clk_cnt(clk_divider[7:0]),
	.operand_mu_ab(operand_mu_ab),  
	.operand_mu_cd(operand_mu_cd),  
	.operand_mu_ef(operand_mu_ef),
	`ifdef poly_order_8
	.operand_mu_gh(operand_mu_gh),
	.mu_raddr_gh(mu_raddr_gh), 
	`endif 
	.mu_raddr_ef(mu_raddr_ef),  
	.mu_raddr_cd(mu_raddr_cd),  
	.mu_raddr_ab(mu_raddr_ab), 
	.align_signal(align_signal), 
	.fir_coeffs(fir_coeffs)
	//.fir_coeffs_valid(fir_coeffs_valid)
	);


//fir_vary_taps_cII  #(coeff_width) fir_vary_taps  (	// modified jan08
fir_vary_taps  #(
	.coeff_width(coeff_width),
	.order_num_of_ch_pair (order_num_of_ch_pair),
	.num_of_dithering_bits (num_of_dithering_bits)
	) fir_vary_taps  (
	.reset(reset),
	.clk(clk_src),
	//.num_of_dithering_bits(num_of_dithering_bits),
	.so_ch_pair_period(so_ch_pair_period_fast),
	.ready_4farrow_mpx(ready_4farrow_mpx),
	.ch_pair_rd_idx(ch_pair_rd_idx),
	.sys_clk_cnt(clk_divider[7:0]),
	.align_signal(align_signal),
	.fir_coeffs(fir_coeffs),
	.fir_gain_pwr_mpx(fir_gain_pwr_mpx),
	//.fir_taps_num_mpx(fir_taps_num_mpx),
	.initial_raddr_mpx(initial_raddr_mpx),
	.dpram_out_mpx(dpram_out_mpx),
	// outputs
	.word_raddr(word_raddr_mpx),
	.fir_ch_rd_idx(fir_ch_rd_idx),
	.firA_out_mpx(firA_out_mpx),
	.firB_out_mpx(firB_out_mpx),
	//.latch_fir_result_mpx(latch_fir_result_mpx),   // a single clock pulse, just 1 clk ahead of fir_out_valid_mpx
									// use to generate other parallel output bus signal, so they are
									// in sync with fir_out_valid_mpx
	.fir_ch_idx_mpx(fir_ch_idx_mpx),
	.fir_out_valid_mpx(fir_out_valid_mpx)	// synchronous with firA_out_mpx and firB_out_mpx
	);
	

//==========================================================
//      Section 4
//latch output signals, index, and output valid as output for resampler

reg fir_out_valid_extension;
always @ (posedge clk_src or posedge reset)
  	if (reset)
		begin
		audio_enable_out <= 1'b0;
		audio_channel_index_out <= 'h0;
		audio_valid_mpx_out <= 1'b0;
		end
else begin
    
    audio_enable_out <= so_ch_pair_period_fast;
    fir_out_valid_extension <= fir_out_valid_mpx || fir_out_valid_extension && !so_ch_pair_period_fast;
    audio_valid_mpx_out <= (so_ch_pair_period_fast && fir_out_valid_extension) 
						|| (audio_valid_mpx_out && ~so_ch_pair_period_fast);
    if (so_ch_pair_period_fast)
         begin
    		audio_channel_index_out <= fir_ch_idx_mpx;
		if (fir_out_valid_extension) 
			begin
			audio_chA_mpx_out <= firA_out_mpx;
			audio_chB_mpx_out <= firB_out_mpx;
			end
		else	begin
			audio_chA_mpx_out <= 24'h0;
			audio_chB_mpx_out <= 24'h0;
			end

	      end
    end

//=======================================================================
//      Section 5 
//   Generate I2S interface for each channel.  Input signals for this module
//   comes from fir_vary_taps
//   Both src_i2s_ws_out and src_i2s_sd_out are generated with falling edge of i2s_sclk.
//   MSB of data aligned one clock after i2s_ws transitioned.
//=====================================================================

i2s_tx  #(
	.order_num_of_ch_pair (order_num_of_ch_pair),
	.num_of_ch_pair(num_of_ch_pair),
	.sys_clk_freq(sys_clk_freq)
	) i2s_tx (
	.reset (reset),
	.clk_src (clk_src),
	.out_sa_rate_divider(out_sa_rate_divider[2:0]),
	.ch_pair_rd_idx(ch_pair_rd_idx),
	.sys_clk_cnt(clk_divider[9:0]),
	.fir_out_valid_mpx(fir_out_valid_mpx),	// synchronous with firA_out_mpx and firB_out_mpx
	.fir_ch_idx_mpx(fir_ch_idx_mpx),
	.firA_out_mpx (firA_out_mpx[23:0]),	// 0 if not ready
	.firB_out_mpx (firB_out_mpx[23:0]),
	// output
	.i2s_data (src_i2s_sd_out[num_of_ch_pair -1'b1 : 0]) ,
	.i2s_ws  (src_i2s_ws_out) ,
	.i2s_sclk (src_i2s_sck_out) 
	);



//===========================================================
//     End of Design
//===========================================================
  

//=================================================================
//     Debug signals (mainly for Modelsim)
//  synthesizable debug signals for signal tap if necessary
/* synthesis translate_off */


//Demultiplex the resampled_result for simulation purpose only

reg [23:0] audio_chA_ary_out [(num_of_ch_pair - 1):0];
reg [23:0] audio_chB_ary_out [(num_of_ch_pair - 1):0];
reg [order_num_of_ch_pair:0] select_4;
always @ (posedge clk_src)
for (select_4='h0; select_4 < num_of_ch_pair; select_4 = select_4+1)
   begin
   if ( (audio_channel_index_out == select_4) && audio_valid_out && audio_enable_out)
   		audio_chA_ary_out[select_4] <= audio_left_out; 
   if ( (audio_channel_index_out == select_4) && audio_valid_out && audio_enable_out)
   		audio_chB_ary_out[select_4] <= audio_right_out; 
   end

/* synthesis translate_on */

endmodule
//=====================================================================
