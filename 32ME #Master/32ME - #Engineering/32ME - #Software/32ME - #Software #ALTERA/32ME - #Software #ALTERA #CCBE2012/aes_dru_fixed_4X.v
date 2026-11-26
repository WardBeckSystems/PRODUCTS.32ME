//------------------------------------------------------------------------------ 
// Copyright (c) 2005 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_dru_fixed_4X.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:28:57-06 $
// /___/   /\    Date Created: Sept 19, 2005 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_dru_fixed_4X.v,rcs $
// Revision 1.0  2006-05-22 15:28:57-06  jsnow
// Renamed file.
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
This is the fixed sample rate data recovery unit for the AES3 receiver. This 
data recovery scheme is based on XAPP224. It uses a  sampling clock that is 4X 
the signal rate on the AES line. The signal rate is dependent upon the audio 
sample rate. When the sampling rate is 48 kHz, the signal rate of the AES3 
bitstream is 6.144 MHz and a clock of about 24.576 MHz is required.

The DRU produces a single recovered bit out whenever data_valid is asserted. On
average it will produce one bit every four clock cycles, but it can produce
bits on consecutive clock cycles.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module aes_dru_fixed_4X (
    input  wire             clk,            // 4X oversampling clock
    input  wire             rst,            // async reset
    input  wire             serin,          // serial bitstream input
    output wire             data_out,       // recovered data serial out
    output wire             data_valid);    // asserted when data_out is valid
    
//
// Internal signal definitions
//
reg     [15:0]  sr = 0;         // input shift register for oversampled data
wire    [3:1]   az;             // az, bz, cz, & dz are the sr bits separated
wire    [3:1]   bz;             // .. into phases
wire    [3:1]   cz;
wire    [3:1]   dz ;
reg             aap = 1'b0; 
reg             aan = 1'b0;     // edge detection signals
reg             bbp = 1'b0;
reg             bbn = 1'b0;
reg             ccp = 1'b0; 
reg             ccn = 1'b0;
reg             ddp = 1'b0; 
reg             ddn = 1'b0;
reg             usea = 1'b0;    // results of edge detection logic which indicates
reg             useb = 1'b0;    // which phase of the bitstream to sample the
reg             usec = 1'b0;    // bitstream 
reg             used = 1'b0;
reg             useaaa = 1'b0;
reg             usebbb = 1'b0;
reg             useccc = 1'b0;
reg             useddd = 1'b0;
reg     [1:0]   sdata = 0;      // recovered data
wire    [1:0]   sdataa;
wire    [1:0]   sdatab;
wire    [1:0]   sdatac;
wire    [1:0]   sdatad;
reg     [1:0]   dvalid = 0;
reg             pipe_ce0 = 1'b0;// pipeline registers for ce
reg     [1:0]   ce_gen = 0;     // clock enable generator
wire            ce;             // clock enable asserted once every four clk cycles
reg     [1:0]   out_sr = 0;     // output data shift register
reg     [1:0]   out_dv = 0;     // output data valid shift register

//
// Clock enable generator
//
// Assert the clock enable once every 4 cycles of the input clock
//
always @ (posedge clk or posedge rst)
    if (rst)
        ce_gen <= 2'b00;
    else
        ce_gen <= {ce_gen[0], ~ce_gen[1]};

assign ce = ce_gen[1] & ~ce_gen[0];

//
// Input shift register
//
// This shift register captures the 4X oversampled bit stream. The data is
// then divided into four phases: a, b, c, and d.
//
always @ (posedge clk or posedge rst)
    if (rst)
        sr <= 16'hf000;
    else
        sr <= {sr[14:0], serin};

assign az[1] = sr[7];
assign az[2] = sr[11];
assign az[3] = sr[15];

assign bz[1] = sr[6];
assign bz[2] = sr[10];
assign bz[3] = sr[14];

assign cz[1] = sr[5];
assign cz[2] = sr[9];
assign cz[3] = sr[13];

assign dz[1] = sr[4];
assign dz[2] = sr[8];
assign dz[3] = sr[12];

//
// Candidate bit logic
//
// This logic generates candidate bits for the four different sample periods
//
assign sdataa[0] = az[3] & useaaa; assign sdataa[1] = az[3] & useddd;
assign sdatab[0] = bz[3] & usebbb; assign sdatab[1] = 1'b0;
assign sdatac[0] = cz[3] & useccc; assign sdatac[1] = 1'b0;
assign sdatad[0] = dz[3] & useddd; assign sdatad[1] = dz[3] & useaaa;

//
// Intermediate data valid generator
//
// This logic generates the dvalid vector. dvalid will be 00 if no data bits
// are ready, 01 if a single data bit is ready, and 11 if two data bits are
// ready.
//
always @ (posedge clk or posedge rst)
    if (rst)
        dvalid <= 2'b00;
    else if (ce) begin
        if (useddd & usea)
            dvalid <= 2'b00;
        else if (useaaa & used)
            dvalid <= 2'b11;
        else
            dvalid <= 2'b01;
    end


//
// Edge detection logic
//
// This logic determines where the bit transitions occur
//
always @ (posedge clk or posedge rst)
    if (rst) begin
        aan <= 1'b0;
        bbn <= 1'b0;
        ccn <= 1'b0;
        ddn <= 1'b0;
        aap <= 1'b0;
        bbp <= 1'b0;
        ccp <= 1'b0;
        ddp <= 1'b0;
    end
    else if (ce) begin
        aap <= (az[1] ^ az[2]) & ~az[1] ;   // find positive edges
        bbp <= (bz[1] ^ bz[2]) & ~bz[1] ;
        ccp <= (cz[1] ^ cz[2]) & ~cz[1] ;
        ddp <= (dz[1] ^ dz[2]) & ~dz[1] ;
        aan <= (az[1] ^ az[2]) & az[1] ;    // find negative edges
        bbn <= (bz[1] ^ bz[2]) & bz[1] ;
        ccn <= (cz[1] ^ cz[2]) & cz[1] ;
        ddn <= (dz[1] ^ dz[2]) & dz[1] ;
    end

//
// Sample selection logic
//
// This logic determines which samples to use for a bit. The use[d:a] outputs
// are used to determine which sample position, a through d, to take the bit
// from. After determining a bit position to use, the use bits are registered
// before being output.
//
always @ (posedge clk or posedge rst)
    if (rst) begin
        usea <= 1'b0;
        useb <= 1'b0;
        usec <= 1'b0;
        used <= 1'b0;
    end
    else if (ce) begin
        usea <= (bbp & ~ccp & ~ddp & aap) | (bbn & ~ccn & ~ddn & aan);
        useb <= (ccp & ~ddp & aap & bbp) | (ccn & ~ddn & aan & bbn);
        usec <= (ddp & aap & bbp & ccp) | (ddn & aan & bbn & ccn);
        used <= (aap & ~bbp & ~ccp & ~ddp) | (aan & ~bbn & ~ccn & ~ddn);
    end

always @ (posedge clk or posedge rst)
    if (rst) begin
        pipe_ce0 <= 1'b0;
        useaaa <= 1'b0;
        usebbb <= 1'b0;
        useccc <= 1'b0;
        useddd <= 1'b0;
    end 
    else if (ce) begin
        if (usea | useb | usec | used) begin
            pipe_ce0 <= 1'b1;
            useaaa <= usea;
            usebbb <= useb;
            useccc <= usec;
            useddd <= used;
        end
    end

//
// Captured bit register
//
// This register holds the one or two captured bits.
//
always @ (posedge clk or posedge rst)
    if (rst)
        sdata <= 2'b11;
    else if (ce & pipe_ce0)
        sdata <= sdataa | sdatab | sdatac | sdatad;


//
// Output register
//
// This is actually two 2-bit shift registers: out_sr loads the sdata bits and
// out_dv loads the dvalid bits whenever ce is asserted. Otherwise, both 
// registers shift one bit per clock cycle. This results in a serial stream of 
// recovered data bits with accompanying valid bits. The shift registers can 
// only load once every four clock cycles when ce is asserted, so there is no 
// possibility that the data in the registers will be overwritten because it 
// only takes two clock cycles to empty the shift registers.
//
always @ (posedge clk or posedge rst)
    if (rst) begin
        out_sr <= 2'b00;
        out_dv <= 2'b00;
    end else begin
        if (ce) begin
            out_sr <= sdata;
            out_dv <= dvalid;
        end else begin
            out_sr <= {1'b0, out_sr[1]};
            out_dv <= {1'b0, out_dv[1]};
        end
    end
            
assign data_out = out_sr[0];
assign data_valid = out_dv[0];
        
endmodule
