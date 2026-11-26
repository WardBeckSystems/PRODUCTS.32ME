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

//=======================================================================
//      I2S_TX 
//   This module takes the time multiplexed output (firA_out_mpx, etc) from
//   the upstream module (fir_vary_taps) and converts it to multiple i2s interface
//   with one i2s_data signal per stereo channel.
//   Both i2s_ws and i2s_sdata are generated relative to the rising edge of i2s_sclk,
//   so that there is ample setup and hold time margin for external interface. External 
//   hold time and setup time margin is about 2 operating clock periods minimum.
//   MSB of data aligned one clock after i2s_ws transitioned. All channels share the same 
//   i2s_ws and i2s_clk.
//   A ping-pong buffer (dpram) is used here to buffer write data.  fir output data 
//   is written in one block while i2s data are read from the other block in a sample
//   period.  Therefore, there is only a certain window that the block address can be
//   swapped.
//=====================================================================
`timescale 1ps/1ps

module i2s_tx  #(
	parameter sys_clk_freq = 2,
	parameter num_of_ch_pair=8,
	parameter order_num_of_ch_pair = (log2s(num_of_ch_pair)<3)? 3 : log2s(num_of_ch_pair)
	)
	(
	input reset,
	input clk_src,
	input [2:0]out_sa_rate_divider,	// output sample rate divider based on 192k
									// 1 : 192khz
									// 2 : 96khz
									// 3 : 64khz
									// 4 : 48khz
									// 5 : 38.4khz
									// 6 : 32khz
									// 8 : 24khz

	input [order_num_of_ch_pair-1:0] ch_pair_rd_idx,
	input [9:0] sys_clk_cnt,
	input [order_num_of_ch_pair-1:0] fir_ch_idx_mpx,
	input fir_out_valid_mpx,
	input [23:0] firA_out_mpx,	// 0 if not ready
	input [23:0] firB_out_mpx,
	output reg [num_of_ch_pair -1 : 0] i2s_data,
	output reg i2s_ws,
	output reg i2s_sclk
	);
`include "log2s.v"
//localparam order_num_of_ch_pair = log2s(num_of_ch_pair);
localparam i2s_mode_vector = 8'hff;		// should always set to 8'hff
		// 1 for i2s mode or MSB first, one bit per channel
		// 0 for AES mode or LSB first (only for use together with AES_formatter). 

//=======================================================================
//   Step 0 
//  Determine when to switch the block_address or start the i2s signalling.
//  This point should be just after ch7 (out of 0-7) finished writing its fir output.
reg i2s_start_pt;
always @ (posedge clk_src)
	i2s_start_pt <= ((sys_clk_cnt == 'h20) && (ch_pair_rd_idx=='h0));


//=======================================================
// Step 1
// Prepare i2s_clk and i2s_ws for different output sample rate
// i2s_clk is used downstream (optionally) to generate aes3 signal
//
// It is a bit tricky to determine when to start the i2s signal.  We can't
// just use slot0 or 1 as a reference because, depends on the output sample
// rate, the fir output of ch0 may reside in slot0, or 1.  So, we can only
// rely on fir_out_valid_mpx and fir_ch_idx_mpx as a reference.  What if
// channel 0 has no output?  With i2s_start_pt, channel 0 doesn't need to be
// active.

reg [2:0] unit_clk;	
reg [10:0]i2s_uclkcnt;	// takes 1024 unit clock for a period of 8 channels
						// i2s_uclkcnt[10] generates the block address
reg unit_clk_en;
reg pre1_i2s_ws;
reg pre2_i2s_ws;
reg aligned;
reg aligned_1sa_period_dly;

// unit_clk and i2s_uclkcnt is necessary to create i2s_clk.
// They are designed so that there are 16 unit_clk_en per i2s_clk period.
// i2s_data for all channels are output successively within half i2s_clk period,
// while the rest of i2s_clk period are used for setup and hold margin.
always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	unit_clk_en <= 1'b0;
	unit_clk<= 'h1;
	end
else begin
	if (i2s_start_pt)	// regardless if ch0 is active or ready
		begin
		unit_clk <= 'h1;
		unit_clk_en <= 1'b1;
		end
	else if (unit_clk >= (out_sa_rate_divider>>(3-sys_clk_freq)) )
		// if clk is 98M and out_sa_rate_divider is 1, the RHS term is 0.
		// if clk is 98M and out_sa_rate_divider is 2, the RHS term is 1.
		// if clk is 197M and out_sa_rate_divider is 1, the RHS term is 1.
		// All cases will set unit_clk_en always true.  In first case, only
		// 4 channels can be supported
		begin
		unit_clk <= 'h1;
		unit_clk_en <= 1'b1;
		end
	else begin
		unit_clk <= unit_clk + 1'h1;
		unit_clk_en <= 1'b0;
		end
	end

always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	i2s_uclkcnt <= 'h0;
	i2s_sclk <= 'b0;
	aligned <= 1'b0;
	aligned_1sa_period_dly <= 1'b0;
	end
else begin	
	if (i2s_start_pt)
		begin  // align i2s_uclkcnt to beginning of a sample period.
			if (out_sa_rate_divider == sys_clk_freq)
				i2s_uclkcnt[9:0] <= 'h0;
			else if ((out_sa_rate_divider == 1) && (sys_clk_freq==2))
				i2s_uclkcnt[8:0] <= 'h0;
			else
			i2s_uclkcnt[9:0] <= 'h0;
			end
		else if (unit_clk_en)
			i2s_uclkcnt <= i2s_uclkcnt + 1'b1;
	// reading serial data is one sample period behind write due to the pingpong buffer.
	if (fir_out_valid_mpx)
			aligned <= 1'b1;
	if (i2s_start_pt)
		aligned_1sa_period_dly <= aligned;

	if (unit_clk_en)
		begin
			if ((out_sa_rate_divider==1) && (sys_clk_freq==2))
				begin	// only when 98Mhz and 192Khz combination
					i2s_sclk <= ~i2s_uclkcnt[2];	
					pre2_i2s_ws <= i2s_uclkcnt[8];
				end
				else begin
					i2s_sclk <= ~i2s_uclkcnt[3];	
					pre2_i2s_ws <= i2s_uclkcnt[9];
				end
			// i2s_ws is delayed to allow a couple 98M cycles hold time margin
			// for external relative to i2s_clk
			pre1_i2s_ws <= pre2_i2s_ws;
			i2s_ws <= pre1_i2s_ws;
		end
	end
	

//=========================================================
//  Step 2 : Generate write address
//  Channel A is written at the lower 32bit word and chB is at upper 32bit word

reg wren;
reg wrB;		// word address, high for channel B.
reg block_addr;

always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	wren <= 1'b0;
	wrB <= 1'b0;
	block_addr <= 1'b0;
	end
else begin
		wrB <= fir_out_valid_mpx || (wrB && ~unit_clk_en);
		wren <= fir_out_valid_mpx || wrB || (wren && ~unit_clk_en);
		if (i2s_start_pt) 
			block_addr <= ~block_addr;
end

wire [23:0] audioA_B = ~wrB ? firA_out_mpx : firB_out_mpx;

//=========================================================
//  Step 3 : Generate read address

reg bram_rden;
reg [order_num_of_ch_pair-1:0] ch_raddr;
wire [5:0] bit_raddr;
reg [order_num_of_ch_pair : 0] select_8;
wire i2s_data_mpx;

always @ (posedge clk_src or posedge reset)
	if (reset)
		begin
			bram_rden <= 1'b0;
			ch_raddr <= 'h0;
			end
	else begin
		if ((i2s_uclkcnt[3:0]==4'h02) && unit_clk_en)
			begin
			ch_raddr <= 'h0;
			bram_rden <= 1'b1;
			end
			else if (bram_rden == 1'b1)
				{bram_rden,ch_raddr} <= {bram_rden,ch_raddr} + 1'b1;
		end
		
	// based on the output mode (i2s vs AES3) parameter, each channel output data
	// per the mode selection.  i2s mode is MSB first while AES3 is LSB first.
assign bit_raddr[4:0] = i2s_mode_vector[i2s_uclkcnt[2:0]] ? 
							(((out_sa_rate_divider==1) && (sys_clk_freq==2))?		// I2S mode, MSB first
								~i2s_uclkcnt[7:3]: ~i2s_uclkcnt[8:4])
							: (((out_sa_rate_divider==1) && (sys_clk_freq==2))?	
								(i2s_uclkcnt[7:3]+2'h2) : (i2s_uclkcnt[8:4]+2'h2));
								
assign bit_raddr[5] = ((out_sa_rate_divider==1) && (sys_clk_freq==2))?
							i2s_uclkcnt[8] :
							i2s_uclkcnt[9];

// Only allow i2s_data to be output only if the corresponding fir_out_valid_mpx is detected
reg [num_of_ch_pair-1:0] i2s_data_rdy;
reg [num_of_ch_pair-1:0] i2s_data_rdy_1period_dly;
always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	i2s_data_rdy <= 'h0;
	i2s_data_rdy_1period_dly <= 'h0;
	end
else begin
	if (i2s_start_pt)
		i2s_data_rdy <= 'h0;
	else if (fir_out_valid_mpx)
		i2s_data_rdy[fir_ch_idx_mpx] <= 1'b1;
	
	if (i2s_start_pt)
		i2s_data_rdy_1period_dly <= i2s_data_rdy;
	end
	
//=============================================================	
//   Step 4 : Writing/Reading of memory
sdpram_128x24	# (
	.addr_width (order_num_of_ch_pair + 2)
	) i2s_sdpram  (
	.data ( {1'b0,audioA_B[23:0],7'h0} ),	// i2s format has the MSB started at second bit time
								// relative to i2s_ws
	.wren ( wren),
	.wraddress ( {block_addr, fir_ch_idx_mpx[order_num_of_ch_pair-1:0], wrB} ),	// wrB has same polarity as i2s_ws
	.rdaddress ( {~block_addr,ch_raddr[order_num_of_ch_pair-1:0], bit_raddr[5], bit_raddr[4:0]} ),
	.clock ( clk_src ),
	.rden (bram_rden),	
	.q ( i2s_data_mpx )
	);

//=============================================================	
// demultiplex i2s_data_mpx.
reg [order_num_of_ch_pair:0] ch_raddr_1dly, ch_raddr_2dly;

// creating index to extract i2s_data_mpx.
always @ (posedge clk_src or posedge reset)
	if (reset)
		begin
			ch_raddr_1dly <= 'h0;
			ch_raddr_2dly <= 'h0;
		end
		else begin	
			ch_raddr_1dly <= {~bram_rden,ch_raddr};
			ch_raddr_2dly <= ch_raddr_1dly;
			end

			
always @ (posedge clk_src or posedge reset)
if (reset)
	i2s_data <= 'h0;
else 
begin
	for (select_8='h0; select_8 < num_of_ch_pair; select_8 = select_8 + 1'b1)
		if ((select_8[order_num_of_ch_pair:0] == ch_raddr_2dly) // need -'h2 for SRAM latency
			)	
			begin
			if (aligned_1sa_period_dly)  // && unit_clk_en)
				i2s_data[select_8] <= i2s_data_mpx && i2s_data_rdy_1period_dly[select_8];
				else //   if (unit_clk_en)
				i2s_data[select_8] <= 1'b0;
			end
end



endmodule


