//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: ratio_filt.v,v $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:49:02-06 $
// /___/   /\    Date Created: May 8, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: ratio_filt.v,v $
// Revision 1.1  2006-05-22 15:49:02-06  reedt
// Initial Release
//
//
// This module  performs an averaging filter on the calculated ratio.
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

module ratio_filt(
  input                 mclk,       // high frequency processing clock   
  input                 reset, 
  input                 ptr_reset,  // pointer_reset
  input                 locked,     // ratio locked flag
  input    [25:0]       calc_ratio,    // calculated output to input ratio 4.22
  input                 take_calc_ratio, // pulse indicates calc_ratio is valid
  input                 term_cnt_in, // input clock terminal count:new ratio
      
  output wire   [25:0]  calc_ratio_filt,// calc_ratio after low pass_filter
  output wire           tk_c_ratio_filt // Pulse: take calc_ratio_filt
);
    

  reg                   new_ratio_pending;// the next ratio calculation is new
  reg                   take_new_ratio;   // signals a new calculated ratio
  reg                   ave_reset;        // resets the average to current input
  
  
// determine the timing of a new ratio calculation
  always @ (posedge mclk or posedge reset)  begin
    if (reset) begin
      new_ratio_pending <= 0;
      take_new_ratio  <= 0;
      ave_reset <= 0;
    end
    else begin
       take_new_ratio <= new_ratio_pending && take_calc_ratio;         

      if (term_cnt_in)
        new_ratio_pending <= 1;
      else if (take_new_ratio)
        new_ratio_pending <= 0;  
        
      ave_reset <= ptr_reset | (take_calc_ratio && !locked);          
    end
  end
  
  
 
  
  // ratio filter
  moving_ave_26 moving_ave_26(
    .clk             (mclk),
    .reset           (reset),
    .ptr_reset       (ave_reset),
    .data_in         (calc_ratio),
    .data_en         (take_new_ratio),
    
    .ave_out         (calc_ratio_filt),
    .ave_valid       (tk_c_ratio_filt)   
  );
   
  endmodule	
