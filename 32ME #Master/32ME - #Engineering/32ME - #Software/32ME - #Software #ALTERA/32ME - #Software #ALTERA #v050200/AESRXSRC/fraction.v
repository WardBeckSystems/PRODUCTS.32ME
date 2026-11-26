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

//==================================================================================
//      fraction
//   This module generates serially a fraction from a numerator and denominator.  Therefore,
// if numerator>= denumerator, quotient should be all 1's or the biggest fraction (2^26-1)/2^26
// If numerator = 0, quotient should be 0;
//   Currently, if both numerator and denominator are both 0's, quotient is 3FFFF.
//   However, resampler should never have 0's in numerator or denominator in an operating channel
//----------------------------------------------------------------------------------------
`timescale 1ps/1ps
//`include "resampler_parameter.h"

module fraction #(
	parameter mu_width = 26,
	parameter mu_denom_width = 26
	) 
	(
	input clk,
	input reset,
	input ch_en_mpx,
	input load_data,
	input unsigned [mu_denom_width-1: 0] numer,
	input unsigned [mu_denom_width-1: 0] denom,
	output reg unsigned [mu_width-1:0] poly_mu
	);


wire [mu_denom_width:0] remainder;
reg [mu_denom_width:0] num;
reg [mu_denom_width-1:0] den;
reg [mu_width-1:0] quot;	// 1 more bit for rounding
reg divide_en;
reg [4:0] step_cnt;
reg load_data_1clkdly;
reg load_data_2clkdly;
reg unsigned [mu_width-1:0] quotient;

always @ (posedge clk)
if (ch_en_mpx) 
	begin
   	load_data_1clkdly <= load_data;
   	load_data_2clkdly <= load_data_1clkdly;
	poly_mu <= quotient;  
	end

always @ (posedge clk or posedge reset)
	if (reset) begin
		quotient <= 'h0;
		divide_en <= 1'b0;
		num <= 19'h0;
		den <= 'h0;
		step_cnt <= 5'h0;
		end
	else if (load_data_2clkdly) begin
		num[mu_denom_width:0] <= {/*(mu_width-mu_denom_width)'b0,*/ numer[mu_denom_width-1:0],1'b0};
		den[mu_denom_width-1:0] <= denom[mu_denom_width-1:0];
		quot <= 'h0;
		divide_en <= 1'b1;
		step_cnt <= 5'h0;
		end
	else if (divide_en) begin
		if (step_cnt == (mu_width)) begin	 // truncate
		//if (step_cnt == (mu_width+1)) begin	// 1 more bit for rounding
			divide_en <= 1'b0;
			quotient[mu_width-1:0] <= quot;	// truncate
			//quotient[mu_width-1:0] <= quot[mu_width:1] + quot[0];	// rounding
			end
			else
			step_cnt <= step_cnt + 1'b1;
			
		quot<= {quot[mu_width-2:0], ~remainder[mu_denom_width]};	// truncate
		//quot<= {quot[mu_width-1:0], ~remainder[mu_denom_width]};	// 1 more bit for rounding
		if (remainder[mu_denom_width]==0)  //positive
			num<={remainder[mu_denom_width-1:0], 1'b0};
			else 
			num <= {num[mu_denom_width-1:0],1'b0};
		end
		
assign		remainder = num - den;
		
endmodule

	
	