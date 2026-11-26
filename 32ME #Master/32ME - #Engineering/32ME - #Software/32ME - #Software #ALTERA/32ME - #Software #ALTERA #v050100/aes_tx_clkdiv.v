//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_tx_clkdiv.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:33:23-06 $
// /___/   /\    Date Created: Mar 29, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_tx_clkdiv.v,rcs $
// Revision 1.0  2006-05-22 15:33:23-06  jsnow
// Initial version.
//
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
/*
This module is an example of a clock divider to generate the three clock
enables required by the AES3 Tx module. When provided with a 24.576 MHz clock
input, this module can produce clock enables for sample rates based around
48 kHz, up to 192 kHz. When provided with a 22.5792 MHz clock, this module 
can produce clock enables for sample rates based around the 44.1 kHz, up to
 176.4 kHz.

The divisor input sets the audio sample rate. The input clock is divided by
the divisor+1 to produce the bi-phase symbol rate clock enable. The bit rate 
clock enable is half the frequency of the bi-phase symbol clock enable. The
sample rate (word) clock enable is equal to the bit rate clock enable divided
by 64.

With a 24.576 MHz clock input, the following audio sample rates are generated
by the divisor values shown below:

divisor     Sample Rate
   0          192 kHz
   1           96 kHz
   3           48 kHz
   5           32 kHz
  11           16 kHz
  
With a 22.5792 MHz clock input, the following audio sample rates are generated
by the divisor values shown below:

divisor     Sample Rate
   0         176.4 kHz
   1          88.2 kHz
   3          44.1 kHz
   7          22.05kHz

The divisor inputs should only be changed synchronously with clk. To prevent 
runt intervals, the divisor inputs should only change when ce_word is asserted.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module aes_tx_clkdiv (
    input  wire             clk24mhz,        // input clock
    input  wire 				 lr_pulse,
	 input  wire				 mclk,
	 //input  wire [3:0]       divisor,    // first stage divisor
    output wire 				 lr_pulse_out,
	 output reg					 lr_pulse_5xmclk,
	 output wire             ce_bp,      // bi-phase symbol rate ce
    output wire             ce_bit,     // bit rate ce
    output wire             ce_word);   // sample rate word ce

//
// Signal definitions
//
reg [8:0]	tx_clken_gen = 9'd0;
reg [2:0]	lr_pulse_count = 3'b10;


always @(posedge clk24mhz) begin
	tx_clken_gen <= tx_clken_gen + 9'd1;
	
	if (lr_pulse)
		lr_pulse_out = 1;
	else
		lr_pulse_out = 0;
end	


always @(posedge mclk) begin
	if (lr_pulse_out) begin
		lr_pulse_5xmclk = 1;
		lr_pulse_count = 3'b100;
	end
	else if (lr_pulse_count > 3'b000)
		lr_pulse_count --;
		
	else
		lr_pulse_5xmclk = 0;
		
end

assign ce_bp = &tx_clken_gen[1:0];
assign ce_bit =&tx_clken_gen[2:0];
assign ce_word =&tx_clken_gen;


endmodule
