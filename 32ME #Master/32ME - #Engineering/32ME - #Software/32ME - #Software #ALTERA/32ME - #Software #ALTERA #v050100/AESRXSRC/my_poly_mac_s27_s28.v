//--------------------------------------------------------------------------------------------------
// (c)2005 Altera Corporation. All rights reserved.
//
// Altera products are protected under numerous U.S. and foreign patents,
// maskwork rights, copyrights and other intellectual property laws.
//
// This reference design file, and your use thereof, is subject to and governed
// by the terms and conditions of the applicable Altera Reference Design License
// Agreement (either as signed by you or found at www.altera.com).  By using
// this reference design file, you indicate your acceptance of such terms and
// conditions between you and Altera Corporation.  In the event that you do not
// agree with such terms and conditions, you may not use the reference design
// file and please promptly destroy any copies you have made.
//
// This reference design file is being provided on an “as-is” basis and as an
// accommodation and therefore all warranties, representations or guarantees of
// any kind (whether express, implied or statutory) including, without
// limitation, warranties of merchantability, non-infringement, or fitness for
// a particular purpose, are specifically disclaimed.  By making this reference
// design file available, Altera expressly does not recommend, suggest or
// require that this reference design file be used in combination with any
// other product not provided by Altera.
//-------------------------------------------------------------------------------------------------
`timescale 1ps/1ps
//`include "resampler_parameter.vh"



module my_poly_mac_s27_s28  #(
	parameter coeff_width = 28,
	parameter mu_width = 26  // signed_mu_width = mu_width +1
	)(
	input	 wire [mu_width:0] dataa,
	input	 wire [coeff_width-1:0] datab,
	input              accum_sload,
	input              clock0,
	input              ena0,
	output reg [mu_width+coeff_width:mu_width-4]  result
	);

localparam signed_mu_width = mu_width +1'b1;

reg         accum_sload1;  
reg         accum_sload2;
reg         accum_sload3;
//reg         accum_sload4;
//reg  [signed_mu_width-1:0] dataa1;
//reg  [coeff_width-1:0] datab1;

wire [signed_mu_width+coeff_width-1:mu_width-4] data_ab;


always @(posedge clock0)
begin
  if (ena0)
  begin
    accum_sload1 <= accum_sload;    // one delay to compensate for the input register
    accum_sload2 <= accum_sload1;   // one delay for compensate for mutiplier 
    accum_sload3 <= accum_sload2;   // one delay for the output register of the multiplier
    //accum_sload4 <= accum_sload3;
    //accum_sload5 <= accum_sload4;
  end
end


 //mult_s26_s24 mult_s26_s24(		// becomes s27_s28
 mult18_s27_s28 m18_s27_s28(		// becomes s27_s28, pipeline of 3
    .clock   (clock0),            
    .clken   (ena0),          
    .dataa   (dataa),             
    .datab   (datab),             
    .result  (data_ab)
    );        

// Add a register at the output of the multiplier
initial
begin
  accum_sload1 = 0;
  accum_sload2 = 0;
  accum_sload3 = 0;
  //accum_sload4 = 0;
 
end

always @(posedge clock0)
begin
  if (ena0)
  begin
    if (accum_sload3)
     result <= data_ab;
		else result <= result + data_ab;
    
  end
end
endmodule