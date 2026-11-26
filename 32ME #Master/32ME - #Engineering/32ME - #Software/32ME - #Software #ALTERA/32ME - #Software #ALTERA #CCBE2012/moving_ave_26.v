// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: moving_ave_26.v,v $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:50:15-06 $
// /___/   /\    Date Created: Feb 7, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: moving_ave_26.v,v $
// Revision 1.2  2006-05-22 15:50:15-06  reedt
// Initial Release
//
//
// This module implements a moving average filter by adding new values as they
// enter the module and subtracting values after a fixed delay. Input data,
// data_in must be stable for at least one clock before data_en pulses 
// (i.e a multi-cycle path) in order to meet timing.  This is easily doable if 
// if data_en pulses a maximum of once per 2 clks. The ave_valid output is 
// delayed  by 2 from the input to accomodate the multi-cycle timing.
//------------------------------------------------------------------------------
//
//     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//
//------------------------------------------------------------------------------
`timescale 1ns / 10ps

module moving_ave_26(
  input                 clk,
  input                 reset,
  input                 ptr_reset,
  input [25:0]          data_in, // input data to be averaged
  input                 data_en, // enable signal 1 = take data_in
  
  output wire [25:0]    ave_out, // averaged data 
  output reg            ave_valid // data to match                  
);
  reg                   ptr_reset_1;    // ptr_reset synchronized to clk
  reg                   ptr_reset_2; 
  reg    [25:0]         data_in_reg;   
  reg    [29:0]         moving_sum; // accumulator of  data in values
  wire   [25:0]         data_del; //data delayed through shift register
  reg                   data_en_1;  // data_en delayed
  reg                   data_en_2;
  wire   [26:0]         shift_d;    // data into shift register  
  wire   [26:0]         shift_q;    // data out of shift register
  wire                  shift_en;   // shift register enable
  wire                  preload_out;// preload signal delayed through shift reg
  reg                   preload;    // synchronous SR forces a preload 
   
  assign  shift_d =  {preload,data_in_reg};
  assign  shift_en = preload? 1'b1: data_en_1;
  assign  preload_out = shift_q[26];
  assign  data_del = shift_q[25:0];
  assign  ave_out = moving_sum[29:4];
  
// synchronize and delay control registers  
  always @ (posedge clk or posedge reset) begin
    if (reset) begin
      preload <= 0;
    end
    else begin
      if (ptr_reset_2)
        preload <= 1;
      else if (preload_out)
        preload <= 0;
    end
  end
  
  always @ (posedge clk) begin
    ptr_reset_1 <= ptr_reset;
    ptr_reset_2 <= ptr_reset_1;
    data_en_1 <= data_en;
    ave_valid <= data_en_1;
  
  
    if (!preload)
      data_in_reg <= data_in;
  end  
  
  // shift register to delay data
  shift_reg_27x16 shift_reg_27x16 (
	.CLK(clk),
	.D(shift_d),
	.Q(shift_q),
	.CE(shift_en));


  always @ (posedge clk)
    if (preload) begin
      moving_sum <= data_in_reg << 4;
    end
    else begin
      if (data_en_1)
      moving_sum <= moving_sum - data_del[25:0] + data_in_reg;
    end
  
endmodule
