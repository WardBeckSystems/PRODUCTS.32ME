//------------------------------------------------------------------------------ 
// Copyright (c) 2005 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow based on code from Justin Gaither
//  \   \        Filename: $RCSfile: audio_pll.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-08-31 15:00:46-06 $
// /___/   /\    Date Created: July 26, 2005
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: audio_pll.v,rcs $
// Revision 1.0  2006-08-31 15:00:46-06  jsnow
// Initial release.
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

`timescale 1ns/100ps

module audio_pll (
    input    wire           refsig,             // Reference clock
    input    wire           vcxo_clk,           // VCXO
    input    wire           rst,                // async reset
    input    wire [3:0]     ALPHA,
    input    wire [3:0]     BETA,
    output   wire           locked,             // 1 = PLL locked 
    output   wire           dac_sclk,           // DAC SCLK signal           
    output   wire           dac_sdo,            // DAC SDO signal
    output   wire           dac_sync            // DAC SYNC signal
); 
   
parameter MAX_SMALL_PH_ERR  = 20;    // 32
parameter MIN_LARGE_PH_ERR  = 128;
parameter LOCK_CNTR_WIDTH   = 10;
parameter UNLOCK_CNTR_WIDTH = 8;
parameter LOCK_VALUE        = 255;   // 255
parameter UNLOCK_VALUE      = 255;

wire [3:0]      bitsel;
wire            clkendac;
wire            isync;
wire            sclk;
wire            rstcnt;
wire [8:0]      phase_error;
wire [15:0]     vc;
reg             pll_locked;
   

// PLL divider circuit controls DAC and LP clocking
vcodiv VCODIV (
    .clkendac       (clkendac),         // clock enable
    .rstcnt         (rstcnt),           // counter reset
    .bitsel         (bitsel[3:0]),      // serial data out bit select
    .sync           (isync),            // sync
    .sclk           (sclk),             // serial clock
    .pdclk          (),
    .clk            (vcxo_clk),
    .divcnt         (8'h04),             // clock divider      was h0a
    .vcodiv         (4'h0)
);

// Accumulating Bang-Bang phase detector
pd PD (
    .data           (),
    .phase_error    (phase_error),
    .refsig         (refsig),
    .rstcnt         (rstcnt),
    .vcoclk         (vcxo_clk),
    .reset          (rst)
);

wire [31:0] integrator;

// digital dual path loop filter
lp LP (
    .vc             (vc),
    .integrator     (integrator),
    .clk            (vcxo_clk),
    .clken          (clkendac),
    .phase_error    (phase_error),
    .beta           (BETA),
    .alpha          (ALPHA),
    .rstcnt         (rstcnt),
    .rstint         (rst)
);

// Serial Peripheral Interface to DAC
spi SPI (
    .SYNC           (dac_sync),
    .SDO            (dac_sdo),
    .SCLK           (dac_sclk),
    .dout           (),
    .syn            (),
    .clk            (vcxo_clk),
    .sclki          (sclk),
    .data           ({4'h0, vc[11:0]}),
    .isync          (isync),
    .clkendac       (clkendac),
    .bitsel         (bitsel[3:0])
);

//
// PLL lock detect
//
localparam LC_MSB = LOCK_CNTR_WIDTH - 1;
localparam UC_MSB = UNLOCK_CNTR_WIDTH - 1;

wire    [8:0]       abs_phase_err;
reg     [LC_MSB:0]  lock_cntr;
wire                lock_cntr_tc;
reg     [UC_MSB:0]  unlock_cntr;
wire                unlock_cntr_tc;
wire                large_phase_err;
wire                small_phase_err;


assign abs_phase_err = phase_error[8] ? ~phase_error + 9'h001 : phase_error;
assign small_phase_err = abs_phase_err <= MAX_SMALL_PH_ERR;
assign large_phase_err = abs_phase_err >= MIN_LARGE_PH_ERR;

always @ (posedge vcxo_clk or posedge rst)
    if (rst)
        lock_cntr <= 0;
    else if (clkendac)
    begin
        if (pll_locked)
            lock_cntr <= 0;
        else if (large_phase_err)
            lock_cntr <= 0;
        else if (small_phase_err)
            lock_cntr <= lock_cntr + 1;
    end

assign lock_cntr_tc = lock_cntr == LOCK_VALUE;

always @ (posedge vcxo_clk or posedge rst)
    if (rst)
        unlock_cntr <= 0;
    else if (clkendac)
    begin
        if (~pll_locked)
            unlock_cntr <= 0;
        else if (small_phase_err)
            unlock_cntr <= 0;
        else if (large_phase_err)
            unlock_cntr <= unlock_cntr + 1;
    end

assign unlock_cntr_tc = unlock_cntr == UNLOCK_VALUE;

always @ (posedge vcxo_clk or posedge rst)
    if (rst)
        pll_locked <= 1'b0;
    else if (clkendac)
    begin
        if (~pll_locked)
            pll_locked <= lock_cntr_tc;
    end

assign locked = pll_locked;

endmodule

