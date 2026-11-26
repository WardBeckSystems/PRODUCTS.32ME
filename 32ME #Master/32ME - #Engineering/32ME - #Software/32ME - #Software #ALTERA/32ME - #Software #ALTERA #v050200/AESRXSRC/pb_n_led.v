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

//-------------------------------------------------------------------------------------------------
//		pb_n_led
//
//	This module perform simple pushbutton control and report status through LED for Altera's 
//  development board.  This module is not meant to be used in customer design
//-------------------------------------------------------------------------------------------------

`timescale 1ps/1ps

// pb[0] toggles output_sa_rate_select
// pb[1] selects lower four channels
// pb[2] selects upper four channels
// pb[3] increment/rotate a number from 0 to 15

module pb_n_led # (
	parameter num_of_ch_pair = 4,
	parameter initial_output_sa_rate = 3'h4, // 1 for 192khz, 2 for 96khz, 4 for 48khz, 6 for 32khz,
	parameter initial_sel_0_to_15 = 4'h0,
	parameter limit_sel_0_to_15 = 4'h7
	) (
	input reset,		//noisII
	input [3:0] pb,		// active_low
	input clk_src,
	
	// Status input
	input pll_lock_status,
	input mu_sync_err_mpx,  // indicates that Mu calculation had accumulated error, mostly due
							// to sudden big change of input sample rate
	input [num_of_ch_pair -1 : 0]PerrB_i,
	input [num_of_ch_pair -1 : 0]PerrA_i,
	input [num_of_ch_pair -1 : 0]aes_input_detected_i,
	input [num_of_ch_pair -1 : 0]aes_preamble_err_i,
	input [num_of_ch_pair -1 : 0]aes_phy_err_i,
	input [num_of_ch_pair -1 : 0]ch_B_i,

	// output command
	output reg [2:0]output_sa_rate_select,
	output reg upper_4_ch_aesout,
	output reg [3:0] select_0_to_15,	// general purpose count per pushbutton
						// used as clksel_44_48n in C3 dev board
	
	// Status output
	output [7:0]led_monitoring
	);


//  section 1 - Controlling output sampling rate per pushbutton 0

wire [2:0]output_sa_rate_sel_const[0:3];
	assign output_sa_rate_sel_const[0] = {3'h1};	// 192khz
	assign output_sa_rate_sel_const[1] = {3'h2};	// 96khz
	assign output_sa_rate_sel_const[2] = {3'h4};	// 48khz
	assign output_sa_rate_sel_const[3] = {3'h6};	// 32khz
reg [1:0] output_sa_idx;
reg [26:0] deglitch_cnt25;
reg [1:0]sm_output_sa_rate_sel;
localparam sa_output_idle = 2'h0;
localparam sa_output_advance = 2'h1;
localparam sa_output_deglitch = 2'h2;

initial begin
	output_sa_rate_select = initial_output_sa_rate;	// 1 for 192khz, 2 for 96khz, 4 for 48khz, 6 for 32khz,
	output_sa_idx = 2'h1;	//0 for 192, 1 for 96, 2 for 48, 3 for 32
	sm_output_sa_rate_sel = 'h0;
	end
always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	output_sa_rate_select <= initial_output_sa_rate;	// 1 for 192khz, 2 for 96khz, 4 for 48khz, 6 for 32khz,
	output_sa_idx <= 2'h1;	//0 for 192, 1 for 96, 2 for 48, 3 for 32
	sm_output_sa_rate_sel <= 'h0;
	end
else begin
	case (sm_output_sa_rate_sel)
		sa_output_idle: if (~pb[0])
				begin
				deglitch_cnt25 <= 'h0;
				sm_output_sa_rate_sel <= sa_output_advance;
				end

		sa_output_advance : begin
				output_sa_idx <= output_sa_idx +1'b1;
				output_sa_rate_select <= output_sa_rate_sel_const[output_sa_idx];
				sm_output_sa_rate_sel <= sa_output_deglitch;
				end
			
		sa_output_deglitch : 
			if (deglitch_cnt25[24]==1'b1)  //de-glitch 150ms
			//if ((pb[0]) && (deglitch_cnt25[15]==1'b1))  //de-glitch 330us, for simulation only
				sm_output_sa_rate_sel <= sa_output_idle;
				else if (pb[0])
				deglitch_cnt25 <= deglitch_cnt25 +1'b1;
		default : 
			sm_output_sa_rate_sel <= sa_output_idle;
		endcase

	end

//===================================================================
//    Section 2 - multiplexing upper/lower channels per pushbutton 1,2
//	Select which 4 (upper or lower) aes channels are connected to the aes add-on card,
//  since the addon card has only 4 channels.  aes3_in[3:0] are always duplicated to
//  the aes_in[7:0] of the aes2i2s inputs.


always @ (posedge clk_src or posedge reset)
if (reset)
	upper_4_ch_aesout <= 1'b0;
	else if (~pb[1])	
		upper_4_ch_aesout <= 1'b0; 
	else if (~pb[2])
		upper_4_ch_aesout <= 1'b1; 

initial	upper_4_ch_aesout = 1'b0;	
//===================================================================
//    Section 3 - controlling other 0-15 per pushbutton 3
reg [26:0] deglitch3_cnt25;
reg [1:0]sm_dithering_sel;
localparam sa_dither_sel_idle = 2'h0;
localparam sa_dither_sel_advance = 2'h1;
localparam sa_dither_sel_deglitch = 2'h2;


initial
	begin
	select_0_to_15 = initial_sel_0_to_15;
	sm_dithering_sel = 'h0;
	end
always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	select_0_to_15 <= initial_sel_0_to_15;
	sm_dithering_sel <= 'h0;
	end
else begin
	case (sm_dithering_sel)
		sa_dither_sel_idle: if (~pb[3])
				begin
				deglitch3_cnt25 <= 'h0;
				sm_dithering_sel <= sa_dither_sel_advance;
				end

		sa_output_advance : begin
				if (select_0_to_15 == limit_sel_0_to_15)
					select_0_to_15 <= 'h0;
					else select_0_to_15 <= select_0_to_15 +1'b1;
				sm_dithering_sel <= sa_dither_sel_deglitch;
				end
			
		sa_output_deglitch : 
			if (deglitch3_cnt25[24]==1'b1)  //de-glitch 150ms
			//if ((pb[3]) && (deglitch3_cnt25[15]==1'b1))  //de-glitch 330us, for simulation only
				sm_dithering_sel <= sa_dither_sel_idle;
				else if (pb[3])
				deglitch3_cnt25 <= deglitch3_cnt25 +1'b1;
			
		endcase

	end

//================================================================
//  Section 4 - Report errors through LEDs
`ifdef mu_sync_debug
	reg [23:0] cnt24_mu_sync_adj;   
	`endif
reg [23:0] cnt24_mu_sync_err;   // for mu_sync_error
reg [23:0] cnt24_phy_err;   // for physical error
reg [23:0] cnt24_preamble_err;   // for preamble error
reg [23:0] cnt24_parity_err;  // for parity error
wire PerrB = |PerrB_i;
wire PerrA = |PerrA_i;
wire aes_preamble_err = |aes_preamble_err_i;
wire aes_phy_err = |aes_phy_err_i;
//wire ch_B = ch_B_i[0];
//assign clk_fix = clk_src;


assign led_monitoring[7]= ~cnt24_mu_sync_err[23];
assign led_monitoring[6]= pll_lock_status;      // LED ON when PLL not locked
assign led_monitoring[5]= 1'b1;		
assign led_monitoring[4]= ~cnt24_parity_err[23];	// 0 to turn on
assign led_monitoring[3]= ~cnt24_preamble_err[23];	// aes_preamble_err
assign led_monitoring[2]= ~cnt24_phy_err[23];	// aes_phy_err
//assign led_monitoring[1]= ~ch_B;	// 0 to turn on
assign led_monitoring[1]= ~(|aes_input_detected_i);	
//assign led_monitoring[1]= 1'b1;	// 0 to turn on
assign led_monitoring[0]= 1'b0;	// 0 to turn on



always @ (posedge clk_src or posedge reset)
if (reset) 
	begin
   cnt24_mu_sync_err[23]<= 1'b0;
   cnt24_phy_err[23] <= 1'b0;
   cnt24_preamble_err[23] <= 1'b0;
   cnt24_parity_err[23] <= 1'b0;
	end
else begin
	// Latch the errors and generate visible pulse for the LEDs

	if (mu_sync_err_mpx)
	   cnt24_mu_sync_err <= 24'hffffff;
	else   if (cnt24_mu_sync_err[23])
	   cnt24_mu_sync_err <= cnt24_mu_sync_err - 1'b1;
	   
	if (aes_phy_err)
	   cnt24_phy_err <= 24'hffffff;
	else   if (cnt24_phy_err[23])
	   cnt24_phy_err <= cnt24_phy_err - 1'b1;
	   
	if (aes_preamble_err )
	   cnt24_preamble_err <= 24'hffffff;
	else   if (cnt24_preamble_err[23])
	   cnt24_preamble_err <= cnt24_preamble_err - 1'b1;
	   
	if (PerrA||PerrB)
	   cnt24_parity_err <= 24'hffffff;
	else   if (cnt24_parity_err[23])
	   cnt24_parity_err <= cnt24_parity_err - 1'b1;
	end



endmodule