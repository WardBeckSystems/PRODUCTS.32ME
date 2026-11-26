//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aes_rx_rate_detect.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:32:45-06 $
// /___/   /\    Date Created: Apr 10, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aes_rx_rate_detect.v,rcs $
// Revision 1.0  2006-05-22 15:32:45-06  jsnow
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
Example AES3 Rx sample rate detection for the multi-rate DRU.

The parameter CLOCK_FREQUENCY must be correctly set to the frequency of the clk
input in Hz. In addition, depending on the clock frequency, the parameters 
CNTR_WIDTH, CMP_VAL_LSB, and JITTER_ALLOWANCE may need to be adjusted to make
the rate detector work correctly in your application.

*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module aes_rx_rate_detect (
    input  wire             clk,            // known fixed frequency clock
    input  wire             rst,            // async reset
    input  wire             strobe,         // sample rate strobe signal
    output reg              detect,         // 1 when valid rate is detected
    output reg [3:0]        rate);          // decoded rate output

parameter CNTR_WIDTH = 14;              // specifies the width of the main counter
parameter CMP_VAL_LSB = 6;              // comparison value is [CNTR_MSB:CMP_VAL_LSB]
parameter CLOCK_FREQUENCY = 133333333;  // specifies the frequency of clk
parameter JITTER_ALLOWANCE = 1;         // specifies allowable deviation from
                                        // expected values (after width of
                                        // vector reduced to [CNTR_MSB:CMP_VAL_LSB]

localparam CNTR_MSB = CNTR_WIDTH-1;     // specifies the MSB of the main counter
localparam NUM_SAMPLE_RATES = 8;        // specifies the number of detectable rates
localparam RATES_MSB = 2;               // specifies MSB of rate search counter
localparam MSB_STATE = 1;               // MSB of state number

//
// These parameters define the expected rate counts and are dependent upon the
// CLOCK_FREQUENCY parameter.
//
localparam [CNTR_MSB:0] RATE_192K_COUNT = CLOCK_FREQUENCY / 192000;
localparam [CNTR_MSB:0] RATE_96K_COUNT  = CLOCK_FREQUENCY / 96000;
localparam [CNTR_MSB:0] RATE_48K_COUNT  = CLOCK_FREQUENCY / 48000;
localparam [CNTR_MSB:0] RATE_32K_COUNT  = CLOCK_FREQUENCY / 32000;
localparam [CNTR_MSB:0] RATE_16K_COUNT  = CLOCK_FREQUENCY / 16000;
localparam [CNTR_MSB:0] RATE_176K_COUNT = CLOCK_FREQUENCY / 176400;
localparam [CNTR_MSB:0] RATE_88K_COUNT  = CLOCK_FREQUENCY / 88200;
localparam [CNTR_MSB:0] RATE_44K_COUNT  = CLOCK_FREQUENCY / 44100;

//
// These are the output codes for rate port.
//
localparam RATE_192K_CODE = 4'b0100;
localparam RATE_96K_CODE  = 4'b0011;
localparam RATE_48K_CODE  = 4'b0010;
localparam RATE_32K_CODE  = 4'b0001;
localparam RATE_16K_CODE  = 4'b0000;
localparam RATE_176K_CODE = 4'b1100;
localparam RATE_88K_CODE  = 4'b1011;
localparam RATE_44K_CODE  = 4'b1010;


//
// State machine state assignments
//
localparam [MSB_STATE:0]
    STATE_WAIT      = 2'd0,
    STATE_FIND      = 2'd1,
    STATE_MATCH     = 2'd2,
    STATE_NOMATCH   = 2'd3;


//------------------------------------------------------------------------------
// Internal signal definitions
//

// FSM state registers
reg  [MSB_STATE:0]          current_state = STATE_WAIT;
reg  [MSB_STATE:0]          next_state;             

reg  [CNTR_MSB:0]           cntr = 0;           // counts clock cycles between strobes
reg  [CNTR_MSB:0]           last_cnt = 0;       // holds last counter value
wire [CNTR_MSB:0]           low_value;          // lowest acceptable count for rate
wire [CNTR_MSB:0]           high_value;         // highest acceptable count for rate
reg  [RATES_MSB:0]          find_rate = 0;      // sequences through known rates, looking for match
wire                        find_rate_tc;       // indicates end of search
wire                        match_low;          // last_cnt >= low_value
wire                        match_high;         // last_cnt <= high_value
wire                        match;              // indicates successful rate match
reg                         inc_find_rate;      // increments find_rate
reg                         set_detect;         // sets the detect output
reg                         clr_detect;         // clears the detect output
reg                         ld_rate;            // loads the rate output register
reg  [CNTR_MSB:0]           cmp_value;          // compared to cntr in rate search


//
// Main sample rate counter
//
// Clears to zero when strobe is asserted and increments by one on all other
// clock cycles.
//
always @ (posedge clk)
    if (strobe)
        cntr <= 0;
    else
        cntr <= cntr + 1;

//
// Last count register
//
// Loads from cntr when strobe is asserted.
//
always @ (posedge clk)
    if (strobe)
        last_cnt <= cntr;

//
// Find rate counter
//
// The state machine increments this counter as it searches for a matching rate.
//
always @ (posedge clk)
    if (strobe)
        find_rate <= 0;
    else if (inc_find_rate)
        find_rate <= find_rate + 1;

assign find_rate_tc = find_rate == (NUM_SAMPLE_RATES - 1);

//
// This ROM gives us the typical count values for each detectable rate.
//
always @ *
    case(find_rate)
        3'b000: cmp_value <= RATE_16K_COUNT;
        3'b001: cmp_value <= RATE_32K_COUNT;
        3'b010: cmp_value <= RATE_48K_COUNT;
        3'b011: cmp_value <= RATE_96K_COUNT;
        3'b100: cmp_value <= RATE_192K_COUNT;
        3'b101: cmp_value <= RATE_44K_COUNT;
        3'b110: cmp_value <= RATE_88K_COUNT;
        3'b111: cmp_value <= RATE_176K_COUNT;
    endcase

//
// This signal is asserted when the cmp_value matches the last_cnt value.
// Only the bits in the range [CNTR_MSB:CMP_VAL_LSB] are actually compared.
//
assign match_low  = last_cnt[CNTR_MSB:CMP_VAL_LSB] >= (cmp_value[CNTR_MSB:CMP_VAL_LSB] - JITTER_ALLOWANCE);
assign match_high = last_cnt[CNTR_MSB:CMP_VAL_LSB] <= (cmp_value[CNTR_MSB:CMP_VAL_LSB] + JITTER_ALLOWANCE);
assign match = match_low & match_high;

//------------------------------------------------------------------------------
// Finite state machine
//

//
// Current state register: The current state register normally loads with
// the next_state value every clock cycle (when ce is asserted). On reset, the
// register loads with STATE_WAIT.
//
always @ (posedge clk or posedge rst)
    if (rst)
        current_state <=  STATE_WAIT;
    else
        current_state <= next_state;

//
// Next state logic: For each possible state, determine what the next state. 
//
always @ *
    case (current_state)

        STATE_WAIT:      
            if (strobe)
                next_state <= STATE_FIND;
            else
                next_state <= STATE_WAIT;

        STATE_FIND:
            if (match)
                next_state <= STATE_MATCH;
            else if (find_rate_tc)
                next_state <= STATE_NOMATCH;
            else
                next_state <= STATE_FIND;

        STATE_MATCH:
            next_state <= STATE_WAIT;

        STATE_NOMATCH:
            next_state <= STATE_WAIT;

        default:    
            next_state <= STATE_WAIT;
    endcase

//
// Output signal decoder: All outputs are given a default value which can
// overridden in any state.
//
always @ *
begin
    inc_find_rate   <= 1'b0;
    set_detect      <= 1'b0;
    clr_detect      <= 1'b0;
    ld_rate         <= 1'b0;

    case (current_state)
        
        STATE_FIND:        
            if (~match)
                inc_find_rate   <= 1'b1;

        STATE_MATCH:
            begin
                set_detect      <= 1'b1;
                ld_rate         <= 1'b1;
            end

        STATE_NOMATCH:
            clr_detect          <= 1'b1;

    endcase
end

//
// Output register for the detect signal
//
always @ (posedge clk)
    if (rst)
        detect <= 1'b0;
    else if (set_detect)
        detect <= 1'b1;
    else if (clr_detect)
        detect <= 1'b0;

//
// Encoder and output register for the rate port.
//
always @ (posedge clk)
    if (ld_rate)
        case(find_rate)
            3'b000: rate <= RATE_16K_CODE;
            3'b001: rate <= RATE_32K_CODE;
            3'b010: rate <= RATE_48K_CODE;
            3'b011: rate <= RATE_96K_CODE;
            3'b100: rate <= RATE_192K_CODE;
            3'b101: rate <= RATE_44K_CODE;
            3'b110: rate <= RATE_88K_CODE;
            3'b111: rate <= RATE_176K_CODE;
        endcase

endmodule
