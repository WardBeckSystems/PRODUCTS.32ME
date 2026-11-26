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
// This reference design file is being provided on an �as-is� basis and as an
// accommodation and therefore all warranties, representations or guarantees of
// any kind (whether express, implied or statutory) including, without
// limitation, warranties of merchantability, non-infringement, or fitness for
// a particular purpose, are specifically disclaimed.  By making this reference
// design file available, Altera expressly does not recommend, suggest or
// require that this reference design file be used in combination with any
// other product not provided by Altera.
//-------------------------------------------------------------------------------------------------


//======================================================================================
//     tdm_in_rx
//  This module interfaces with a parallel TDM bus that each 24-bit audio word is indicated by 
//  a valid signal.  The group of TDM audio is indicated by sop and eop.  
//  The TDM bus can be asynchronous to the SRC clk of 98.304/196.608Mhz
//  The limit on number of channels is the same as the resampler itself.  It accepts any 
//  number of channels less than 2^(order_num_of_ch_pair+1).  The even and odd consecutive channels
//  are treated as channel pair in resampling process.
//-------------------------------------------------------------------------------------

`timescale 1ps/1ps

module tdm_in_rx #(
	parameter num_of_ch_pair = 8,
	parameter order_num_of_ch_pair = (log2s(num_of_ch_pair)<3)? 3 : log2s(num_of_ch_pair),
	parameter order_num_of_ch = order_num_of_ch_pair + 1
	)  (
	input reset, 
	input tdm_in_clk,
	input tdm_in_sop,
	input tdm_in_valid,
	input tdm_in_eop,
	input [23:0] tdm_in_data,
	output reg [6:0] word_waddr,	// 128 word for each channel
	output reg wsel,		// word select to differentiate between even and odd channel
	output reg [num_of_ch_pair-1:0] wren,
	output reg [23:0] wdata,
	// input and output in clk_src domain
	input clk_src,
	input ready_4farrow,
	input soft_start_ena,
	output reg EofCh,
	output reg tdm_started
	);

`include "log2s.v"
reg [num_of_ch_pair-1:0] dpram_ptr;
reg eop_toggle;
reg eop_toggle_1dly;
reg eop_toggle_2dly;
reg tdm_start;
reg tdm_start_1dly;
reg rdy4farrow_sync2wr;

always @ (posedge tdm_in_clk or posedge reset)
	if (reset)
		rdy4farrow_sync2wr <= 1'b0;
		else if (tdm_in_eop && tdm_in_valid)
			rdy4farrow_sync2wr <= ready_4farrow;  	// ready_4farrow is kind of static, so no anti-metastability measure is necessary
	
	
always @ (posedge tdm_in_clk or posedge reset)
	if (reset)
		begin
			dpram_ptr <= 'h0;
			wsel <= 1'b0;
			wren <= 'h0;
			word_waddr <= 1'b0;
			eop_toggle <= 1'b0;
		end
		else begin
			if (tdm_in_sop && tdm_in_valid)
				begin
				// reset dpram target index to 0, wsel to 0
				dpram_ptr <= 'h01;
				wren <= 'h01;
				wsel <= 1'b0;
				// increment the word count within channels.
				word_waddr[6:0] <= word_waddr[6:0] + 1'b1;
				end
			else if (tdm_in_valid)
				begin
				wsel <= ~wsel;
				wren<= dpram_ptr;
				if (!wsel)  // prepare for the next valid that wsel is also 0 
					dpram_ptr <= {dpram_ptr[num_of_ch_pair-2:0],1'b0};
				end
			else
				wren <= 'h0;
				
			if (~soft_start_ena || (soft_start_ena && rdy4farrow_sync2wr) )
				wdata <= tdm_in_data;
			else
				wdata <= 'h0;
				  
			if (tdm_in_valid && tdm_in_eop)	
				eop_toggle <= ~eop_toggle;
			
			end

// generate a single clock EofCh in clk_src domain				
always @ (posedge clk_src or posedge reset)
	if (reset) begin
		EofCh <= 1'b0;
		eop_toggle_1dly <= 1'b0;
		eop_toggle_2dly <= 1'b0;
	end
		else begin
		  eop_toggle_1dly <= eop_toggle;
		  eop_toggle_2dly <= eop_toggle_1dly;
		  if (eop_toggle_1dly != eop_toggle_2dly)
		    EofCh <= 1'b1;
		  else
		    EofCh <= 1'b0;
		end

// generate tdm_started in clk_src domain				
always @ (posedge clk_src or posedge reset)
	if (reset)
		tdm_started <= 1'b0;
		else 
			tdm_started <= tdm_start;
			
// check if	there are valid sop/eop protocol
reg state_sop_eop;		// 0 when sop, 1 when eop
reg state_chk_start;
reg [12:0] valid_cntr;
always @ (posedge tdm_in_clk or posedge reset)
	if (reset) begin
		state_chk_start  <= 'h0;
		state_sop_eop <= 'h0;
		tdm_start <= 1'b0;
		end
		else begin
			if (~state_chk_start)
				begin
				if (tdm_in_sop & tdm_in_valid)
					begin
					state_sop_eop <= 1'b0;
					state_chk_start <= 1'b1;
					end
				else if (tdm_in_eop & tdm_in_valid)
					begin
					state_sop_eop <= 1'b1;
					state_chk_start <= 1'b1;
					end
				end
			else // if (state_chk_start)
				begin
				if (state_sop_eop & tdm_in_sop & tdm_in_valid)
					begin
					state_sop_eop <= 1'b0;
					tdm_start <= 1'b1;
					end
				else if (valid_cntr[12])	// no valid signal for too long
					begin
					tdm_start <= 1'b0;
					state_chk_start <= 1'b0;
					end
				else if (~state_sop_eop & tdm_in_eop & tdm_in_valid)
					state_sop_eop <= 1'b1;
				end
			end

always @ (posedge tdm_in_clk or posedge reset)
	if (reset)
		valid_cntr <= 'h0;
		else begin
			if (tdm_in_valid)
				valid_cntr <= 'h0;
			else if (~valid_cntr[12])
				valid_cntr <= valid_cntr + 1'b1;
				else valid_cntr <= valid_cntr;
			end

endmodule
