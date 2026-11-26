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

//=============================================================================
//     I2S_2_AES3
// This module takes multiple channels of i2s input and converts it to AES format.
// It uses biphase coding, adds preamble x,y,z, user_bit, valid_bits, csb_bit 
// and parity bits.  The MSB first ordering of I2S is reversed to be LSB first
// in AES format.
// This module is meant to be attached downstream of i2s_tx to generate AES.

// This module does not generate the CRC for the channel status block if 
// CSB bits are fed externally (when use_csb_input == 1).  Alternatively, user may 
// predefine one set of status information locally and use it for all channels.

`timescale 1ps/1ps
//========================================================================


// //altera message_off 12010 12030 14130 		// add 10720 14131 for q8.0
module i2s_2_aes3 #(
	parameter num_of_aes_ch = 4,
	parameter use_csb_input = 1		// 1: use aes3_csbit_left_in & aes3_csbit_right_in for csb infomation
									// 0: use local settings for csb info for all channels. 
	)(								

	input reset, 
	input clk_src,

	input [num_of_aes_ch-1: 0] i2s_data_in,
	input i2s_ws_in,
	input i2s_clk_in,
	output reg [num_of_aes_ch-1: 0]aes3_out,
	output reg aes3_right_ch_out,  //low for Channel A, high for Channel B, can be used as a frame clock

	input [num_of_aes_ch-1: 0]aes3_vbit_left_in,
	input [num_of_aes_ch-1: 0]aes3_vbit_right_in,
	// optional user data, and Channel Status Bits
	input [num_of_aes_ch-1: 0]aes3_ubit_left_in,
	input [num_of_aes_ch-1: 0]aes3_ubit_right_in,
	input [num_of_aes_ch-1: 0]aes3_csbit_left_in,
	input [num_of_aes_ch-1: 0]aes3_csbit_right_in,
	output reg [7:0]aes3_frame_count_tx_out,	// 0 -191.  Valid at the beginning of each frame
									// Should be used with "use_csb_input" ==1 to 
									// address individual bits in CSB (Channel status Block)
    output reg aes3_start_of_block_tx_out	// beginning or an AES block or AES frame 0
									

);
`include "log2s.v"
localparam order_num_of_aes_ch = log2s(num_of_aes_ch);

localparam aes_x = 8'b10111000;
localparam aes_z = 8'b11101000;
localparam aes_y = 8'b11011000;

localparam st_aes_idle = 3'h0;
localparam st_aes_preamble_start = 3'h1;
localparam st_aes_preamble_send = 3'h2;
localparam st_aes_audio_send = 3'h3;
localparam st_aes_ctldata_send = 3'h4;
localparam st_aes_parity = 3'h5;

//reg div2clk;
//reg clken_hbit;
wire clken_hbit;
reg i2s_sck_in_1fdly;
reg i2s_sck_in_2fdly;
reg i2s_ws_in_1fdly;
reg i2s_ws_in_2fdly;
reg [num_of_aes_ch-1: 0]sdata_1fdly;
reg [num_of_aes_ch-1: 0]sdata_2fdly;
reg lsbfirst_ws;
reg lsbfirst_ws_1sdly;
//reg [num_of_aes_ch-1: 0]lsbfirst_data;
wire [num_of_aes_ch-1: 0]lsbfirst_data;

reg [2:0] sm_aes_tx;
reg [num_of_aes_ch-1: 0]parity;
reg [2:0] ctldata [num_of_aes_ch-1: 0];
//reg [7:0]aes3_frame_count_tx_out;
reg [7:0]preamble_pulses [num_of_aes_ch-1: 0];
reg [4:0] nn;

reg [order_num_of_aes_ch:0] ch_sel0, ch_sel1, ch_sel2, ch_sel3, ch_sel4, ch_sel5, ch_sel6;
reg [order_num_of_aes_ch:0] ch_sel7, ch_sel8, ch_sel9;

//============================================
//   Step 1. Initialize CSB parameter
//   needed when 'use_csb_input'==0
reg [7:0] crcc_a;
reg [31:0] local_sample_addr;
wire [7:0] csb_block[23:0];
wire csb_bit_local = csb_block[aes3_frame_count_tx_out[7:3]][aes3_frame_count_tx_out[2:0]];
reg [num_of_aes_ch-1: 0]csb_bit_a, csb_bit_b;


generate if (use_csb_input)
always @ (*)
	begin
	csb_bit_a = aes3_csbit_left_in;
	csb_bit_b = aes3_csbit_right_in;
	end
else
always @ (*)
	begin
	csb_bit_a = {num_of_aes_ch{csb_bit_local}};
	csb_bit_b = {num_of_aes_ch{csb_bit_local}};
	end
endgenerate
	
assign csb_block[0] = 8'h01;
					/* byte 0 - 81h
					0: csb <= 1'b1;		// Professional use
					1: csb <= 1'b0;		// Normal Audio
					2,3,4 : csb <= 1'b0;	// no emphasis
					5 : csb <= 1'b0;	// locked
					6 : csb <= 1'b0;	// FS = not indicated
					7 : csb <= 1'b0;
					*/
assign csb_block[1] = 8'h08;
					/* byte 1 - 08h
					8,9,10 : csb <= 1'b0 	// two channel mode
					11 : csb <= 1'b1;
					12,13,14,15 : csb <= 1'b0;	// user bit not indicated
					*/
assign csb_block[2] = 8'h2c;
					/* byte 2 - 2ch
					16,17 : csb <= 1'b0;	// use for main audio
					18 : csb <= 1'b1;
					19 : csb <= 1'b1;		// max audio = 24 bits
					20 : csb <= 1'b0;
					21 : csb <= 1'b1;		*/
assign csb_block[3] = 8'h0;
assign csb_block[4] = 8'h0;
assign csb_block[5] = 8'h0;
assign csb_block[6] = 8'h4f;	// byte 6 (O)RIG = 4f = 01001111
assign csb_block[7] = 8'h52;	// byte 7 R = 52 = 01010010
assign csb_block[8] = 8'h49;	// byte 8 I = 49 = 01001001
assign csb_block[9] = 8'hc7;	// byte 9 G = 47 = 01000111  => 11000111
assign csb_block[10] = 8'hC4;	// D = 44 => C4
assign csb_block[11] = 8'h45;	// E = 45
assign csb_block[12] = 8'hd3;	// S = 53 => d3
assign csb_block[13] = 8'h54;	// T = 54

assign csb_block[14] = local_sample_addr[7:0];	// 14-17 is local sample address code
assign csb_block[15] = local_sample_addr[15:8];	
assign csb_block[16] = local_sample_addr[23:16];	
assign csb_block[17] = local_sample_addr[31:24];	

//assign csb_block[14] = 'h00;	// 14-17 is local sample address code
//assign csb_block[15] = 'h00;	
//assign csb_block[16] = 'h00;	
//assign csb_block[17] = 'h00;	

assign csb_block[18] = 8'h0;	// 18-21 is time of day
assign csb_block[19] = 8'h0;	
assign csb_block[20] = 8'h0;	
assign csb_block[21] = 8'h0;	
assign csb_block[22] = 8'h00;	// b7 - b4 reliable bit, b3-b0 = reserved
assign csb_block[23] = {crcc_a[0],crcc_a[1],crcc_a[2],crcc_a[3],crcc_a[4],crcc_a[5],crcc_a[6],crcc_a[7]};	

wire feedback_a = csb_bit_local ^ crcc_a[7];

//--------------------------------------------------------
// Step 2:
// Create "clken_hbit" per i2s_clk_in input
always @ (posedge clk_src or posedge reset)
if (reset) begin
	//clken_hbit <= 1'b0;
	i2s_sck_in_1fdly <= 1'b0;
	i2s_sck_in_2fdly <= 1'b0;
	i2s_ws_in_1fdly <= 1'b0;
	i2s_ws_in_2fdly <= 1'b0;
	sdata_1fdly <= 1'b0;
	sdata_2fdly <= 1'b0;
	end
else
	begin
	i2s_sck_in_1fdly <= i2s_clk_in;
	i2s_sck_in_2fdly <= i2s_sck_in_1fdly;
	//clken_hbit <= i2s_clk_in ^ i2s_sck_in_1fdly;
	// delay ws and data as well to maintain the timing relationship
	i2s_ws_in_1fdly <= i2s_ws_in;
	i2s_ws_in_2fdly <= i2s_ws_in_1fdly;
	sdata_1fdly <= i2s_data_in;
	sdata_2fdly <= sdata_1fdly;
	end

assign clken_hbit = i2s_sck_in_1fdly ^ i2s_sck_in_2fdly;
//----------------------------------------------------------
// Step 2:
// Detect change of sampling rate by checking upstream i2s_ws_in 
reg [10:0] ws_cnt, ws_length;
reg sa_rate_changed;	
always @ (posedge clk_src or posedge reset)
if (reset)
	begin
	ws_length <='h0;
	ws_cnt <= 'h0;
	sa_rate_changed <= 1'b0;
	end
	else begin
		if (i2s_ws_in_1fdly ^ i2s_ws_in_2fdly)
			begin
			ws_cnt <= 'h0;
			ws_length <= ws_cnt;
			if (ws_cnt != ws_length)
				sa_rate_changed <= 1'b1;
				else sa_rate_changed <= 1'b0;
			end
			else
			ws_cnt <= ws_cnt + 1'b1;
		end
		
//---------------------------------------------------------
//  Step 3:
//  Reverse MSB first in i2s to LSB first for AES
reg [5:0] i2s_wr_addr;
reg [5:0] aes_rd_addr;

// generate wr addr
always @ (posedge clk_src or posedge reset)
if (reset)
	i2s_wr_addr <= 'h0;
	else begin
		if (~i2s_ws_in_1fdly & i2s_ws_in_2fdly)	//falling edge
			begin
			i2s_wr_addr <= 'h0;
			aes_rd_addr <= 'd61;
			end
		else if (clken_hbit & ~i2s_sck_in_2fdly)
			begin
			i2s_wr_addr <= i2s_wr_addr + 1'b1;
			aes_rd_addr <= aes_rd_addr - 1'b1;
			end
		end
	
// instantiate a 64x8 dpram	as a pingpong buffer	
//scdpram_64x8	scdpram_64x8_inst (
scdpram_64xany	#(
	.DATA_WIDTH (num_of_aes_ch)
	) scdpram_64x8_inst (
	.clock ( clk_src ),
	.enable (clken_hbit),
	.data ( sdata_2fdly ),
	.rdaddress ( i2s_wr_addr ),
	.wraddress ( aes_rd_addr ),
	.wren ( 1'b1 ),
	.q ( lsbfirst_data )
	);



			
//----------------------------------------------------------
// Step 4:
// state machine for AES formatter	
always @ (posedge clk_src or posedge reset)
	if (reset) begin
		//div2clk <= 1'b0;
		sm_aes_tx <= st_aes_idle;
		parity <= 'h0;
		aes3_out <= 'h0;
		aes3_frame_count_tx_out <= 8'h0;
		aes3_right_ch_out <= 1'b1;
		aes3_start_of_block_tx_out <= 1'b0;
		local_sample_addr <= 32'h0;
		crcc_a <= 8'hff;
		end
	else if (clken_hbit) 
		begin
		
		if (i2s_sck_in_2fdly==1'b0)
			begin	// align serial data and ws to clken_hbit
			lsbfirst_ws <= i2s_ws_in_2fdly;
			lsbfirst_ws_1sdly <= lsbfirst_ws;
			//lsbfirst_data <= sdata_2fdly;
			end
	
		case (sm_aes_tx)
		st_aes_idle:
			//if (~lsbfirst_ws && lsbfirst_ws_1sdly && ~i2s_sck_in_2fdly)	// incorrect
			if (lsbfirst_ws && ~lsbfirst_ws_1sdly && ~i2s_sck_in_2fdly)	// new i2s word begin
				begin
				aes3_right_ch_out <= 1'b1;
				aes3_out <= 'h0;
				aes3_frame_count_tx_out <= 8'h0;
				nn <='h0;
				sm_aes_tx <= st_aes_preamble_start;
				for (ch_sel7=0; ch_sel7<num_of_aes_ch; ch_sel7=ch_sel7+1'b1)
					preamble_pulses[ch_sel7] <= aes_z;
				end
				
		st_aes_preamble_start : 
			if (sa_rate_changed)
				sm_aes_tx <= st_aes_idle;
			else begin
				aes3_right_ch_out <= ~aes3_right_ch_out;
				aes3_out <= ~aes3_out;
				for (ch_sel6=0; ch_sel6<num_of_aes_ch; ch_sel6=ch_sel6+1'b1)
					if (~aes3_out[ch_sel6]) begin		//vectorize
						preamble_pulses[ch_sel6] <= ~preamble_pulses[ch_sel6];
					end
				nn <= 5'h1;
				sm_aes_tx <= st_aes_preamble_send;
			end

		st_aes_preamble_send : 
			if (sa_rate_changed)
				sm_aes_tx <= st_aes_idle;
			else begin
			for (ch_sel5=0; ch_sel5<num_of_aes_ch; ch_sel5=ch_sel5+1'b1)
				aes3_out[ch_sel5] <= preamble_pulses[ch_sel5][nn];	
			//sub_data[26] <= csb_bit;
			if (nn==7) begin
				sm_aes_tx <= st_aes_audio_send;
				parity <= 'h0;
				nn <= 5'b0;
				end
				else 	nn <= nn + 1'b1;
			end

		st_aes_audio_send : 
			if (sa_rate_changed)
				sm_aes_tx <= st_aes_idle;
			else begin
			//if (div2clk==0)
			if (i2s_sck_in_2fdly==1'b1)
				aes3_out <= ~aes3_out;
			else  begin
				for (ch_sel1=0; ch_sel1<num_of_aes_ch; ch_sel1=ch_sel1+1'b1)
					begin
					if (lsbfirst_data[ch_sel1]) 
						aes3_out[ch_sel1] <= ~aes3_out[ch_sel1];
					parity[ch_sel1] <= parity[ch_sel1] ^ lsbfirst_data[ch_sel1];
					end
				if (nn==23) begin
					sm_aes_tx <= st_aes_ctldata_send; 
				      nn <= 5'b0;
					end
					else nn <= nn + 1'b1;
					end
				for (ch_sel2=0; ch_sel2<num_of_aes_ch; ch_sel2=ch_sel2+1'b1)
					if (~i2s_ws_in) 
						ctldata[ch_sel2] <= {csb_bit_a[ch_sel2], aes3_ubit_left_in[ch_sel2], aes3_vbit_left_in[ch_sel2]};
						else
						ctldata[ch_sel2] <= {csb_bit_b[ch_sel2], aes3_ubit_right_in[ch_sel2], aes3_vbit_right_in[ch_sel2]};
					end


		st_aes_ctldata_send : 
			if (sa_rate_changed)
				sm_aes_tx <= st_aes_idle;
			else begin
				//if (div2clk==0)
				if (i2s_sck_in_2fdly==1'b1)
					aes3_out <= ~aes3_out;
				else  begin
					for (ch_sel3=0; ch_sel3<num_of_aes_ch; ch_sel3=ch_sel3+1'b1)
						begin
						if (ctldata[ch_sel3][nn]) 
							aes3_out[ch_sel3] <= ~aes3_out[ch_sel3];
						parity[ch_sel3] <= parity[ch_sel3] ^ ctldata[ch_sel3][nn];
						end
					if (nn==2) begin
						sm_aes_tx <= st_aes_parity; 
						  nn <= 5'b0;
						end
					else nn <= nn + 1'b1;
					end
			end

		st_aes_parity : 
			if (sa_rate_changed)
				sm_aes_tx <= st_aes_idle;
			else begin
			//if (div2clk==0)
			if (i2s_sck_in_2fdly==1'b1)
				aes3_out <= ~aes3_out;
			else  begin
				for (ch_sel4=0; ch_sel4<num_of_aes_ch; ch_sel4=ch_sel4+1'b1)
					if (parity[ch_sel4]) 
						aes3_out[ch_sel4] <= ~aes3_out[ch_sel4];
				sm_aes_tx <= st_aes_preamble_start; 
			      nn <= 5'b0;
				// Set up for next subframe
				if (~aes3_right_ch_out) begin
					//aes3_right_ch_out <= 1'b1;
					for (ch_sel8=0; ch_sel8<num_of_aes_ch; ch_sel8=ch_sel8+1'b1)
						preamble_pulses[ch_sel8] <= aes_y;
					end
				else begin // end of frame
					//aes3_right_ch_out <= 1'b0;
					if (aes3_frame_count_tx_out == 8'd191)
					    local_sample_addr[31:6] <= local_sample_addr[31:6]+ 3'd3;
					local_sample_addr[5:0] <= 'd0;	// adding this statment will get rid of inferred latch warning.
					
					if (aes3_frame_count_tx_out <= 8'd183)
						begin
							crcc_a[0] <= feedback_a;
							crcc_a[1] <= crcc_a[0];
							crcc_a[2] <= crcc_a[1] ^ feedback_a;
							crcc_a[3] <= crcc_a[2] ^ feedback_a;
							crcc_a[4] <= crcc_a[3] ^ feedback_a;
							crcc_a[5] <= crcc_a[4];
							crcc_a[6] <= crcc_a[5];
							crcc_a[7] <= crcc_a[6];
						end
						// freeze CRC when calculation is done
						else crcc_a[7:0] <= crcc_a;

					if (aes3_frame_count_tx_out== 8'd191) 	
						begin
						aes3_frame_count_tx_out <= 8'h0;
						aes3_start_of_block_tx_out <= 1'b1;
						for (ch_sel9=0; ch_sel9<num_of_aes_ch; ch_sel9=ch_sel9+1'b1)
								preamble_pulses[ch_sel9] <= aes_z;
						crcc_a <= 8'hFF;
						end
					else begin
						aes3_frame_count_tx_out <= aes3_frame_count_tx_out + 8'h1;
						aes3_start_of_block_tx_out <= 1'b0;
						for (ch_sel0=0; ch_sel0<num_of_aes_ch; ch_sel0=ch_sel0+1'b1)
							preamble_pulses[ch_sel0] <= aes_x;
						end
					end
				end
			end
		
		endcase
		
		end
		

endmodule