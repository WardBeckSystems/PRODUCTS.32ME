//------------------------------------------------------------------------------ 
// Copyright (c) 2005 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: timing_control.v,v $
//  /   /        Date Last Modified:  $Date: 2007-01-18 08:51:19-07 $
// /___/   /\    Date Created: June 13, 2005 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: timing_control.v,v $
// Revision 1.1  2007-01-18 08:51:19-07  reedt
// Initial release for Virtex-5.
//
// Revision 1.1  2007-01-05 11:12:44-07  reedt
// Initial release for Spartan-3E
//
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
`timescale 1ns / 10ps

module timing_control (
  input                 mclk,       // high frequency processing clock   
  input                 clkout,     // Ouput rate clock
  input                 reset,
  input     [25:0]      ratio,       // Fout/Fin ratio 4.22
  input                 ratio_valid, // flag: reg_ratio is valid
  input                 osamp_done,  // FIR has completed the output sample
  input     [69:0]      product,     // product from  external multiplier
  input     [34:0]      coef_accum,  // coefficient accumulator s3.31
  input     [34:0]      osamp_accum_a, // output sample accumulators s3.31
  input     [34:0]      osamp_accum_b, // 
  input     [34:0]      osamp_accum_c, // 
  input     [34:0]      osamp_accum_d, // 
  input     [24:0]      in_period_sync,  // in_period count synced w/out_period
  input     [24:0]      out_period_sync, // latest out_period
  input                 buffer_reset,   // buffer reset from ratio_calc
  
  output reg            go_fir,        // starts FIR sequence
  output reg            move_start_ptr,// update ring buffer start pointer
  output reg  [3:0]     start_ptr_step,// amount to add to start pointer 
  output reg  [29:0]    cf_if,         // conv. factor, 8.22
  output reg  [30:0]    first_isample_f,// start pos. in filter 9.22
  output reg  [22:0]    aux_a,         // a input to external multiplier 1.22
  output reg  [30:0]    aux_b,         // b input to external multiplier 9.22
  output reg            aux_mult_reset,// reset to external multiplier
  output reg            aux_sel,       // select external multiplier
  output reg  [25:0]    calc_ratio,      // output of divider, fout/fin  4.22
  output reg            take_calc_ratio, // calc_ratio is valid
  output reg  [23:0]    output_samp_a,   // completed output samples
  output reg  [23:0]    output_samp_b,   
  output reg  [23:0]    output_samp_c,   
  output reg  [23:0]    output_samp_d,    
  output wire [21:0]    delta_in_ctr_i // fractional portion of center position
  );
  parameter   RATIO       = 1;    // degenerate for now
  parameter   POSITIONS   = 2;
  parameter   INIT_FIR    = 3;    // degenerate for now
  parameter   FIR         = 6;
  parameter   SCALE       = 7;
  parameter   ATTENUATE   = 8;    // degenerate for now
  parameter   LOG_NUM_PHASES = 6;         // num_phases = 64 for Gold
  parameter   DIVIDER_LATENCY = 57;       // 27 + 25 + 5
  parameter   RIPPLE_BIAS    = 8;  // Shift value for scaling output 
    
  wire              module_reset = reset || buffer_reset;
  reg    [3:0]      state;      // state  machine state
  reg    [6:0]      state_count;  // counter for state machine
  reg    [6:0]      state_dly;  // counter that allows each state to complete 
  reg    [3:0]      next_state;  // next_state  combinatorial  variable
  reg               clkout_rising;  // one shot indicates rising edge of outclk
  reg    [6:0]      next_state_dly; //state length assoc. with next next_state
  reg    [34:0]    center_pos_i; // center position in isample space 13.22 
  wire    [12:0]    in_indexa_i;  // integer portion of center position
  reg     [12:0]    in_indexa_i_prev; // first isample from previous FIR
  reg     [13:0]    diff_in_index;   // raw differnece in isample
 
  reg     [25:0]    ratio_mod;     // modified ratio 4.22  
  reg               state_count_tc;  // Terminal count for state counter
  wire              change_state;   // State will change at next clock
  reg     [26:0]    dividend;      // dividend for divider  S26
  reg     [26:0]    divisor;       // divisor  for divider S26
  wire    [26:0]    quot;          // integer quotient from divider
  wire    [24:0]    remd;          // fractional remainder from divider s24
  wire              rfd;           // ready for data flag from divider
  reg     [7:0]     latency_cnt;   // divider latency counter from rfd
  reg     [25:0]    normalized_samp;// outpur of divider for normalization s1.24
  wire    [25:0]    norm_samp_wire; // formatted output of divider 
  wire    [34:0]    coef_accum_scaled; // scaled to avoid output saturation
  reg     [25:0]    rounded_samp;  // rounded  samp s1.24 
  reg     [23:0]    clamped_samp;    // clamping samp to: |samp| < 1, s0.24
  reg               clkout_1;        // sync and delay registers for clkout
  reg               clkout_2;
  reg               clkout_3;
  reg               clkout_4;
  reg               clkout_5;
  reg               clkout_6;
  reg				get_new_sample;	// 1 = request to calculate new output sample
  reg				wait_for_rfd;    // 1 = wait to sync with rfd from divider
  reg				osamp_done_reg;  // osamp_done registered tor state machine use
  reg				state_machine_reset; //reset SR for state machine 
  reg    [25:0]     inv_ratio;          //   1 / ratio

shared_divider_v1_0 shared_divider(       // latency = approx 63 clocks 
	.dividend   (dividend),    //27 bits signed                     
   .divisor     (divisor),     //27 bits 
   .quotient    (quot),        // 27                                
   .remainder   (remd),        //25 bits  (includes sign)                
	.clk        (mclk),                                             
	.rfd        (rfd)
    ); 
    
assign  change_state = state_count_tc && (next_state != state);     
assign  in_indexa_i    = center_pos_i[34:22];
assign  delta_in_ctr_i = center_pos_i[21:0];
assign  norm_samp_wire = {remd[24], (remd[24]^quot[0]), remd[23:0]};
assign  coef_accum_scaled = coef_accum + (coef_accum >> RIPPLE_BIAS); 
  
 // ***************************** Next State Logic  **************************  
 
always @ (posedge mclk)  begin
  state_count_tc <= (state_count == state_dly); 
  if (state_machine_reset )  begin    // start  no_reset on clkout_rising
    next_state <= RATIO;
    next_state_dly <= 15;
  end 
  else begin   // regular operation                      
    case (state)
      RATIO:  begin
        if   (ratio_valid  && get_new_sample)  begin
          next_state <= POSITIONS;
          next_state_dly <= 14;
        end
        else       begin
          next_state <= RATIO;
          next_state_dly <= 3;
        end
      end  // RATIO
      POSITIONS:   begin
        next_state <= FIR;
        next_state_dly <= 3;
      end
      FIR:      begin
         if (osamp_done_reg)  begin
          next_state <= SCALE;
          next_state_dly <= 94;    // delay for divider latency + wait for rfd
        end
        else begin
       next_state <= FIR;
        next_state_dly <= 3;
        end
      end     // FIR:
      SCALE:      begin
        next_state <= ATTENUATE;
        next_state_dly <= 3;
      end
      ATTENUATE:   begin  
        next_state <= RATIO;
        next_state_dly <= 3;
      end
      default:     begin
        next_state <= RATIO;
        next_state_dly <= 3;
      end
    endcase
  end          // regular operation
end    // always
// ******************************** state change logic ************************
always @ (posedge mclk or posedge module_reset) begin
  if (module_reset) begin  // reset
    state <= 0;
    state_dly <= 0;
    state_count <= 0;
  end               // reset
  else   begin  // not reset
    if (state_count_tc)  begin
      state <= next_state ;
      state_dly <= next_state_dly;
      state_count <= 0;
    end
    else
      state_count <= state_count +1;
  end   // not reset
     
end  // always

// ***************************** state variable Logic **********************
always @ (posedge mclk or posedge module_reset)  begin
  if (module_reset) begin
    aux_sel <= 0;
    aux_mult_reset <= 0;
    calc_ratio <= 26'h0400000;
  end   // reset
  else begin // not reset
    if (change_state) begin
      case (next_state)
  // *************************** calculate new ratio  ***********************
        RATIO:  begin
          aux_sel <= 0;
          take_calc_ratio <= 1;
        end

  //*********************** calculate new positions *************************
        POSITIONS: begin
          aux_sel <= 1;
          move_start_ptr <= 1;
        end
  //*********************** FIR filter  *************************************
        INIT_FIR: begin
          aux_sel <=0;
        end
   
    // *********** (FIR loop) Multiply and accum. coef. * input value *******
        FIR:  begin
          if (state != FIR) 
            go_fir  <= 1;
            
          aux_sel <=0;
        end

  // ************** Divide result of FIR by Sum of Coefficients *************
        SCALE:     begin
        end
  // ************** Multiply  result by scale factor ************************
        ATTENUATE:  begin
        end
        default:;
      endcase
    end  // if (state_count_tc )
    else  begin   // if (! state_count_tc)
    
    go_fir <= 0 ;   // fir_go pulses at the start of the FIR state only
    take_calc_ratio <= 0; //  take pulses at the start of the SCALE state only
    move_start_ptr <= 0;  // putlses at start of POSITIONS state
    
    // ******************* perform function of each state 
      case (state)
  // *************************** calculate new ratio  
        RATIO:  begin 
        // calculate inverse ratio
           dividend <= 27'h0400000 ; // 1
           divisor  <= {1'b0,ratio}; 
           inv_ratio <= {quot [3:0], remd[23:2]};
        end  // Ratio

  //*********************** calculate new positions 
        POSITIONS: begin
          case (state_count) 
            0:  begin
                aux_a <=   {1'b0, delta_in_ctr_i} ;
                aux_b <=   {1'b0, cf_if} ;
                aux_mult_reset <= 0;
              end
            1: 
              aux_mult_reset <= 1;
            2: 
              aux_mult_reset <= 0;
            12:                   // allow 9 states -resets to output + 1 extra
              first_isample_f <=  product [68:38];
            default:
              ;
            
          endcase
        end    // Positions
  //*********************** FIR filter  
        INIT_FIR: begin
        end
   
    // *********** (FIR loop) Multiply and accum. coef. * input value 
        FIR:  begin
          if (state_count == 0) begin   // hold divider inputs through the state
            dividend <= in_period_sync;//in period count s 
            divisor  <= out_period_sync;// latest out period  count
          end 
          calc_ratio <=  {quot [3:0], remd[23:2]};  // output  new calc_ratio
        end

  // ************** Divide result of FIR by Sum of Coefficients 
        SCALE:     begin
          divisor <= coef_accum_scaled[34: 8];
          if (state_count == 0)  begin
            dividend <= osamp_accum_a[34:8];
            latency_cnt <= 0;
            wait_for_rfd <= 1;
          end
          else begin
            if (wait_for_rfd & rfd)   // reset wait_for_rfd 
              wait_for_rfd <= 0;
              
            if (!wait_for_rfd)     // latency cnt is sychronized to rfd
              latency_cnt <= latency_cnt + 1;
              
            case (latency_cnt)
              6:  dividend <= osamp_accum_b[34:8];
              14: dividend <= osamp_accum_c[34:8];
              22: dividend <= osamp_accum_d[34:8];  
              DIVIDER_LATENCY + 2:    
                normalized_samp <= norm_samp_wire;        
              DIVIDER_LATENCY + 5 :
                output_samp_a <= clamped_samp;
              DIVIDER_LATENCY + 10:
                normalized_samp <= norm_samp_wire; 
              DIVIDER_LATENCY + 13:
                output_samp_b <= clamped_samp;
              DIVIDER_LATENCY + 18:
                normalized_samp <= norm_samp_wire; 
              DIVIDER_LATENCY + 21:
                output_samp_c <= clamped_samp;
              DIVIDER_LATENCY + 26:
                normalized_samp  <= norm_samp_wire; 
              DIVIDER_LATENCY + 29:
                output_samp_d <= clamped_samp;
            default: ;
				endcase
          end
        end
  // ************** Multiply  result by scale factor 
        ATTENUATE:  begin
        end
        default:;
      endcase
    end           // if ( ! state_count_tc)
  end // not reset
end // always
//  other calculations
always @(posedge mclk or posedge module_reset) begin
  if (module_reset) begin
    center_pos_i  <= 0;
    get_new_sample <= 0;
    clkout_rising <= 0;
    clkout_1 <= 0;
    clkout_2 <= 0;
    clkout_3 <= 0;
	osamp_done_reg <= 0;
    start_ptr_step <= 0;
    in_indexa_i_prev <= 0;
  end  // if reset
  else  begin // not reset
    // detect rising edge of output clock and assert get_new_sample
    clkout_1 <= clkout;
    clkout_2 <= clkout_1;     // sample output clock in mclk domain
    clkout_3 <= clkout_2;
    clkout_4 <= clkout_3;
    clkout_5 <= clkout_4;
    clkout_6 <= clkout_5;
    clkout_rising <= clkout_1 && clkout_2 && !clkout_5 & !clkout_6
                     && (clkout_3 ^ clkout_4); // rising edge detect
//    clkout_rising <= (clkout_2 && !clkout_3);
    
    if (clkout_rising) 
      get_new_sample <= 1;
    else if (state == POSITIONS)
      get_new_sample <= 0;

	 // hold osamp_done until state change
	if (osamp_done)
	   osamp_done_reg <= 1;
    else if (state != FIR)
	   osamp_done_reg <= 0;
    // hold state_machine reset until state machine goes to Ratio state
    if (module_reset || clkout_rising)
	   state_machine_reset <= 1;
    else if (state == RATIO)
	   state_machine_reset <= 0;
    
    // modify ratio if necessary
    if (ratio <  26'h400000)   // ratio  < 1   (4.22)
        ratio_mod <= ratio;
    else
        ratio_mod <= 26'h400000;
    // Conversion factors
    cf_if <= ratio_mod << LOG_NUM_PHASES;
    // Center position relative to input samples
    if (go_fir)  begin
      center_pos_i <= center_pos_i + inv_ratio;
      in_indexa_i_prev <= in_indexa_i;
    end
    diff_in_index[12:0] <= in_indexa_i - in_indexa_i_prev ;
    start_ptr_step <= diff_in_index[3:0];
    // round    
    rounded_samp <= normalized_samp +( normalized_samp[25]? 
                                     26'hf_ffffff    // -1
                                    :26'h0_000001 );  // +1 
   // clamp 
   if (rounded_samp[25:24] == 2'b10)
      clamped_samp <=  24'h800000;            //clamp to large neg
    else if (rounded_samp[25:24] == 2'b01)
      clamped_samp <=  24'h7fffff;            //clamp to large pos
   else 
      clamped_samp <=   { rounded_samp[25],rounded_samp[23:1] };
      
  end         // not reset
end  // always
  endmodule	

module shared_divider_v1_0 (
    input   		clk,
	input  [26:0]	dividend,
	input	 [26:0]	divisor,
	output [26:0]	quotient,
	output [24:0]  	remainder,
	output 		    rfd
);
 endmodule

