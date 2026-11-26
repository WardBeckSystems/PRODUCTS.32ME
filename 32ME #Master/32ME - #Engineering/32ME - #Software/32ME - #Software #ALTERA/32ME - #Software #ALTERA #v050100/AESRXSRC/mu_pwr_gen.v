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
//        Mu_pwr_gen
//
// This module takes the Mu and generate Mu**2, Mu**3, Mu**4, Mu**5, etc.
// It also output the DPRAM addresses that the Mu_pwr_out is written to.
// If the order of the polynomial is even then Mu and Mu**2 are put in the same set of
// M512. Similarly, Mu**3 and Mu**4 is in another M512.

//--------------------------------------------------------------------------------------------------
`timescale 1ps/1ps
//`include "resampler_parameter.h"
// altera message_off 10036
module mu_pwr_gen #(
	parameter mu_width = 26)
	(
	input clk,
	input reset,
	input ch_en_mpx,
	input so_ch_pair_period,
	input [6:0] clk_cnt,
  	input unsigned [mu_width-1:0] mu_in,
	output reg [3:0] mu_sdpram_waddr,
	output reg mu_sdpram_wren,
	output unsigned [mu_width-1:0] mu_pwr_out
	);

localparam filter_order = 6;

reg process_mu_pwr;
wire unsigned [mu_width-1:0] mu1;
reg unsigned [mu_width:0] mu_new;  //needed 1 more bit to represent '1' instead just fraction
wire signed [mu_width*2 : 0] mu_mult_result;
reg signed [mu_width*2 : 0] mu_mult_result_r;
reg dummy_bit;
// use 1-mu to calculate the right half of coefficients.
assign mu1 = (clk_cnt[6]==0) ? mu_in : ~mu_in ;  //1's complement is right
assign mu_pwr_out = mu_new[mu_width-1:0];	// the msb of mu_new is 0

always @ (posedge clk or posedge reset)
if (reset)
	process_mu_pwr <= 1'b0;
	else begin
	if (so_ch_pair_period & ch_en_mpx)
		process_mu_pwr <= 1'b1;
		else if (process_mu_pwr && clk_cnt[6:0]<7'h7f)
		process_mu_pwr <= 1'b1;
		else process_mu_pwr <= 1'b0;
	end
	
always @ (posedge clk or posedge reset)
if (reset)
	begin
	mu_sdpram_waddr <= 4'h0;
	end

else if (process_mu_pwr)
	begin
	// controlling both mu and 1-mu
	if ( ((clk_cnt[5:0] >= (6'h20 + 1))    // for polynomial of order 8, first entry is mu, then mu^2
	      && (clk_cnt[5:0] <= 6'h3f)  && (clk_cnt[1:0]==2'h2)) )
			{mu_new[mu_width:0], dummy_bit} <= mu_mult_result_r[mu_width*2 : mu_width-1] + 1'b1; //rounding
		else if (clk_cnt[5:0] < (6'h1c))   // for polynomial of order 8
		   mu_new <= {1'b1,{mu_width{1'b0}}};

	// generate mu_sdpram_waddr
	if (clk_cnt[5:0] < 8'h20)	// order 8
			mu_sdpram_waddr[2:0] <= 3'h0;
		else if ((clk_cnt[5:0] >= 6'h20) && (clk_cnt[5:0] <= 6'h3f) && (clk_cnt[1:0]==2'h3))
			// write all 8 locations with 1 or mu^x
		   mu_sdpram_waddr[2:0] <= mu_sdpram_waddr[2:0] + 1'b1;
	mu_sdpram_waddr[3] <= clk_cnt[6];
 
	// generate mu_sdpram_wren
	if ( (clk_cnt[5:0] >= 7'h20) && (clk_cnt[5:0] <= 6'h3f) && (clk_cnt[1:0]==2'h2) )
	       mu_sdpram_wren <= 1'b1;
			   else mu_sdpram_wren <= 1'b0;
			
	end	

//mu_mult_u24_u25	mu_multiplier (		// becomes u26, u27
mu_mult_u26_u27_pipe2	mu_multiplier (		// becomes u26, u27
	.dataa ( mu1 ),	//unsigned 
	.datab ( mu_new),	//signed for polycoeff, unsigned for mu calculation
	.clock ( clk ),
	.clken (process_mu_pwr),	// added 2/6/08
	.result ( mu_mult_result[mu_width*2:0] )
	);
	
always @ (posedge clk)
	mu_mult_result_r[mu_width*2 : mu_width-1] <= mu_mult_result[mu_width*2 : mu_width-1];

endmodule
			
	