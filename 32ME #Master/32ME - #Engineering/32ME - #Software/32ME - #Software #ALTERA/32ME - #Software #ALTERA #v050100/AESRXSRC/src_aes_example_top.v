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
//         SRC_AES_EXAMPLE_TOP
//    TOP LEVEL MODULE
//		This top level file can be used in both CycloneIII FPGA development board and CycloneII
//  Nios development kit. Please select Quartus revision "C3_kit_outer_port" for 
//  CycloneIII FPGA development board and "C2_Nios kit" for Cyclone II Nios development 
//  kit, so that the appropriate pin assignments are set.  
//  	The Digital Audio Daughter Board is required to run the test.  An HSMC E-Gasket
//  Board from SLS is also needed to interface the CycloneIII FPGA development board and 
//  the Digital Audio daughter Board together.
//  
//  Usage:
//  Pushbutton 0 (named USER_PB0 or SW0 on PCB) cycles through 192-96-48-32khz or 176.4-88.2-44.1-29.4KHz.
//  Pushbutton 1 (named USER_PB1 or SW1 on PCB) selects channel 0-3 to be connected to the 4-port 
//					Digital audio Daughter Board.
//  Pushbutton 2 (named USER_PB2 or SW1 on PCB) selects channel 4-7 to be connected to the 4-port 
//					Digital audio Daughter Board.
//  Pushbutton 3 (named USER_PB3 or SW3) cycles through the 48Khz and 44.1khz output domains if
//			dual domain is set to 1, no effects otherwise.
//-------------------------------------------------------------------------------------
`timescale 1ps/1ps
`define sim_only 1  // when set, more than 8 channels are accepted, limitations of cycloneIII dev board are ignored.

module src_aes_example_top # 
(
//Ali-Rem	parameter num_of_ch_pair = 4,		// Max of 32 stereo channels when operating clock is at 197Mhz, or
															// maximum of 16 stereo channels when operationg clock is at 98.3Mhz.
															// The CycloneIII dev board only supports 4 channels, additional channels may be duplicated
	parameter num_of_ch_pair = 16,		//Ali-Add
	parameter device = "CycloneIV",				// Options are "CycloneII", "CycloneIII", "CycloneIV", "Stratix", "StratixGX",  "StratixII", 
															// "StratixIIGX",  "ArriaGX", "StratixIII", "StratixIV", "ArriaIIGX", "StratixV". 
										 							
	parameter sys_clk_freq = 2,					// For resampler module. SRC operating clock: 3 for 196.608Mhz, 2 for 98.304Mhz
															// must be set to 2 for CycloneII, CycloneIII or CycloneIV.
//Ali-Rem	parameter async_ch_indicator = 32'b000001111,	
															// From LSB to MSB, indicating if a channel (say ch3) is asynchronous
															// to its previous channel (ch2). LSB for channel 0 must be one.  
															// 8'b00000001 means all channels are sync to the first channel
															// 8'b11111111 means successive channels are async.
	parameter async_ch_indicator = 32'hFFFFFFFF,	//Ali-Add

	parameter audio_TDM_input = 1'b0,	// When set to 0, audio input is taken from I2S interface.
										// When set to 1, audio input is taken from the 24-bit parallel TDM bus.
										
	parameter dual_domain = 0,			// When set to 1, allowing dynamic selection of dual domain output via PB3/SW3,
												// Not valid for CycloneII.
	parameter initial_output_sa_rate = 3'h4, 	// Initial or default output sample rate.
												// 1 for 192khz, 2 for 96khz, 4 for 48khz, 6 for 32khz.
												// Output sample rate can be selected or cycled by PB3/SW3.
	parameter check_aes3_validity_bit = 0,		// For aes3_2_i2s module											
	parameter soft_start_ena = 0,		// For resampler module.  When set to 1, initial output ramps up from 0
										// to its full value in 32 samples.
	parameter keep_phase_for_i2sout = 1,// When set to 1, phase relationships among input channels are preserved
										// at I2S output.  When set to 0, they are preserved at TDM output. 
	parameter use_csb_input = 0,		// For i2s_2_aes3 module. When set to 1, external Channel Status Block
										// input will be used.  When set to 0, values from internal parameters are used.
//Ali-Rem	parameter order_num_of_ch_pair = log2s(num_of_ch_pair)
	parameter order_num_of_ch_pair = 4 //Ali-Add
	) (
	input reset_n,		
	input [3:0] pb,				// active_low
	input external_clock,
	`ifdef sim_only
	input [2:0] output_sa_rate_select,	// for sim only - get output_sa_rate_select from tb, otherwise select through hardware pushbutton/switch
	`endif
		// aes input/output
	`ifdef sim_only	
	input wire [num_of_ch_pair-1:0] aes3_in,	//test for more than 4 channel
	output  [num_of_ch_pair-1 : 0] aes3_out,	//fixed to 4 due to add_on card
	`else
	input wire [3:0] aes3_in,	//fixed to 4 due to add_on card.  To be restored
	output  [3 : 0] aes3_out,	//fixed to 4 due to add_on card
	`endif
		// I2S output
	output  [num_of_ch_pair - 1 : 0] i2s_sdata_final,
	output   i2s_ws,	// 0 for left or A channel, 
								// 1 for right or B channel
	output  i2s_sclk,
	output [num_of_ch_pair-1:0] aes3_input_detected,
	output [num_of_ch_pair-1:0] aes3rx_i2s_lrclk,
	output [num_of_ch_pair-1:0] aes3rx_i2s_sclk,
	input [num_of_ch_pair-1:0] i2s_sdata_bypass, // selector which chooses SRC enabled or non SRC enabled i2s serial data out
	
	
		// parallel bus output
    output  audio_enable_out,
	output  [order_num_of_ch_pair-1 : 0]	audio_channel_index_out,		// for a maximum of 8
	output 	audio_valid_out,
	output  [23:0]	audio_left_out,
	output  [23:0]	audio_right_out,

		// Status output
	output audio_sync_err,  // indicates excessive input jitter
								
	output [7:0]led_monitoring
	/* synthesis translate_off */
	,
	output [23:0] audio_a_debug, 
	output [23:0] audio_b_debug
	/* synthesis translate on */
	);

`include "log2s.v"
(* enable_verilog_initial_construct *) initial 	// Altera specific, check parameters compatibility
begin
    if ((dual_domain==1) && (device == "CycloneII")) 
		$display("Error: CycloneII PLLs cannot support daul domains. Please adjust audio SRC parameters."); 
	`ifndef sim_only
	//if ( (sys_clk_freq==3) && ((device=="CycloneII") || (device=="CycloneIII")) )
	//	$display("Error: %s device does not support SRC operating clock of 180.6/196.6 Mhz. Please adjust audio SRC parameters.",device); 
	`endif
	if ( (num_of_ch_pair>4) && (initial_output_sa_rate==1) && (sys_clk_freq!=3) )
		$display("Warning: Only the channels 0-3 out of %d channels can support 192/176.4 kHz.",num_of_ch_pair); 
end	


localparam initial_dithering_bits_num = 4'h0;	// dithering disabled
wire reset = ~reset_n;
wire mu_sync_adj_mpx;
wire [num_of_ch_pair -1 : 0]PerrB_i;
wire [num_of_ch_pair -1 : 0]PerrA_i;
wire [num_of_ch_pair -1 : 0]aes_preamble_err_i;
wire [num_of_ch_pair -1 : 0]aes_phy_err_i;
wire [num_of_ch_pair -1 : 0]aes_input_detected_i;
wire [num_of_ch_pair -1 : 0]ch_B_i;
wire [num_of_ch_pair -1 : 0]i2s_sdata; 

assign aes3_input_detected = aes_input_detected_i;
assign clk_src = external_clock;

assign aes3rx_i2s_lrclk = to_rsmplr_ws;
assign aes3rx_i2s_sclk = to_rsmplr_sclk;

// Feb. 5, 2013 commented and moved to AES rcv generate section// assign i2s_sdata_final[num_of_ch_pair -1 : 0] = (i2s_sdata_bypass[num_of_ch_pair -1 : 0])? to_rsmplr_sdata[num_of_ch_pair-1:0]: i2s_sdata[num_of_ch_pair -1 : 0];



/* synthesis translate_off */
wire [23:0] aes2i2s_a_debug_i [num_of_ch_pair -1 : 0];
wire [23:0] aes2i2s_b_debug_i [num_of_ch_pair -1 : 0];
assign audio_a_debug = aes2i2s_a_debug_i[0];
assign audio_b_debug = aes2i2s_b_debug_i[0];
/* synthesis translate_on */

wire [num_of_ch_pair-1 : 0] to_rsmplr_sdata;
wire [num_of_ch_pair-1 : 0] to_rsmplr_ws;
wire [num_of_ch_pair-1 : 0] to_rsmplr_sclk;

wire clk_src;
wire pll_src_locked;
wire clksel_44_48n;
wire clk_147_160;
wire clk_1_1;
wire clk_div4;

//====================================================
//  section 1 - Set up clock and output sampling rate
//=======================================================
// pll_src_dua_domain takes 24.576Mhz and outputs 24.576 * 147/160 or 20.
// PLL can be modified to take 6.144Mhz to 24.576Mhz as input
wire src_plls_locked;
wire pll_dual_domain_locked;

/*
generate if ((dual_domain==1) && (device != "CycloneII"))
	begin
	pll_147_160	pll_147_160 (
		.inclk0 ( external_clock ),		// 24.576Mhz
		.c0 ( clk_147_160 ),
		.c1 (clk_1_1),		// x1 clock
		.areset (1'b0),
		.locked (pll_dual_domain_locked )
		);
		
	clkctrl_dual_domains clkmux (
		.clkselect ( clksel_44_48n),	// select 44.1khz domain when 1, 48khz domain when 0
		.inclk0x (clk_1_1),			
		.inclk1x (clk_147_160),
		.outclk (clk_div4)
		);
	end
endgenerate	

generate if ((dual_domain==1) && (sys_clk_freq==2) && (device != "CycloneII"))
	begin
	pll98	pll_src (
		.inclk0 ( clk_div4 ),
		.c0 ( clk_src ),
		.areset (1'b0),
		.locked (pll_src_locked )
		);
	assign src_plls_locked = pll_src_locked && pll_dual_domain_locked;
	end
else if ((dual_domain==0) && (sys_clk_freq==2))
	begin
	pll_24M576x4	pll_src (
		.inclk0 ( external_clock ),
		.c0 ( clk_src ),
		.areset (1'b0),
		.locked (pll_src_locked )
		);
	assign src_plls_locked = pll_src_locked;
	end	
	
else // temporary testing only, just to get a clock
	begin
	pll_24M576x4	pll_src (
		.inclk0 ( external_clock ),
		.c0 ( clk_src ),
		.areset (1'b0),
		.locked (pll_src_locked )
		);
	assign src_plls_locked = pll_src_locked;
	end		
endgenerate*/

//=======================================================
//  Section 2: Push button and LED interface
//=====================================================
`ifndef sim_only
wire [2:0] output_sa_rate_select;
`endif
//wire [3:0] num_of_dithering_bits;
wire upper_4_ch_aesout;
/*pb_n_led # (
	.num_of_ch_pair (num_of_ch_pair),
	.initial_output_sa_rate (initial_output_sa_rate), // 1 for 192khz, 2 for 96khz, 4 for 48khz, 6 for 32khz,
	.initial_sel_0_to_15 (initial_dithering_bits_num),
	.limit_sel_0_to_15 (4'h9)
	) 
	pb_led (
	.reset (reset),		//noisII
	.pb (pb[3:0]),		// active_low
	.clk_src (clk_src),
	
	// Status input
	.pll_lock_status (src_plls_locked),
	.mu_sync_err_mpx (audio_sync_err),  
	.aes_input_detected_i (aes_input_detected_i),
	.PerrB_i (PerrB_i),
	.PerrA_i (PerrA_i),
	.aes_preamble_err_i (aes_preamble_err_i),
	.aes_phy_err_i (aes_phy_err_i),
	.ch_B_i (ch_B_i),

	// output command
	`ifdef sim_only
		.output_sa_rate_select (),
	`else
		.output_sa_rate_select (output_sa_rate_select[2:0]),		// need to be restore later
	`endif
	.upper_4_ch_aesout (upper_4_ch_aesout),
	.select_0_to_15 (clksel_44_48n),

	// Status output
	.led_monitoring (led_monitoring[7:0])
	);*/

wire [num_of_ch_pair-1:0] aes_out;

`ifdef sim_only
	assign aes3_out[num_of_ch_pair-1:0] = aes_out[num_of_ch_pair-1:0];
`else	
	generate if (num_of_ch_pair>4)
		assign aes3_out[3:0] = (upper_4_ch_aesout && (num_of_ch_pair>4)) ? 
					//aes_out[num_of_ch_pair-1:4] : 
					//aes_out[num_of_ch_pair-1:0];
					aes_out[num_of_ch_pair-1:num_of_ch_pair-4] : 
					aes_out[3:0];
	else 
		assign aes3_out[3:0] =	aes_out[num_of_ch_pair-1:0];			
	endgenerate
`endif	
//====================================================
//  Section 3 - Instantiate Resampler 
// Native interface of the Resampler is i2s
//
resampler # (
	.num_of_ch_pair (num_of_ch_pair),
	.device (device),
	.sys_clk_freq (sys_clk_freq),			// 3 for 196.608Mhz, 2 for 98.304Mhz
	.async_ch_indicator (async_ch_indicator),
	.audio_TDM_input (audio_TDM_input),
	.soft_start_ena (soft_start_ena),
	.keep_phase_for_i2sout(keep_phase_for_i2sout)
	) 
	src_core (
	// Input
	.reset(reset),
	.clk_src(clk_src),		//48Khz * 256 * 8 = 98.304Mhz
	.out_sa_rate_divider(output_sa_rate_select),

	// upstream i2s interface
	.src_i2s_sd_in (to_rsmplr_sdata),
	.src_i2s_ws_in (to_rsmplr_ws),
	.src_i2s_sck_in (to_rsmplr_sclk),
	.src_i2s_input_detected (),

	// upstream parallel TDM input bus
	.tdm_in_clk (),
	.tdm_in_sop (),
	.tdm_in_valid (),
	.tdm_in_eop (),
	.tdm_in_data (),

	// parallel bus output
	.audio_enable_out (audio_enable_out),
	.audio_channel_index_out(audio_channel_index_out),
	.audio_left_out(audio_left_out),
	.audio_right_out(audio_right_out),
	.audio_valid_out(audio_valid_out),

	// downstream I2S interface - 
	.src_i2s_sd_out(i2s_sdata),
	.src_i2s_ws_out(i2s_ws),
	.src_i2s_sck_out(i2s_sclk),

	// status
	.audio_sync_err (audio_sync_err)
	);
	
//======================================================
//  section 4 - Attach optional AES interface to input of resampler	

`ifdef sim_only
wire [num_of_ch_pair-1:0] aes_in = aes3_in[num_of_ch_pair-1:0];
`else
wire [num_of_ch_pair-1:0] aes_in = {num_of_ch_pair/4{aes3_in[3:0]}};
`endif

generate
genvar prch;
for (prch=0; prch<num_of_ch_pair; prch=prch+1)
begin : u

assign i2s_sdata_final[prch] = (i2s_sdata_bypass[prch])? to_rsmplr_sdata[prch]: i2s_sdata[prch];

	aes3_2_i2s  #(
	.check_aes3_validity_bit (check_aes3_validity_bit)
	) aes2i2s (
	.reset(reset ) ,
	.clk_in(clk_src ),		// system clock
	.aes3_in(aes_in[prch]),	// aes input
	
	// I2S output
	.i2s_sdata(to_rsmplr_sdata[prch] ),
	.ext_i2s_sclk(),
	.i2s_sclk(to_rsmplr_sclk[prch] ),
	.i2s_ws( to_rsmplr_ws[prch]),
	
	// AES3 status 
	.aes3_input_detected (aes_input_detected_i[prch]),
	.aes3_phy_err(aes_phy_err_i[prch] ),		// physical layer error, input pulse width are too narrow (less than half-bit-width)
   	.aes3_preamble_err(aes_preamble_err_i[prch] ),
	.aes3_perr_left_out (PerrA_i[prch]),		// Channel A parity error
	.aes3_perr_right_out (PerrB_i[prch]),		// Channel B parity error
	
	// optional raw aes bit output
	// With data bit, valid bit, address and channel info, any bit within a frame can be easily extracted
	.aes3_vbit_left_out (),
	.aes3_vbit_right_out (),
	.aes3_ubit_left_out (),
	.aes3_ubit_right_out (),
	.aes3_csbit_left_out (),
	.aes3_csbit_right_out (),
	.aes3_cs_left_enable_out (),
	.aes3_cs_right_enable_out (),
	.aes3_start_of_block_rx_out ()		// Start of Channel Status Block, or first of the 192 frames.
	// parallel output for debugging
	/* synthesis translate_off */
	,
	.aes3_audio_left_out (aes2i2s_a_debug_i[prch][23:0]),	// only use it for debugging for one channel
	.aes3_audio_right_out (aes2i2s_b_debug_i[prch][23:0])
	/* synthesis translate_on */
	);

end
endgenerate


//======================================================
//  Step 4 - Attach optional AES interface to output of resampler	

i2s_2_aes3 #(
	.num_of_aes_ch (num_of_ch_pair),
	.use_csb_input (use_csb_input)
	) aes_fmtr(
	.reset (reset), 
	.clk_src(clk_src),

	.i2s_data_in (i2s_sdata[num_of_ch_pair-1:0]),
	.i2s_ws_in (i2s_ws),
	.i2s_clk_in (i2s_sclk),
	.aes3_out (aes_out[num_of_ch_pair-1:0]),
	.aes3_right_ch_out (), //low for Channel A, high for Channel B, can be used as a frame clock

	// optional control input/output
	.aes3_vbit_left_in ({num_of_ch_pair{1'b0}}),
	.aes3_ubit_left_in ({num_of_ch_pair{1'b0}}),
	.aes3_vbit_right_in ({num_of_ch_pair{1'b0}}),
	.aes3_ubit_right_in ({num_of_ch_pair{1'b0}}),
	
	.aes3_csbit_left_in ({num_of_ch_pair{1'b0}}),
	.aes3_csbit_right_in ({num_of_ch_pair{1'b0}}),
	.aes3_frame_count_tx_out(),		// output: 0 -191.  Valid at the beginning of each frame
									// May be used with "use_csb_input" ==1 to 
									// address individual bits in CSB (Channel status Block)
    .aes3_start_of_block_tx_out ()	// beginning or an AES block or AES frame 0									
	);



endmodule