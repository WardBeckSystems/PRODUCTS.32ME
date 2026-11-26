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

//=======================================================================================
//     fir_vary_taps
// 
// This module multiply and accumulate the FIR coeffs from previous module with both 
// Channels data.  
//----------------------------------------------------------------------------------
`timescale 1ps/1ps
`define add_dithering 1

module fir_vary_taps  # (
	parameter coeff_width = 28,
	parameter data_width = 24,
	parameter order_num_of_ch_pair = 5,
	parameter num_of_dithering_bits = 0
	)	(
	input reset,
	input clk,
	//input [3:0] num_of_dithering_bits,
	input so_ch_pair_period,
	input ready_4farrow_mpx,  // as enable signal for each time slot
	input [order_num_of_ch_pair-1:0] ch_pair_rd_idx,
	input [7:0] sys_clk_cnt,
	input align_signal,
	input signed [1+coeff_width+2-1:0] fir_coeffs,	// 2 supMSB, 1 subLSB bits
	//input signed [coeff_width+2:0] fir_gain_mpx,	//last stage amplificiation to bring the signal back to input level
							//it assume a format of 2.coeff_width plus a 0 in MSB.
	input  [3:0] fir_gain_pwr_mpx,	//last stage amplificiation to bring the signal back to input level
							// valid values are 0,1,2,3,
	input [6:0] initial_raddr_mpx,   //7bits for 2 m4ks, 6 for 1
	input [data_width-1:0] dpram_out_mpx,
	output reg [7:0] word_raddr,   //8bits for 2 m4ks, 7 for 1
	output reg [order_num_of_ch_pair-1:0] fir_ch_rd_idx,	// align with fir word_raddr
	output reg signed [data_width-1:0] firA_out_mpx,
	output reg signed [data_width-1:0] firB_out_mpx,
	output reg [order_num_of_ch_pair-1:0] fir_ch_idx_mpx,	// align with fir_out_valid_mpx
	output reg fir_out_valid_mpx	  
	//output fir_overflow_mpx
	);

`include "log2s.v"	
localparam acc_subLSB = 2;		// bit width on the right side of decimal point
	
// shift register for timing control
reg fresh_session;
reg [10:0]rd_data_dpram;

reg acc_last_clk;
reg acc_last_clk_1clkdly;
reg acc_last_clk_2clkdly;
reg acc_last_clk_3clkdly;
//reg acc_last_clk_4clkdly;
/* synthesis translate_off */
	reg acc_last_clk_5clkdly;
	reg firA_saturate;
	reg firB_saturate;
/* synthesis translate_on */

wire signed [data_width+ 1+coeff_width+2 -1 :0] mult_result;
wire signed [1+coeff_width +acc_subLSB-1:0] acc_data;
//wire [31:0] firB_acc_out;
// 2 supMSB to allow a max gain of 4 relative to normalized center coefficient
wire signed [1+coeff_width+acc_subLSB-1:0] firA_acc_out;  // 2bit head room for FIR gain
wire signed [1+coeff_width+acc_subLSB-1:0] firB_acc_out;

//-------------------------------------------------------------
// Step 0 - 
// Generate pipelined process indicating signals - rd_data_dpram,
// based on align signal	
always @ (posedge clk or posedge reset)
if (reset)
	begin
	rd_data_dpram <= 'h0;
	acc_last_clk_1clkdly <= 1'b0;
	acc_last_clk_2clkdly <= 1'b0;
	fir_out_valid_mpx <= 1'b0;
	acc_last_clk_3clkdly <= 1'b0;
	end
else begin
	if (align_signal)
		rd_data_dpram[0]<= 1'b1;
	else rd_data_dpram[0] <= 1'b0;
	rd_data_dpram[10:1] <= rd_data_dpram[9:0];
	acc_last_clk_1clkdly <= acc_last_clk;
	acc_last_clk_2clkdly <= acc_last_clk_1clkdly;
	acc_last_clk_3clkdly <= acc_last_clk_2clkdly;
	fir_out_valid_mpx <= acc_last_clk_3clkdly;
	end

//---------------------------------------------------------------------
// Step 1 - Generate read address for audio data
// Due to the pipelined nature, and the tight slot utilization, the process
// of fir_vary_taps no longer bounded by the so_ch_pair_period signal.  
// Therefore, a new set of alignment signal are needed - fir_ch_rd_idx 
// (for dpram output), fir_ch_idx_mpx (for FIR output), latched_fir_gain_pwr
always @ (posedge clk)
if (so_ch_pair_period)
		fresh_session <=1'b1;
	else if (!ready_4farrow_mpx)  //?? following extended beyond ready_4farrow_mpx
		fresh_session <= 1'b0;
	else if (fresh_session && rd_data_dpram[0]  && ~rd_data_dpram[2])
		fresh_session <= 1'b0;

always @ (posedge clk or posedge reset)
if (reset)
	word_raddr <= 'h0;
else
	begin
	//if ((sys_clk_cnt[7:1] == 7'h9) && rd_data_dpram)
	if (fresh_session && rd_data_dpram[0]  && ~rd_data_dpram[2])
		begin	// initial rdaddr
		word_raddr[7:0] <= {1'b0,initial_raddr_mpx[6:0]};
		//fresh_session <= 1'b0;
		end
	else if (rd_data_dpram[0])
		begin
		word_raddr[6:0] <= word_raddr[6:0] - 1'b1;   // new data first, then old data
		word_raddr[7] <= 1'b0;   // for channel A
		end
	else if (rd_data_dpram[1])
		word_raddr[7] <= 1'b1;   // for channel B
	end

always @ (posedge clk or posedge reset)
if (reset)
	fir_ch_rd_idx <= 'h0;
	else if (rd_data_dpram[0] && ~rd_data_dpram[2])
		fir_ch_rd_idx <= ch_pair_rd_idx;
//---------------------------------------------------------------------
// Step 2 - Multiply Audio data with the coefficients

/*
amult_s30_s27	fir_vary_mult (   //for Stratix family
	.clock0 ( clk ),
	.dataa_0 ( amult_s24_input ),
	.datab_0 ( amult_s27_input ),
	.ena0 ( ready_4farrow_mpx), 	// (mult_clken ),
	.result ( mult_result[32+coeff_width:0] )
	);
*/
	
mult_s24_s31_pipe3	fir_vary_mult (	// generic, need 3 pipelining due to cycloneII/III
	//.clken ( ready_4farrow_mpx ),
	.clken ( 1'b1),
	.clock ( clk ),
	.dataa ( dpram_out_mpx[23:0] ),		// data
	.datab ( fir_coeffs[1+coeff_width+2-1:0] ),		// coeff
	.result ( mult_result[data_width+1+coeff_width+2-1:0] )
	);

//---------------------------------------------------------------------
// Step 3 - Accumulate the products of Audio data & coefficients
// Use LPM_accumulator, acc_fir_a itself does not saturate, but wraps.
// Therefore, 2 extra significant bits are used to guard against overflow, just in case.
// The output is scaled to be slightly less than the input 



assign acc_data[1+ coeff_width+acc_subLSB-1:0] = 
		mult_result[data_width+1+coeff_width+2-1: data_width +2 -acc_subLSB ];  // 1 guard bit
// assign acc_data[coeff_width+acc_subLSB-1:0] = 
//		mult_result[2*coeff_width+2-1: coeff_width +2 -acc_subLSB ];  // No guard bit, may need to check overflow


wire firA_acc_overflow;
wire firB_acc_overflow;
//wire acc_chA_clken = (rd_data_dpram_7clkdly || acc_last_clk )&& ready_4farrow_mpx;
wire acc_chA_clken = (rd_data_dpram[7] || acc_last_clk );
//wire acc_chA_sload = fresh_load_7 && rd_data_dpram_7clkdly;
wire acc_chA_sload = ~rd_data_dpram[9] && rd_data_dpram[7];
acc_fir_a	acc_fir_chA (		// 31 bit input, 31 bits output.  One more guard bit added
	.data ( acc_data ),
	.cin (1'b0),
	.clock ( clk ),
	.sload (acc_chA_sload ),
	.clken ( acc_chA_clken ),
	.result ( firA_acc_out ),
	.overflow ( firA_acc_overflow )	// guarantee not to overflow as long as worst case gain is less than 4
	);

//wire acc_chB_clken = (rd_data_dpram_8clkdly || acc_last_clk_1clkdly) && ready_4farrow_mpx;
wire acc_chB_clken = (rd_data_dpram[8] || acc_last_clk_1clkdly);
//wire acc_chB_sload = fresh_load_8 && rd_data_dpram_8clkdly;
wire acc_chB_sload = ~rd_data_dpram[10] && rd_data_dpram[8];
acc_fir_a	acc_fir_chB (
	.data ( acc_data ),
	.cin (1'b0),
	.clock ( clk ),
	.sload ( acc_chB_sload ),
	.clken ( acc_chB_clken ),
	.result ( firB_acc_out ),
	.overflow ( firB_acc_overflow )
	);

always @ (posedge clk)
	begin
		// need one more clock enable to push the data out
		acc_last_clk <= rd_data_dpram[8] & ~rd_data_dpram[6] & ~rd_data_dpram[5];
	end

//---------------------------------------------------
// Step 4 : Normalize to 0 dB gain and dithering
wire signed [1+coeff_width+acc_subLSB-1:0] firA_norm;
wire signed [1+coeff_width+acc_subLSB-1:0] firB_norm;
reg [3:0]latched_fir_gain_pwr;
always @ (posedge clk)
	if (sys_clk_cnt[7:6]==2'b01 )	//'h40-'h7f
		latched_fir_gain_pwr <= fir_gain_pwr_mpx;

//assign firA_norm = fir_gain_pwr_mpx[3]? 
assign firA_norm = latched_fir_gain_pwr[3]? 
		{firA_acc_out >>> latched_fir_gain_pwr[2:0]}:  // negative power, shift right
		firA_acc_out <<< latched_fir_gain_pwr[2:0];  // positive power, shift left
//assign firB_norm = fir_gain_pwr_mpx[3]?
assign firB_norm = latched_fir_gain_pwr[3]?
		{firB_acc_out >>> latched_fir_gain_pwr[2:0]}:
		firB_acc_out <<< latched_fir_gain_pwr[2:0];  // positive power, shift left
`ifdef add_dithering
reg  [9:0] lfsr;  // for 10 bits, x^10+x^7+1
reg  [9:0] dither_value;
always @(posedge clk or posedge reset)
if (reset)
	begin
	lfsr <= 'h1;
	dither_value <= 'h0;
	end
	else if (acc_last_clk && (fir_ch_idx_mpx==3'h0))
		begin
		lfsr <= {lfsr[3]^lfsr[0],lfsr[9:1]};	// 10 bit
		dither_value <= (lfsr & ~(10'h3ff << num_of_dithering_bits));
		end
`endif		
		
reg signed [1+data_width+2-1:0] firA_dith;
reg signed [1+data_width+2-1:0] firB_dith;

always @ (posedge clk)
begin
	if (acc_last_clk_1clkdly)
	`ifdef add_dithering
		// back to one guard bit as it is normalized
			firA_dith <= firA_norm[1+coeff_width+acc_subLSB-1:coeff_width-data_width] 
				+ dither_value; //dithering
	`else
		firA_dith <= firA_norm[1+coeff_width+acc_subLSB-1:coeff_width-data_width]+2'h2;//rounding
	`endif
	if (acc_last_clk_2clkdly)
	`ifdef add_dithering		
		firB_dith <= firB_norm[1+coeff_width+acc_subLSB-1:coeff_width-data_width] 
				+ dither_value; //dithering
	`else
		firB_dith <= firB_norm[1+coeff_width+acc_subLSB-1:coeff_width-data_width] + 2'h2;
	`endif		
end
//---------------------------------------------------
// Step 5 :  
// check overflow and generate output, at the same time,
// output the associated ch_idx


// Prevent overflow, just in case
always @ (posedge clk )
 //if (acc_last_clk_4clkdly && ready_4farrow_mpx)  // ??
 if (acc_last_clk_2clkdly )
	begin
	 if ( /*(firA_dith[2+coeff_width+2-1]!= firA_dith[1+coeff_width+2-1]) &&*/
			 (firA_dith[1+data_width+2-1]!= firA_dith[0+data_width+2-1]) )
			// saturated
	    begin
		firA_out_mpx <= {firA_dith[1+data_width+2-1], {23{~firA_acc_out[1+data_width+2-1]}} };	// Max neg/pos number
		/* synthesis translate_off */
		firA_saturate <= 1'b1;
		/* synthesis translate_on */
		end
	else   begin
		firA_out_mpx <= firA_dith[data_width+2-1:2];
		/* synthesis translate_off */
		firA_saturate <= 1'b0;
		/* synthesis translate_on */
		end
end

	
always @ (posedge clk )
if (acc_last_clk_3clkdly )
	begin  
	 if ( /*(firB_dith[2+coeff_width+2-1]!= firB_dith[1+coeff_width+2-1])&& */
			(firB_dith[1+data_width+2-1]!= firB_dith[0+data_width+2-1]) )
	    begin
		firB_out_mpx <= {firB_dith[1+data_width+2-1], {23{~firB_dith[1+data_width+2-1]}} };	// Max neg/pos number
		/* synthesis translate_off */
		firB_saturate <= 1'b1;
		/* synthesis translate_on */
		end
	else
		begin
		firB_out_mpx <= firB_dith[data_width+2-1:2];
		/* synthesis translate_off */
		firB_saturate <= 1'b0;
		/* synthesis translate_on */
		end
end

reg [order_num_of_ch_pair-1:0] temp_ch_idx;
always @ (posedge clk )
begin
	if (sys_clk_cnt[6:0]==7'h3f)
		temp_ch_idx <= ch_pair_rd_idx;
	if (rd_data_dpram[7] && ~rd_data_dpram[5] )		//align with the need of fir_gain_pwr
		fir_ch_idx_mpx <= temp_ch_idx;
end
//---------------------------------------------------------------------------
// End of design
//---------------------------------------------------------------------------			

		
endmodule