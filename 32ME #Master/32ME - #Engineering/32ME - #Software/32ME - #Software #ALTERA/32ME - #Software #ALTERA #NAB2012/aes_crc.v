//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_crc.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-01-25 14:27:59-07 $
// /___/   /\    Date Created: Nov 22, 2005
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_crc.v,rcs $
// Revision 1.0  2006-01-25 14:27:59-07  jsnow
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
This module calculates the AES3 CRC value for the channel status data. It
accepts one input bit each time the ce input is asserted and produces one
output bit. The AES3 channel status data is 192 bits long with the last 8 bits
being CRC bits. So, the CRC value is generated for the first 184 bits and then
the eight bits of the CRC value are shifted out serially during the last 8 bits
of the CRC data.

When used in an AES3 transmitter, the dout pin of this module passes through
the din input except during frames 184 to 191 when the CRC bits are output on
dout. Note that there is no latency through this module. The din -> dout path
is combinatorial.

When used in an AES3 receiver, the serial bits out of this module during the
last eight frames can be compared to the received channel status CRC bits to
verify that the CRC data was received correctly.

This module requires an 8-bit frame count input. When the frame count is 191,
the CRC generator is initialized to all 1's as required by the AES3 CRC
generation algorithm. The CRC value is generated starting with frame 0 to 
frame 183. The CRC value is output on frame counts 184 to 191.

Some additional outputs are also produced by the module as it decodes the
frames input. These are:

crc_out_en: asserted during last 8 frames when the CRC value is output from the
module

frame191: asserted during the last frame of the block

Finally, the crc_err output indicates if a CRC error is detected when the
module is uses as a CRC checker in a receiver. During the last 8 frames of 
a block, the din value is compared to the output of the CRC generator. If
any of the 8 bits of the CRC value does not match the value on din, the crc_err
output will go high for the entire frame of any mismatched CRC bit.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module aes_crc (
    input  wire             clk,            // input clock
    input  wire             ce,             // must be asserted once per frame
    input  wire [7:0]       frames,         // frame count input (0 to 191)
    input  wire             din,            // channel status serial input
    output wire             dout,           // channel status bitstream with CRC inserted
    output wire             crc_out_en,     // 1 during last 8 frames of block
    output wire             frame191,       // 1 during last frame of block
    output wire             crc_err);       // 1 when din is not equal to crc[0]
                                            // ... when crc_out_en is asserted

//
// Internal signal definitions
//
reg [7:0]       crc = 8'd0;     // CRC register
wire            crc_fb;         // feedback signal

//
// Decode the frame input and generate the frame191 and crc_out_en signals. The 
// frame191 signal is asserted when frames equals 191. The other signal is 
// asserted starting at frame 184 through frame 191.
//
assign frame191 = frames == 8'd191;
assign crc_out_en = frames[7:3] == 5'd23;

//
// The dout signal is equal to din except during frames 184 to 191 when the
// calculated CRC bits are inserted.
//
assign dout = crc_out_en ? crc[0] : din;

//
// The crc_fb signal is the feedback signal of the CRC polynomial generator.
// During frames 184 to 191, it is forced to zero so that the 8 bits of the
// calculated CRC value can be shifted out of the shift register without being
// modified by the feedback signal.
//
assign crc_fb = crc_out_en ? 1'b0 : din ^ crc[0];

//
// The crc_err signal is asserted during frames 184 to 191 if the LSB of the
// CRC shift register and the din signal do not match.
//
assign crc_err = crc_out_en & (din ^ crc[0]);

//
// This is the CRC register. It shifts one bit the right every time ce is
// asserted, generating the CRC value in the process. It parallel loads with
// all ones when frame191 is asserted.
//
always @ (posedge clk)
    if (ce) begin
        if (frame191)
            crc <= 8'hff;
        else
            crc <= {crc_fb, crc[7], crc[6] ^ crc_fb, crc[5] ^ crc_fb, 
                    crc[4] ^ crc_fb, crc[3:1]};
    end


endmodule
