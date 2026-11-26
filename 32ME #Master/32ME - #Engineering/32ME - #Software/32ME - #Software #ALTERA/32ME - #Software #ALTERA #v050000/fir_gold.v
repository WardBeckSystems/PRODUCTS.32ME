//------------------------------------------------------------------------------ 
// Copyright (c) 2005 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: fir_gold.v,v $
//  /   /        Date Last Modified:  $Date: 2006-06-06 08:24:31-06 $
// /___/   /\    Date Created: Sept 19, 2005 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: fir_gold.v,v $
// Revision 1.6  2006-06-06 08:24:31-06  reedt
// Improved THD + N performance.
//
// Revision 1.5  2006-05-22 15:26:54-06  reedt
// Initial Release
//
//
//----------------------------------------------------------------------------- 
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
module fir_gold (
  input                 mclk,       // high frequency processing clock   
  input                 reset,
  input                 go_fir,     //start the fir sequence
  input     [2:0]       cycle,      // multiplier cycle
  input     [1:0]       sub_cycle,  // multiplier sub-cycle (4 clks/35x35 mult)
  input                 wait_3,     // indicates that
  input     [34:0]      coef_fir,   //filter coefficient S1.33
  input     [23:0]      isample_a,    //input samples
  input     [23:0]      isample_b,    
  input     [23:0]      isample_c,   
  input     [23:0]      isample_d, 
  input     [22:0]      aux_a,       // auxiliary inputs to multiplier 1.22
  input     [30:0]      aux_b,       //    9.22
  input                 aux_mult_reset, 
  input                 aux_sel,
  input                 interp_done, // interpolations done for an output sample
  
 
  output reg            fetch_sample,   // request for new input samples
  output reg   [34:0]   osamp_accum_a,  // output sample accumulators s3.31
  output reg   [34:0]   osamp_accum_b,
  output reg   [34:0]   osamp_accum_c,
  output reg   [34:0]   osamp_accum_d,
  output reg            osamp_done,     // pulses when osample regs are loaded
  output       [69:0]   prod_out        // product out

 );
  reg   [34:0]      m_a;           // external reg for multiplier A input
  reg   [34:0]      m_b;           // external reg for multiplier B input
  reg               inputs_valid;  // input coeficient and samples are valid
  reg               accums_valid;  // output sample accumulator data is valid
  reg               reset_mult_1;  // reset multiplier state machine
  reg	  [11:0]		  state_bits;	  // state machine do-it bits
  wire  [34:0]      prod_out_for_accum; // prod_out formatted for  accumulators
  
  
  // stete machine bits            
  wire   [1:0]      mult_input_sel   = state_bits[11:10];
  wire              reset_mult       = state_bits[9];
  wire              take_accum_a     = state_bits[8];
  wire              take_accum_b     = state_bits[7];
  wire              take_accum_c     = state_bits[6];
  wire              take_accum_d     = state_bits[5];
  wire              get_isample      = state_bits[4];
  
  assign prod_out_for_accum =  {{3{prod_out[68]}}, prod_out[67:36]};
  
// ********************* instance multipliers ******************************
   MULT35X35_SEQUENTIAL_PIPE  multiplier(
     .CLK       (mclk),
     .RST       (reset),
     .RST_STATE (reset_mult_1),
     .A_IN      (m_a),
     .B_IN      (m_b),
     .PROD_OUT  (prod_out)
   );
   
  always @ (posedge mclk or posedge reset)  begin
    if (reset) begin
    end  // reset
    else begin   // not reset
      // Mux reset_mult bits.  Don't reset during active convolution
      reset_mult_1 <= aux_sel? aux_mult_reset: (reset_mult && !inputs_valid);
      
      //  Begin and End sequence bits
      if (go_fir) begin
        inputs_valid <= 0;
        accums_valid <= 0;
        osamp_done <= 0;
      end
      else begin
        osamp_done <= !inputs_valid && accums_valid && take_accum_a;
        if (cycle == 3 && sub_cycle == 3) begin // last state of cycle
          if (wait_3 && !interp_done)
            inputs_valid <= 1;
          else 
            inputs_valid <= 0;
            
          accums_valid <= inputs_valid;
        end  
      end 
      //  assign state bits 
      case  ({cycle, sub_cycle})
        // ms to ls
       //  take_accum_b
        5'h0f: state_bits <= 23'b 00_00_0100_0000; //0 0
        5'h00: state_bits <= 23'b 00_00_0000_0000; //0 1 
        5'h01: state_bits <= 23'b 00_00_0000_0000; //0 2 
        5'h02: state_bits <= 23'b 01_00_0000_0000; //0 3 
        
        5'h03: state_bits <= 23'b 01_00_0010_0000; //1 0 
        5'h04: state_bits <= 23'b 01_00_0000_0000; //1 1 
        5'h05: state_bits <= 23'b 01_00_0000_0000; //1 2 
        5'h06: state_bits <= 23'b 10_00_0000_0000; //1 3 
        
        5'h07: state_bits <= 23'b 10_01_0000_0000; //2 0 
        5'h08: state_bits <= 23'b 10_00_0000_0000; //2 1 
        5'h09: state_bits <= 23'b 10_00_0000_0000; //2 2 
        5'h0a: state_bits <= 23'b 11_00_0000_0000; //2 3 
        
        5'h0b: state_bits <= 23'b 11_00_1001_0000; //3 0 
        5'h0c: state_bits <= 23'b 11_00_0000_0000; //3 1 
        5'h0d: state_bits <= 23'b 11_10_0000_0000; //3 2 
        5'h0e: state_bits <= 23'b 00_00_0000_0000; //3 3 
        default:
               state_bits <= 23'b 11_11_1111_1111;     
      endcase
         
        // fetch input sample logic
        fetch_sample <= get_isample && inputs_valid;

         // Multiplier input registers
         m_a <= aux_sel? {aux_a, 12'h000} : coef_fir;
         if (aux_sel)
           m_b <= {aux_b, 4'h0};
         else begin
           case (mult_input_sel)
             0: begin
               m_b <= {isample_a, 11'h000};
             end
             1: begin
               m_b <= {isample_b, 11'h000};
             end
             2: begin
               m_b <= {isample_c, 11'h000};
             end
             default : begin
               m_b <= {isample_d, 11'h000};
             end           
           endcase
         end // else
         
         // Multiplier output registers 
         if (take_accum_a) begin
           if (!wait_3) begin
             osamp_accum_a <= 0;
             osamp_accum_b <= 0;
             osamp_accum_c <= 0;
             osamp_accum_d <= 0;
           end
           else if (inputs_valid)    
               osamp_accum_a <= osamp_accum_a + prod_out_for_accum;
         end
			else begin
			  if (take_accum_b && inputs_valid)
               osamp_accum_b <= osamp_accum_b + prod_out_for_accum;
			  if (take_accum_c && accums_valid)
               osamp_accum_c <= osamp_accum_c + prod_out_for_accum;
			  if (take_accum_d && accums_valid)
               osamp_accum_d <= osamp_accum_d + prod_out_for_accum;
			end          
    end          // not reset
  end  //always
   
endmodule	
