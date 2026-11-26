//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_demo_top.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-08-31 14:58:01-06 $
// /___/   /\    Date Created: May 2, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_demo_top.v,rcs $
// Revision 1.1  2006-08-31 14:58:01-06  jsnow
// Modified AES Rx inputs to singled-ended LVCMOS due to changes
// on the Spartan 3E board.
//
// Revision 1.0  2006-05-22 15:34:56-06  jsnow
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
Description of module:

This module demonstrates the AES3 audio receivers and transmitters on the Cook
Technologies CTXIL206 Spartan-3E Serial Digital Video demo board.

Two receivers and two transmitters are instantiated in this design. The 
recovered audio from either receiver can be examined with ChipScope. The audio
from AES Rx1 can be retransmitted by both transmitters. AES Tx1 can only 
retransmit the audio from AES Rx1. AES Tx2 can also retransmit the audio from
AES Rx1 or it can transmit audio tones generated internally in the FPGA. Since 
there is a single audio clock source, both transmitters are locked to the bit 
stream frequency of AES Rx1.

Note this version of the demo is for rev 1 of the CTXIL206 board with 
differential AES audio inputs.

--------------------------------------------------------------------------------
*/

module aes_demo_top (
// Clock sources
    input  wire         PAD_clk_135M_p,         // 135 MHz XO
    input  wire         PAD_clk_135M_n,
    output wire         PAD_xo_135M_fsel,       // 1 = 135 MHz
    input  wire         PAD_clk_audio_vcxo,     // 24.576 MHz audio VCXO

// AES Rx and Tx pins
    input  wire         PAD_aes1_rx,
    input  wire         PAD_aes2_rx,
    output wire         PAD_aes1_tx_p,
    output wire         PAD_aes1_tx_n,
    output wire         PAD_aes2_tx_p,
    output wire         PAD_aes2_tx_n,

// Audio VCXO signals
    output wire         PAD_audio_vcxo_syncb,   // audio VCXO DAC SYNC
    output wire         PAD_audio_vcxo_sclk,    // audio VCXO DAC SCLK
    output wire         PAD_audio_vcxo_dat,     // audio VCXO DAC SDAT

// User IO Signals
    input  wire         PAD_grst,               // GRST pushbutton
    input  wire [11:0]  PAD_sw,                 // switches
    output wire [18:1]  PAD_led_red,            // red LEDs
    output wire [18:1]  PAD_led_green,          // green LEDs
    input  wire [3:0]   PAD_brev                // board revision
);

//-----------------------------------------------------------------------------
// Signal definitions
//
// Clock signals
wire            clk_135M;
wire            gclk_135M;                  // global 135 MHz clock
wire            clk_audio_vcxo;
wire            gclk_audio_vcxo;            // global audio vcxo clock
 
// User IO signals
wire [18:1]     led_rg_g;                   // green LEDs
wire [18:1]     led_rg_r;                   // red LEDs
wire [11:0]     sw;                         // switches
wire [3:0]      pushsw;                     // general purpose pushbuttons
wire [8:1]      dipsw;                      // general purpose DIP switch inputs
wire [3:0]      brev;                       // board revision code
wire            grst;

// Audio signals for all channels
wire            audio_rst;                  // resets the audio modules
wire            ce_audio_tx_bp;             // bi-phase clock clock enable
wire            ce_audio_tx_bit;            // bit rate clock enable
wire            ce_audio_tx_word;           // sample rate clock enable
wire            audio_pll_locked;           // 1 when audio PLL is locked
wire            audio_dac_sclk;             // control signals for audio VCXO
wire            audio_dac_sdo;
wire            audio_dac_sync;

// AES Rx #1 signals
wire            aes1_rx;                    // input bit stream
wire            parity_err1;                // parity error signal
reg             err_capture1;               // parity error capture FF
wire            aes1_locked;                // Rx locked
wire            channel1;                   // channel 1 enable
wire            channel2;                   // channel 2 enable
wire [23:0]     audio1_out;                 // channel 1 audio data
wire [23:0]     audio2_out;                 // channel 2 audio data
wire            valid1_out;                 // channel 1 valid bit
wire            valid2_out;                 // channel 2 valid bit
wire            user1_out;                  // channel 1 user data bit
wire            user2_out;                  // channel 2 user data bit
wire            cs1_out;                    // channel 1 channel status bit
wire            cs2_out;                    // channel 2 channel status bit
wire [7:0]      aes_frame_count1;           // frame counter
wire            aes_frame0;                 // first frame indicator
wire            cs1_crc_out;                // channel 1 channel status CRC bit
wire            cs1_crc_out_en;             // channel 1 channel status out enable
reg             cs1_crc_err;                // channel 1 channel status CRC error capture
wire            cs1_crc_err_det;            // channel 1 channel status CRC error detect
wire            cs2_crc_out;                // channel 2 channel status CRC bit
wire            cs2_crc_out_en;             // channel 2 channel status out enable
reg             cs2_crc_err;                // channel 2 channel status CRC error capture
wire            cs2_crc_err_det;            // channel 2 channel status CRC error detect
wire            rate_detect;                // 1 if valid AES rate detected
wire [3:0]      rate;                       // indicates detected rate

// AES Rx #2 signals
wire            aes2_rx;                    // input bit stream
wire            parity_err2;                // parity error signal
reg             err_capture2;               // parity error capture FF
wire            aes2_locked;                // Rx locked
wire            channel3;                   // channel 3 enable
wire            channel4;                   // channel 4 enable
reg  [23:0]     audio3_out;                 // channel 3 audio data
wire [23:0]     audio4_out;                 // channel 4 audio data
reg             valid3_out;                 // channel 3 valid bit
wire            valid4_out;                 // channel 4 valid bit
reg             user3_out;                  // channel 3 user data bit
wire            user4_out;                  // channel 4 user data bit
reg             cs3_out;                    // channel 3 channel status bit
wire            cs4_out;                    // channel 4 channel status bit
wire [7:0]      aes_frame_count2;           // frame counter
wire            cs3_crc_out;                // channel 3 channel status CRC bit
wire            cs3_crc_out_en;             // channel 3 channel status out enable
reg             cs3_crc_err;                // channel 3 channel status CRC error capture
wire            cs3_crc_err_det;            // channel 3 channel status CRC error detect
wire            cs4_crc_out;                // channel 4 channel status CRC bit
wire            cs4_crc_out_en;             // channel 4 channel status out enable
reg             cs4_crc_err;                // channel 4 channel status CRC error capture
wire            cs4_crc_err_det;            // channel 4 channel status CRC error detect

// AES Tx signals
wire [23:0]     tone100;                    // 100 Hz tone generator output
wire [23:0]     tone500;                    // 500 Hz tone generator output
wire            aes1_txd;                   // AES Tx1 output bitstream
wire            aes2_txd;                   // AES Tx2 output bitstream
wire            aes2_outsel;                // AES Tx2 source select
wire            fifo_rd_en;                 // audio FIFO read enable
reg             fifo_rd_en_ff;              // used to generate fifo_rd_en
wire [63:0]     fifo_dout;                  // audio FIFO output
wire            fifo_empty;                 // audio FIFO empty
wire            fifo_full;                  // audio FIFO full
wire            fifo_half_full;             // audio FIFO half full
wire            tx_valid1;                  // chan 1 valid bit from FIFO
wire            tx_valid2;                  // chan 2 valid bit from FIFO
wire [23:0]     tx_audio1;                  // chan 1 audio data from FIFO
wire [23:0]     tx_audio2;                  // chan 2 audio data from FIFO
wire            tx_user1;                   // chan 1 user data from FIFO
wire            tx_user2;                   // chan 2 user data from FIFO
wire            tx_cs1;                     // chan 1 channel status from FIFO
wire            tx_cs2;                     // chan 2 channel status from FIFO
wire            tx_frame0;                  // frame0 signal from FIFO
wire            tx2_frame0;                 // Tx2 frame counter equals zero
wire            tx2_cs_bit;                 // Tx2 channel status bit w/CRC
wire            force_aes_crc_err;          // forces a channel status CRC error on Tx2
reg  [3:0]      aes_tx_clk_divisor;         // Tx clock enable generator divisor

// LED signals
wire            aes1_rx_led_g, aes1_rx_led_r;
wire            aes2_rx_led_g, aes2_rx_led_r;
wire            aes1_tx_led_g, aes1_tx_led_r;
wire            aes2_tx_led_g, aes2_tx_led_r;
wire            gp_led_a_g, gp_led_a_r;
wire            gp_led_b_g, gp_led_b_r;
wire            gp_led_c_g, gp_led_c_r;
wire            gp_led_d_g, gp_led_d_r;
wire            gp_led_e_g, gp_led_e_r;
wire            gp_led_f_g, gp_led_f_r;
wire            gp_led_g_g, gp_led_g_r;
wire            gp_led_h_g, gp_led_h_r;
wire            comp_led_r, comp_led_g;
wire            sdi1_tx_led_g, sdi1_tx_led_r;
wire            sdi2_tx_led_g, sdi2_tx_led_r;
wire            sdi1_rx_led_g, sdi1_rx_led_r;
wire            sdi2_rx_led_g, sdi2_rx_led_r;
wire            sync_led_g, sync_led_r;


//
// Clock related IOBs
//

// 135 MHz XO

IBUFGDS # (
    .IOSTANDARD ("LVDS_25"),
    .DIFF_TERM  ("TRUE"))
IBUF135M (
    .I          (PAD_clk_135M_p),
    .IB         (PAD_clk_135M_n),
    .O          (clk_135M));

reg clk_dv2;
always @ (posedge clk_135M)
    clk_dv2 <= ~clk_dv2;

BUFG BUFG135 (.I(clk_135M), .O(gclk_audio_rx));

OBUF # (
    .IOSTANDARD ("LVCMOS25"))
OBUF135MFSEL (
    .I(1'b1), 
    .O(PAD_xo_135M_fsel));      // select 135 MHz

// 24.576 MHz Audio VCXO

IBUFG # (
    .IOSTANDARD ("LVCMOS33"))
IBUFAUDCLK (
    .I          (PAD_clk_audio_vcxo),
    .O          (clk_audio_vcxo));

BUFG BUFGAVCXO (.I(clk_audio_vcxo), .O(gclk_audio_vcxo));

//
// General purpose IOBs
//
genvar i;

generate
    for (i=1; i<=18; i=i+1)
    begin:LEDS
        OBUF OBUFLEDG (.I(~led_rg_g[i]), .O(PAD_led_green[i]));
        OBUF OBUFLEDR (.I(~led_rg_r[i]), .O(PAD_led_red[i]));
    end
endgenerate

assign aes1_rx_led_g = aes1_locked;
assign aes1_rx_led_r = ~aes1_locked;
assign aes2_rx_led_g = aes2_locked;
assign aes2_rx_led_r = ~aes2_locked;
assign aes1_tx_led_g = 1'b1;
assign aes1_tx_led_r = 1'b0;
assign aes2_tx_led_g = 1'b1;
assign aes2_tx_led_r = 1'b0;
assign gp_led_a_g = ~err_capture1;
assign gp_led_a_r = err_capture1;
assign gp_led_b_g = ~err_capture2;
assign gp_led_b_r = err_capture2;
assign gp_led_c_g = rate[3] & rate_detect;
assign gp_led_c_r = 1'b0;
assign gp_led_d_g = rate[2] & rate_detect;
assign gp_led_d_r = 1'b0;
assign gp_led_e_g = rate[1] & rate_detect;
assign gp_led_e_r = 1'b0;
assign gp_led_f_g = rate[0] & rate_detect;
assign gp_led_f_r = 1'b0;
assign gp_led_g_g = rate_detect;
assign gp_led_g_r = ~rate_detect;
assign gp_led_h_g = audio_pll_locked;
assign gp_led_h_r = (fifo_full | fifo_empty) & ~rate_detect & ~rate[3];
assign comp_led_r = 1'b0;
assign comp_led_g = 1'b1;
assign sdi1_tx_led_g = 1'b0;
assign sdi1_tx_led_r = 1'b0;
assign sdi2_tx_led_g = 1'b0;
assign sdi2_tx_led_r = 1'b0;
assign sdi1_rx_led_g = 1'b0;
assign sdi1_rx_led_r = 1'b0;
assign sdi2_rx_led_g = 1'b0;
assign sdi2_rx_led_r = 1'b0;
assign sync_led_g = 1'b0;
assign sync_led_r = 1'b0;

assign led_rg_g = {gp_led_h_g, gp_led_g_g, gp_led_f_g, gp_led_e_g, gp_led_d_g,
                   gp_led_c_g, gp_led_b_g, gp_led_a_g, aes2_rx_led_g, sdi1_tx_led_g,
                   sync_led_g, aes1_rx_led_g, aes2_tx_led_g, aes1_tx_led_g,
                   sdi1_rx_led_g, sdi2_rx_led_g, sdi2_tx_led_g, comp_led_g};

assign led_rg_r = {gp_led_h_r, gp_led_g_r, gp_led_f_r, gp_led_e_r, gp_led_d_r,
                   gp_led_c_r, gp_led_b_r, gp_led_a_r, aes2_rx_led_r, sdi1_tx_led_r,
                   sync_led_r, aes1_rx_led_r, aes2_tx_led_r, aes1_tx_led_r,
                   sdi1_rx_led_r, sdi2_rx_led_r, sdi2_tx_led_r, comp_led_r};

generate
    for (i=0; i<=11; i=i+1)
    begin:SWS
        IBUF # (
            .IOSTANDARD ("LVCMOS25"))
        IBUFSW (
            .I(PAD_sw[i]), 
            .O(sw[i]));
    end
endgenerate

assign dipsw = sw[7:0];
assign pushsw = sw[11:8];
assign aes2_outsel = ~dipsw[8];
assign audio_reset = ~pushsw[3];
assign clr_errs = ~pushsw[0];
assign force_aes_crc_err = ~pushsw[1];

generate
    for (i=0; i<=3; i=i+1)
    begin:REV
        IBUF # (
            .IOSTANDARD ("LVCMOS25"))
        IBUFREV (
            .I(PAD_brev[i]), 
            .O(brev[i]));
    end
endgenerate

IBUF # (
    .IOSTANDARD ("LVCMOS25"))
IBUFGRST (
    .I          (PAD_grst),
    .O          (grst));


//
// IO Buffers for AES Rx and Tx signals
//

IBUF # (
    .IOSTANDARD ("LVCMOS25"))
IBUFAESRX1 (
    .I          (PAD_aes1_rx),
    .O          (aes1_rx));

IBUF # (
    .IOSTANDARD ("LVCMOS25"))
IBUFAESRX2 (
    .I          (PAD_aes2_rx),
    .O          (aes2_rx));

OBUF # (
    .IOSTANDARD ("LVCMOS25"),
    .DRIVE      (8))
OBUFAESTX1P (
    .I          (aes1_txd),
    .O          (PAD_aes1_tx_p));

OBUF # (
    .IOSTANDARD ("LVCMOS25"),
    .DRIVE      (8))
OBUFAESTX1N (
    .I          (~aes1_txd),
    .O          (PAD_aes1_tx_n));

OBUF # (
    .IOSTANDARD ("LVCMOS25"),
    .DRIVE      (8))
OBUFAESTX2P (
    .I          (aes2_txd),
    .O          (PAD_aes2_tx_p));

OBUF # (
    .IOSTANDARD ("LVCMOS25"),
    .DRIVE      (8))
OBUFAESTX2N (
    .I          (~aes2_txd),
    .O          (PAD_aes2_tx_n));

//
// Audio VCXO Clock
//
// The external 24.576 MHz audio source is a VCXO. A PLL block in the FPGA
// controls a DAC to lock the VCXO to the incoming AES audio bit stream. The
// VCXO is then used as the AES audio transmitter reference clock. 
//
audio_pll PLL (
    .refsig     (aes1_rx),
    .vcxo_clk   (gclk_audio_vcxo),
    .rst        (~rate_detect | rate[3]),
    .ALPHA      (4'b0011),
    .BETA       (4'b0000),
    .locked     (audio_pll_locked),
    .dac_sclk   (audio_dac_sclk),
    .dac_sdo    (audio_dac_sdo),
    .dac_sync   (audio_dac_sync));

OBUF # (
    .IOSTANDARD ("LVCMOS33"))
OBUFAVCXOSYNC (
    .I          (audio_dac_sync),
    .O          (PAD_audio_vcxo_syncb));

OBUF # (
    .IOSTANDARD ("LVCMOS33"))
OBUFAVCXOSCLK (
    .I          (audio_dac_sclk),
    .O          (PAD_audio_vcxo_sclk));

OBUF # (
    .IOSTANDARD ("LVCMOS33"))
OBUFAVCXOSDAT (
    .I          (audio_dac_sdo),
    .O          (PAD_audio_vcxo_dat));


//
// This clock divider is used to create three clock enable signals for use with
// the 24.576 MHz clock from the audio VCXO. The transmitter requires a
// bi-phase clock enable (2X the bit rate), a bit rate clock, and a word 
// (sample) rate clock. Since the only clock source is 24.576 MHz, only the
// 48 kHz sample rate family is supported. The 44.1 kHz sample rate family is
// not supported for Tx.
//
always @ *
    if (rate_detect)
        case(rate)
            4'b0000: aes_tx_clk_divisor = 4'd11;    // 16 kHz
            4'b0001: aes_tx_clk_divisor = 4'd5;     // 32 kHz
            4'b0010: aes_tx_clk_divisor = 4'd3;     // 48 kHz
            4'b0011: aes_tx_clk_divisor = 4'b1;     // 96 kHz
            4'b0100: aes_tx_clk_divisor = 4'b0;     // 192 kHz
            default: aes_tx_clk_divisor = 4'd3;     // default to 48 kHz
        endcase
    else
        aes_tx_clk_divisor = 4'd3;

aes_tx_clkdiv CLKDIV (
    .clk        (gclk_audio_vcxo),
    .divisor    (aes_tx_clk_divisor),
    .ce_bp      (ce_audio_tx_bp),
    .ce_bit     (ce_audio_tx_bit),
    .ce_word    (ce_audio_tx_word));

//------------------------------------------------------------------------------
// AES audio receivers
//
aes_rx AESRX1 (
    .clk                (gclk_audio_rx),
    .rst                (audio_rst),
    .din                (aes1_rx),
    .mux_mode           (1'b0),
    .locked             (aes1_locked),
    .chan1_en           (channel1),
    .audio1             (audio1_out),
    .valid1             (valid1_out),
    .user1              (user1_out),
    .cs1                (cs1_out),
    .chan2_en           (channel2),
    .audio2             (audio2_out),
    .valid2             (valid2_out),
    .user2              (user2_out),
    .cs2                (cs2_out),
    .parity_err         (parity_err1),
    .frames             (aes_frame_count1),
    .frame0             (aes_frame0));

wire err_cap_rst = clr_errs | audio_rst;

always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        err_capture1 <= 1'b0;
    else if (channel2 & parity_err1)
        err_capture1 <= 1'b1;

aes_rx_rate_detect # (
    .CLOCK_FREQUENCY    (135000000),
    .CMP_VAL_LSB        (4),
    .JITTER_ALLOWANCE   (2))
RDET (
    .clk        (gclk_audio_rx),
    .rst        (audio_rst),
    .strobe     (channel2),
    .detect     (rate_detect),
    .rate       (rate));

//
// For demo purposes, this receiver is in multiplexed mode with external
// demux registers.
//
aes_rx AESRX2 (
    .clk                (gclk_audio_rx),
    .rst                (audio_rst),
    .din                (aes2_rx),
    .mux_mode           (1'b1),
    .locked             (aes2_locked),
    .chan1_en           (channel3),
    .audio1             (),
    .valid1             (),
    .user1              (),
    .cs1                (),
    .chan2_en           (channel4),
    .audio2             (audio4_out),
    .valid2             (valid4_out),
    .user2              (),
    .cs2                (cs4_out),
    .parity_err         (parity_err2),
    .frames             (aes_frame_count2),
    .frame0             ());

//
// Demux registers
//
always @ (posedge gclk_audio_rx)
    if (channel3) begin
        audio3_out <= audio4_out;
        valid3_out <= valid4_out;
        user3_out  <= user4_out;
        cs3_out    <= cs4_out;
    end
        
        
always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        err_capture2 <= 1'b0;
    else if ((channel4 | channel3) & parity_err2)
        err_capture2 <= 1'b1;

//
// For demonstration purposes, the channel status bits from the first channel 
// of Rx1 are written into dual port distributed memory. The read only port of 
// the memory is connected to a ChipScope VIO module so that the channel status 
// bits can be read a byte at a time.
//
wire [4:0] csram_rdadr;
wire [7:0] csram_bnk0_out, csram_bnk1_out, csram_mux_out;

generate
    for (i=0; i<8; i=i+1)
    begin: cs_ram
        RAM16X1D CSRAMBNK0 (
            .D      (cs1_out),
            .WE     (~aes_frame_count1[7] & (aes_frame_count1[2:0] == i)),
            .WCLK   (gclk_audio_rx),
            .A0     (aes_frame_count1[3]),
            .A1     (aes_frame_count1[4]),
            .A2     (aes_frame_count1[5]),
            .A3     (aes_frame_count1[6]),
            .DPRA0  (csram_rdadr[0]),
            .DPRA1  (csram_rdadr[1]),
            .DPRA2  (csram_rdadr[2]),
            .DPRA3  (csram_rdadr[3]),
            .SPO    (),
            .DPO    (csram_bnk0_out[i]));

        RAM16X1D CSRAMBNK1 (
            .D      (cs1_out),
            .WE     (aes_frame_count1[7] & (aes_frame_count1[2:0] == i)),
            .WCLK   (gclk_audio_rx),
            .A0     (aes_frame_count1[3]),
            .A1     (aes_frame_count1[4]),
            .A2     (aes_frame_count1[5]),
            .A3     (aes_frame_count1[6]),
            .DPRA0  (csram_rdadr[0]),
            .DPRA1  (csram_rdadr[1]),
            .DPRA2  (csram_rdadr[2]),
            .DPRA3  (csram_rdadr[3]),
            .SPO    (),
            .DPO    (csram_bnk1_out[i]));
    end
endgenerate

assign csram_mux_out = csram_rdadr[4] ? csram_bnk1_out : csram_bnk0_out;

//
// Channel status CRC checkers
//
// The channel status CRC values are computed and checked for each of the four
// received audio channels. Each CRC checker drives a different LED on the
// demo board.
//
aes_crc AESCRCRX1 (
    .clk        (gclk_audio_rx),
    .ce         (channel2),
    .frames     (aes_frame_count1),
    .din        (cs1_out),
    .dout       (cs1_crc_out),
    .crc_out_en (cs1_crc_out_en),
    .frame191   (),
    .crc_err    (cs1_crc_err_det));

always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        cs1_crc_err <= 1'b0;
    else if (channel2 & cs1_crc_out_en & cs1_crc_err_det)
        cs1_crc_err <= 1'b1;

aes_crc AESCRCRX2 (
    .clk        (gclk_audio_rx),
    .ce         (channel2),
    .frames     (aes_frame_count1),
    .din        (cs2_out),
    .dout       (cs2_crc_out),
    .crc_out_en (cs2_crc_out_en),
    .frame191   (),
    .crc_err    (cs2_crc_err_det));

always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        cs2_crc_err <= 1'b0;
    else if (channel2 & cs2_crc_out_en & cs2_crc_err_det)
        cs2_crc_err <= 1'b1;

aes_crc AESCRCRX3 (
    .clk        (gclk_audio_rx),
    .ce         (channel4),
    .frames     (aes_frame_count2),
    .din        (cs3_out),
    .dout       (cs3_crc_out),
    .crc_out_en (cs3_crc_out_en),
    .frame191   (),
    .crc_err    (cs3_crc_err_det));

always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        cs3_crc_err <= 1'b0;
    else if (channel4 & cs3_crc_out_en & cs3_crc_err_det)
        cs3_crc_err <= 1'b1;

aes_crc AESCRCRX4 (
    .clk        (gclk_audio_rx),
    .ce         (channel4),
    .frames     (aes_frame_count2),
    .din        (cs4_out),
    .dout       (cs4_crc_out),
    .crc_out_en (cs4_crc_out_en),
    .frame191   (),
    .crc_err    (cs4_crc_err_det));

always @ (posedge gclk_audio_rx or posedge err_cap_rst)
    if (err_cap_rst)
        cs4_crc_err <= 1'b0;
    else if (channel4 & cs4_crc_out_en & cs4_crc_err_det)
        cs4_crc_err <= 1'b1;


//-----------------------------------------------------------------------------
// Async FIFO between RX and TX sections
//
// The FIFO is used to move the received data from the receive clock domain to
// the transmit clock domain. The AES data recovery unit doesn't produce a
// recovered clock, so the receive data is in a local clock domain, using a
// clock enable to match the actual received data rate. The audio PLL is 
// producing a recovered clock which is used as the transmitter clock. The
// FIFO hides any short term frequency and phase differences between the
// incoming data rate and the transmitter clock from the PLL.
//
// The FIFO is allowed to fill to the half full level before reads from the
// output side are enabled.
//

wire reset_fifo;
assign reset_fifo = audio_rst | ~rate_detect | rate[3];

audio_fifo AFIFO (
    .wr_clk     (gclk_audio_rx),
    .wr_en      (channel2 & rate_detect & ~rate[3]),
    .rst        (reset_fifo),
    .din        ({9'd0, aes_frame0, cs2_out, user2_out, valid2_out, audio2_out, cs1_out, user1_out, valid1_out, audio1_out}),
    .rd_clk     (gclk_audio_vcxo),
    .rd_en      (fifo_rd_en),
    .dout       (fifo_dout),
    .empty      (fifo_empty),
    .full       (fifo_full),
    .prog_full  (fifo_half_full));

assign tx_audio1 = fifo_dout[23:0];
assign tx_valid1 = fifo_dout[24];
assign tx_user1  = fifo_dout[25];
assign tx_cs1    = fifo_dout[26];
assign tx_audio2 = fifo_dout[50:27];
assign tx_valid2 = fifo_dout[51];
assign tx_user2  = fifo_dout[52];
assign tx_cs2    = fifo_dout[53];
assign tx_frame0 = fifo_dout[54];

always @ (posedge gclk_audio_rx or posedge reset_fifo)
    if (reset_fifo)
        fifo_rd_en_ff <= 1'b0;
    else if (fifo_empty)
        fifo_rd_en_ff <= 1'b0;
    else if (channel2 & fifo_half_full)
        fifo_rd_en_ff <= 1'b1;

assign fifo_rd_en = fifo_rd_en_ff & ce_audio_tx_word;

//------------------------------------------------------------------------------
// AES audio transmitters
//

//
// 100Hz & 500 Hz tone generators with channel status generator
//
aes_100_500_tonegen TG (
    .clk            (gclk_audio_vcxo),
    .ce_word        (ce_audio_tx_word),
    .force_crc_err  (force_aes_crc_err),
    .audio_100      (tone100),
    .audio_500      (tone500),
    .cs             (tx2_cs_bit),
    .frame0         (tx2_frame0));
                                                
//
// AES audio transmitter #1
//
// This transmitter always retransmits the audio received by AES Rx1.
//
aes_tx AESTX1 (
    .clk            (gclk_audio_vcxo),
    .rst            (audio_rst),
    .ce_word        (ce_audio_tx_word),
    .ce_bit         (ce_audio_tx_bit),
    .ce_bp          (ce_audio_tx_bp),
    .audio1         (tx_audio1),
    .audio2         (tx_audio2),
    .cs1            (tx_cs1),
    .cs2            (tx_cs2),
    .valid1         (rate[3] | tx_valid1),
    .valid2         (rate[3] | tx_valid2),
    .user1          (tx_user1),
    .user2          (tx_user2),
    .frame0         (tx_frame0),
    .serout         (aes1_txd));

//
// AES audio transmitter #2
//
// This transmitter will transmit either the audio from AES Rx1 or from the
// internal tone generation ROMs.
//
aes_tx AESTX2 (
    .clk            (gclk_audio_vcxo),
    .rst            (audio_rst),
    .ce_word        (ce_audio_tx_word),
    .ce_bit         (ce_audio_tx_bit),
    .ce_bp          (ce_audio_tx_bp),
    .audio1         (aes2_outsel ? tone100 : tx_audio1),
    .audio2         (aes2_outsel ? tone500 : tx_audio2),
    .cs1            (aes2_outsel ? tx2_cs_bit : tx_cs1),
    .cs2            (aes2_outsel ? tx2_cs_bit : tx_cs2),
    .valid1         (aes2_outsel ? 1'b0 : rate[3] | tx_valid1),
    .valid2         (aes2_outsel ? 1'b0 : rate[3] | tx_valid2),
    .user1          (aes2_outsel ? 1'b0 : tx_user1),
    .user2          (aes2_outsel ? 1'b0 : tx_user2),
    .frame0         (aes2_outsel ? tx2_frame0 : tx_frame0),
    .serout         (aes2_txd));


//
// ChipScope
//
wire [35:0] control0;
wire [35:0] control1;
wire [49:0] trig0;
wire [4:0]  async_out;
wire [7:0]  async_in;

icon i_icon
(
    .control0(control0),
    .control1(control1)
);


ila i_ila
(
    .control(control0),
    .clk(gclk_audio_rx),
    .trig0(trig0)
);

wire aes_select = dipsw[1];

assign trig0 = aes_select ? {parity_err1, channel2, audio2_out, audio1_out} : 
                            {parity_err2, channel4, audio4_out, audio3_out};

vio i_vio
(
  .control(control1),
  .async_in(async_in),
  .async_out(async_out)
);

assign csram_rdadr = async_out;
assign async_in = csram_mux_out;

endmodule

//
// Black box module definitions
//
module icon 
  (
      control0,
      control1
  );
  output [35:0] control0;
  output [35:0] control1;
endmodule

module ila
  (
    control,
    clk,
    trig0
  );
  input [35:0] control;
  input clk;
  input [49:0] trig0;
endmodule

module vio
  (
    control,
    async_in,
    async_out
  );
  input  [35:0] control;
  input  [7:0] async_in;
  output [4:0] async_out;
endmodule

