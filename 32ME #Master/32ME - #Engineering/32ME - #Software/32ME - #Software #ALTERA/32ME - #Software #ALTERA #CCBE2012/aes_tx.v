//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_tx.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-01-26 10:14:53-07 $
// /___/   /\    Date Created: Aug 27, 2005
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_tx.v,rcs $
// Revision 1.1  2006-01-26 10:14:53-07  jsnow
// Added initial values for signals for simulation.
//
// Revision 1.0  2006-01-25 14:29:29-07  jsnow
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
This modules implements an AES3 compliant transmitter. It accepts 24-bit audio
data, a channel status bit, a user data bit, and a valid bit for two channels
whenever the ce_word clock enable signal is asserted. It interleaves the two
channels, serializes the data, and bi-phase mark encodes the bitstream. The
encoded bitstream is output on the serout port.

The module requires a clock and three clock enables. The clock must be related
to the sample rate of the audio data. It may be a multiple of the audio sample
rate. The ce_word clock enable is used with the input clock to clock data into
the transmitter at the audio sample rate. The transmitter will accept one audio
word for each channel, along with the associated valid, user data, and channel
status bits for each channel, on the rising edge of clk whenever ce_word is
asserted.

In addition, the module requires two additional clock enables called ce_bit and
ce_bp. ce_bit is used with clk to clock the portion of the transmitter logic 
that runs at the bit rate. There are 64-bits in a frame. ce_word is asserted 
once per frame so ce_bit must be asserted 64 times per frame. ce_bp is the 
bi-phase encoded bitstream clock enable. It must be asserted 128 times per 
frame. 

Example: A 24.576 MHz reference clock is connected to the clk port of the 
aes_tx module. The audio sample rate is 48 kHz. ce_word must be asserted once
every 512 clock cycles (24.576 MHz / 48 kHz = 512). ce_bit must be asserted
once every eight clock cycles (48 kHz * 64 bits = 3.072 MHz so 24.576 MHz /
3.072 MHz = 8). ce_bp is asserted once every four clock cycles because it must 
run twice as fast as the bit rate. (24.576 MHz / 4 = 6.144 MHz).

The minimum clock frequency required to support 48 kHz sampled audio is
6.144 MHz. If a 6.144 MHz clock is provided to the aes_tx module, ce_bp would
always be asserted high. ce_bit would be asserted every other clock cycle.
And, ce_word would be asserted once every 128 clock cycles (6.144 MHz / 128 =
48 kHz).

Each channel has a channel status input bit (cs1 and cs2). The AES3 channel
status information consists of 192 bits per channel. The cs1 and cs2 pins
must be given a serial stream of 192 channel status bits starting with bit 0
of byte 0 and ending with bit 7 of byte 23. The frame0 input port is used to
indicate to the transmitter when bit 0 of byte 0 is present on the cs1 and cs2
inputs. A high on this signal forces the transmitter to generate a Z preamble 
marking the start of a block of 192 frames. frame0 must be asserted high once 
every 192 frames (once every 192 times that ce_word is asserted).

Each channel has a user data input bit (user1 and user2). These work just like
the channel status bits. A serial stream of 192 user data bits can be fed
to each user data input port. One user data bit from each channel will be sent
each frame. User data bit 0 of byte 0 must be present on the user data input
ports when frame0 is 1. User data is an optional part of the AES3 spec. If
user data is not required, tie the two user data input ports low.

Each channel has a valid bit input port (valid1 and valid2). These ports are
used to indicate whether the associated audio sample word is valid. The valid
bits are inserted into each frame. If an audio channel is valid, the associated
valid bit must be low.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module aes_tx (
    input  wire             clk,        // input clock
    input  wire             rst,        // async reset input
    input  wire             ce_word,    // word clock enable
    input  wire             ce_bit,     // bit clock enable
    input  wire             ce_bp,      // bi-phase clock enable (2X bit rate)
    input  wire [23:0]      audio1,     // channel 1 audio word
    input  wire             cs1,        // channel 1 channel status bit
    input  wire             valid1,     // channel 1 valid bit (valid = 0)
    input  wire             user1,      // channel 1 user data bit
    input  wire [23:0]      audio2,     // channel 2 audio word
    input  wire             cs2,        // channel 2 channel status bit
    input  wire             valid2,     // channel 2 valid bit (valid = 0)
    input  wire             user2,      // channel 2 user data bit
    input  wire             frame0,     // 1 indicates frame 0
    output reg              serout);    // AES3 serial bitstream output

//
// Internal signal definitions
//
reg             frame0_reg = 1'b0;  // input register for frame0
reg  [26:0]     inreg1 = 0;         // input registers for audio, cs, and valid
reg  [26:0]     inreg2 = 0;
reg  [27:0]     sr = 0;             // output shift register
wire            parity1, parity2;   // calculated parity bits
reg             out_xz = 1'b0;      // 1 = X or Z preamble is being sent
reg             out_y = 1'b0;       // 1 = Y preamble is being sent
reg             out_ch1 = 1'b0;     // 1 = channel 1 data being sent
reg             out_ch2 = 1'b0;     // 1 = channel 2 data being sent
reg             set_out_xz = 1'b0;  // sets the out_xz signal
reg             set_out_y = 1'b0;   // sets the out_y signal
reg             set_out_ch1 = 1'b0; // sets the out_ch1 signal
reg             set_out_ch2 = 1'b0; // sets the out_ch2 signal
reg  [36:0]     seq = 0;            // master sequencer for transmitter
reg  [7:0]      pre_sr = 0;         // preamble shift register
reg             last_state = 1'b0;  // retains last state for bi-phase encoding
reg             dout = 1'b0;        // shift reg output to bi-phase encoder
wire            b0, b1;             // intermediate bi-phase encoded bits
wire            txd;                // bi-phase encoder output
reg             state = 1'b0;       // indicates which bit of bi-phase data to output

//
// This flip-flop indicates whether the first or second bit of the bi-phase
// encoded data is being generated by the encoder. This flip-flop is set to 1
// when ce_bit and ce_bp are both asserted, otherwise it clears to 0.
//
always @ (posedge clk or posedge rst)
    if (rst)
        state <= 1'b0;
    else if (ce_bp)
        state <= ce_bit;

//
// Input registers
//
// These registers hold the audio, channel status, user data, and valid bits
// for each channel. An input register is also provided for the frame0 input
// to keep it synchronized with the input data.
//
always @ (posedge clk)
    if (ce_word)
        inreg1 <= {cs1, user1, valid1, audio1};

always @ (posedge clk)
    if (ce_word)
        inreg2 <= {cs2, user2, valid2, audio2};

always @ (posedge clk)
    if (ce_word)
        frame0_reg <= frame0;

//
// Audio shift register
//
// This shift register is loaded with the audio data, channel status bit, user
// data bit, valid bit, and parity bit for the channel to be sent next when the
// preamble for the subframe is being generated. When the channel data is
// being output, this register shifts one bit MSB to LSB every time that ce_bit
// is asserted.
// 
always @ (posedge clk)
    if (ce_bit)
    begin
        if (seq[1])
            sr <= {parity1, inreg1};
        else if (seq[33])
            sr <= {parity2, inreg2};
        else if (out_ch1 | out_ch2)
            sr <= {1'b0, sr[27:1]};
    end

assign parity1 = ^inreg1;
assign parity2 = ^inreg2;

//
// Sequencer
//
// The sequencer controls the timing of the transmitter. It consists of a 37-bit
// shift register -- essentially a one-hot encoded state machine. The sequencer
// shifts a 1 into its LSB when ce_word is asserted. This 1 is shifted left in
// the shift register every time ce_bit is asserted, timing the transmission of
// all bits of the frame. Several outputs are generated from the sequencer.
// out_xz is asserted for four bit times while the X or Z preamble is being
// transmitted. Next, the out_ch1 signal is asserted for 28 bit times while the
// audio and other channel 1 data are being transmitted. Next, out_y is asserted
// for four bit times while the Y preamble is transmitted. Finally, the out_ch2
// signal is asserted for 28 bit times while the channel 2 data is sent.
//
always @ (posedge clk)
    if (ce_bit)
        seq <= {seq[35:0], ce_word};
        
always @ (posedge clk)
    if (ce_bit) begin
        set_out_xz  = 1'b0;
        set_out_y   = 1'b0;
        set_out_ch1 = 1'b0;
        set_out_ch2 = 1'b0;
            
        if (seq[ 0]) set_out_xz  = 1'b1;
        if (seq[ 4]) set_out_ch1 = 1'b1;
        if (seq[32]) set_out_y   = 1'b1;
        if (seq[36]) set_out_ch2 = 1'b1;
    end
    
always @ (posedge clk or posedge rst)
    if (rst)
        out_xz <= 1'b0;
    else if (ce_bit) begin
        if (set_out_xz)
            out_xz <= 1'b1;
        else if (set_out_ch1)
            out_xz <= 1'b0;
    end
    

always @ (posedge clk or posedge rst)
    if (rst)
        out_ch1 <= 1'b0;
    else if (ce_bit) begin
        if (set_out_ch1)
            out_ch1 <= 1'b1;
        else if (set_out_y)
            out_ch1 <= 1'b0;
    end

always @ (posedge clk or posedge rst)
    if (rst)
        out_y <= 1'b0;
    else if (ce_bit) begin
        if (set_out_y)
            out_y <= 1'b1;
        else if (set_out_ch2)
            out_y <= 1'b0;
    end
                        
always @ (posedge clk or posedge rst)
    if (rst)
        out_ch2 <= 1'b0;
    else if (ce_bit) begin
        if (set_out_ch2)
            out_ch2 <= 1'b1;
        else if (set_out_xz)
            out_ch2 <= 1'b0;
    end

//
// Preamble logic
//
// The preamble logic generates the correct preamble pattern based on which
// preamble (X, Y, or Z) is being generated and the value of the last state
// of the bi-phase of the encoder prior to the preamble.
//
localparam PRE_X = 8'h47;
localparam PRE_Y = 8'h27;
localparam PRE_Z = 8'h17;

always @ (posedge clk)
    if (ce_bp) begin
        if (seq[1] & ce_bit) begin
            if (frame0_reg)
                pre_sr <= b1 ? ~PRE_Z : PRE_Z;
            else
                pre_sr <= b1 ? ~PRE_X : PRE_X;
        end else if (seq[33] & ce_bit)
            pre_sr <= b1 ? ~PRE_Y : PRE_Y;
        else
            pre_sr <= {1'b0, pre_sr[7:1]};
    end

//
// Output mux
//
// This mux produces the dout signal which goes into the bi-phase encoder. The
// mux select either the preamble shift register's LSB output or the regular
// data shift register's LSB output depending on whether a preamble is be
// sent or regular data.
//
always @ *
    if (out_xz | out_y)
        dout <= pre_sr[0];
    else
        dout <= sr[0];

//
// Bi-phase encoding
//
// The bi-phase encoder produces two bits for each input bit. The bits of the
// preamble bypass the bi-phase encoder because the preambles are pre-encoded
// by the preamble generator and because the preambles actually contain
// illegal bi-phase encoded data so that they can be uniquely identified by
// the receiver. For non preamble data, the first bit produced by the encoder
// is the inverse of the second bit generated for the previously encoded bit.
// The second bit will be the same as the first bit if the bit being encoded is 
// 0 or it will be the inverse of the first bit if the bit being encoded is 1.
//
assign b0 = (out_xz | out_y) ? dout : ~last_state;
assign b1 = (out_xz | out_y) ? dout : b0 ^ dout;
assign txd = state ? b0 : b1;

always @ (posedge clk)
    if (ce_bit)
        last_state <= b1;

always @ (posedge clk)
    if (ce_bp)
        serout <= txd;

endmodule

