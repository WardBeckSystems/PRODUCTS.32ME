//------------------------------------------------------------------------------ 
// Copyright (c) 2005 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: asrc_gold.v,v $
//  /   /        Date Last Modified:  $Date: 2006-05-22 15:36:45-06 $
// /___/   /\    Date Created: June 13, 2005 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: asrc_gold.v,v $
// Revision 1.7  2006-05-22 15:36:45-06  reedt
// Initial Release
//
//
// This is the top level module for the asyncronous sample rate converter 
// reference design.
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

module asrc_gold (
  input                mclk,       // high frequency processing clock   
  input                clkin,     // Input and  rate clock
  input                clkout,    // Ouput rate clock
  input                reset,
  input     [23:0]     input_sample_a,      // input audio stream
  input     [23:0]     input_sample_b,      // input audio stream
  
  output    [23:0]     output_sample_a,   // calculated output sample
  output    [23:0]     output_sample_b,   // calculated output sample
  output               locked,         // ratio is locked
  output               fifo_overflow   // input fifo has overflowed
);

parameter  FIFO_SET_POINT = 9'h010;        // optimal fifo level
parameter  MAX_COUNT      = 14'h03ff;      // number of clock cycles to average

  wire      [25:0]     reg_ratio;   // regulated output/input clk freq. ratio
  wire                 reg_ratio_valid; // flag: reg_ratio is valid
  wire                 go_fir;        // starts FIR sequence
  wire                 move_start_ptr;// update ring buffer start pointer
  wire       [3:0]     start_ptr_step;// amount to add to start pointer 
  wire       [29:0]    cf_if;         // conv. factor, 8.22
  wire       [30:0]    first_isample_f;// start pos. in filter 9.22
  wire       [22:0]    aux_a;         // auxiliary inputs to multiplier 1.22
  wire       [30:0]    aux_b;         //    9.22
  wire                 aux_mult_reset;// reset to multiplier in fir_gold
  wire                 aux_sel;       // selec aux inputs to multiplier 
  wire       [25:0]    calc_ratio;      // raw ratio divide, fout/fin  4.22
  wire       [25:0]    calc_ratio_filt; // calculated ratio after filtering
  wire                 take_calc_ratio;// calc_ratio is valid
  wire                 take_c_ratio_filt; // take  filtered calc ratio
  wire                 data_valid;      // handshaking: data has been fetched
  wire       [23:0]    isample_a;       // input sample data  from buffer
  wire       [23:0]    isample_b;       
  wire       [12:0]    fifo_level;      // fifo level  9.4
  wire       [24:0]    in_period_sync;  // in_period count synced w/out_period
  wire       [24:0]    out_period_sync; // latest out_period
  wire       [34:0]    coef_fir;        // Interpolated coefficient 
  wire       [2:0]     cycle;           // multiplier cycle
  wire       [1:0]     sub_cycle;       // multiplier sub-cycle 
  wire                 wait_3;          // third pass is complete
  wire       [34:0]    coef_accum;      // coefficient accumulator s3.31
  wire                 interp_done;      // all coef's have been interpolated
  wire                 fetch_sample;   // request for new input samples
  wire        [34:0]   osamp_accum_a;  // output sample accumulators s3.31
  wire        [34:0]   osamp_accum_b;
  wire                 osamp_done;     // pulses when osample regs are loaded  
  wire        [69:0]   prod_out;        // multiplier product 
  wire        [8:0]    fifo_set_point = FIFO_SET_POINT;
  wire        [13:0]   max_count = MAX_COUNT;
  wire        [9:0]    in_period_div16; // number of mclks in 1/16 input period
  wire        [21:0]   delta_in_ctr_i;// fractional ouput pos. in units of isamp
  wire                 buffer_reset;  // reset ring buffer
  wire                 term_cnt_in;// input clock terminal count; new ratio
    
  
  timing_control timing_control(                          
    .mclk                (mclk),                          
    .clkout              (clkout),                        
    .reset               (reset),                         
    .ratio               (reg_ratio),                     
    .ratio_valid         (reg_ratio_valid ),              
    .osamp_done          (osamp_done),                    
    .product             (prod_out),                      
    .coef_accum          (coef_accum),                    
    .osamp_accum_a       (osamp_accum_a),                 
    .osamp_accum_b       (osamp_accum_b),                 
    .osamp_accum_c       (35'h0),                         
    .osamp_accum_d       (35'h0),                         
    .in_period_sync      (in_period_sync),                
    .out_period_sync     (out_period_sync), 
    .buffer_reset        (buffer_reset),              

    .go_fir              (go_fir),                        
    .move_start_ptr      (move_start_ptr),                
    .start_ptr_step      (start_ptr_step),                
    .cf_if               (cf_if),                         
    .first_isample_f     (first_isample_f ),              
    .aux_a               (aux_a),                         
    .aux_b               (aux_b),                         
    .aux_mult_reset      (aux_mult_reset),                
    .aux_sel             (aux_sel),                       
    .calc_ratio          (calc_ratio),                    
    .take_calc_ratio     (take_calc_ratio),               
    .output_samp_a       (output_sample_a),               
    .output_samp_b       (output_sample_b),               
    .output_samp_c       (),                              
    .output_samp_d       (),
    .delta_in_ctr_i      (delta_in_ctr_i)                               
  );                                                      
                                                                        
  // ratio filter
  ratio_filt    ratio_filt(
    .mclk            (mclk),
    .reset           (reset),
    .ptr_reset       (1'b0),
    .locked          (locked),
    .calc_ratio      (calc_ratio),
    .take_calc_ratio (take_calc_ratio),
    .term_cnt_in     (term_cnt_in),
    
    .calc_ratio_filt (calc_ratio_filt),
    .tk_c_ratio_filt (take_c_ratio_filt)   
  );

  ring_buffer_gold ring_buffer_gold(                        
    .mclk             (mclk),                               
    .clkin            (clkin),                              
    .reset            (reset),                              
    .input_sample     ( {input_sample_b, input_sample_a}),  
    .move_start_ptr   (move_start_ptr),                     
    .start_ptr_step   (start_ptr_step),                     
    .go_fir           (go_fir),                             
    .fetch_sample     (fetch_sample),                       
    .fifo_set_point   (fifo_set_point),                     
    .reg_ratio_valid  (reg_ratio_valid), 
    .in_period_div16  (in_period_div16), 
    .delta_in_ctr_i   (delta_in_ctr_i[21:18]),     
    .buffer_reset     (buffer_reset),
                                                            
    .data_valid       (),                                   
    .isample_a        (isample_a),                          
    .isample_b        (isample_b),                          
    .fifo_level       (fifo_level)                          
   );                                                       
                                                                  
  ratio_calc ratio_calc(                       
    .mclk               (mclk ),               
    .clkin              (clkin),               
    .clkout             (clkout),              
    .reset              (reset),               
    .fifo_level         (fifo_level),          
    .fifo_set_point     (fifo_set_point),      
    .max_count          (max_count),           
    .calc_ratio         (calc_ratio_filt),          
    .take_calc_ratio    (take_c_ratio_filt),
    .move_start_ptr     (move_start_ptr),
    .start_ptr_step     (start_ptr_step),
    .mclk_divider       (6'b0),
                                                  
    .reg_ratio          (reg_ratio),           
    .reg_ratio_valid    (reg_ratio_valid),     
    .in_period_sync     (in_period_sync),      
    .out_period_sync    (out_period_sync),
    .locked             (locked),
    .in_period_div16    (in_period_div16),      
    .fifo_overflow      (fifo_overflow ),
    .buffer_reset       (buffer_reset),
    .term_cnt_in        (term_cnt_in)
  );                                           
                                               
  filt_interp_gold filt_interp_gold(       
    .mclk               (mclk),            
    .reset              (reset),           
    .first_isample_f    (first_isample_f), 
    .cf_if              (cf_if),           
    .go_fir             (go_fir),   
    
    .coef_fir           (coef_fir),        
    .cycle              (cycle),           
    .sub_cycle          (sub_cycle),       
    .wait_3             (wait_3),          
    .coef_accum         (coef_accum),      
    .interp_done        (interp_done)      
   );                                      
                                           
  fir_gold fir_gold (                      
    .mclk               (mclk ),           
    .reset              (reset),           
    .go_fir             (go_fir),          
    .cycle              (cycle),           
    .sub_cycle          (sub_cycle),       
    .wait_3             (wait_3),          
    .coef_fir           (coef_fir),        
    .isample_a          (isample_a),       
    .isample_b          (isample_b),       
    .isample_c          (24'h0),           
    .isample_d          (24'h0),           
    .aux_a              (aux_a),           
    .aux_b              (aux_b),           
    .aux_mult_reset     (aux_mult_reset),  
    .aux_sel            (aux_sel),         
    .interp_done        (interp_done),     
                                           
    .fetch_sample       (fetch_sample),    
    .osamp_accum_a      (osamp_accum_a),   
    .osamp_accum_b      (osamp_accum_b),   
    .osamp_accum_c      (),                
    .osamp_accum_d      (),                
    .osamp_done         (osamp_done),      
    .prod_out           (prod_out)         
  );                                       
                                           
                                           
 
    
    
  
  endmodule	
