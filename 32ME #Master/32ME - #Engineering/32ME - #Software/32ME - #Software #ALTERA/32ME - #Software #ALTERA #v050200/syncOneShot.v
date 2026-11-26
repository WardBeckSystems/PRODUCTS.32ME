
//------------------------------------------------------------------------------ 
//
//  This module creates a pulse that is one ce cycle long, synchronized to clk 
//  and occurs shortly after the rising edge of the "in" input. This can 
//  accommodate an extremely wide range of pulse widths on the input.  The 
//  minimum width of the pulse is just long enough to be recognized as a 
//  high level by the SR latch.  There is no maximum width; however the input 
//  must remain low for at least four clock cycles in order for the next rising 
//  edge to be recognized as a distinct pulse.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module syncOneShot(	
  input wire            mclk,
  input wire            fsync_in,
  input wire            rst,
  input wire            ce,
  
  
  input wire			data1_in,
  input wire			data2_in,
  input wire			data3_in,
  input wire			data4_in,
  input wire 			data5_in,
  input wire			data6_in,
  input wire			data7_in,
  input wire			data8_in,
  
	output reg		  mclk_out,
	output reg      fsync_mclkoneshot_out,
	output reg		 fsync_i2soneshot_out,
  
  output wire 	  data1_out,
  output wire 	  data2_out,
  output wire 	  data3_out,
  output wire 	  data4_out,
  output wire 	  data5_out,
  output wire 	  data6_out,
  output wire 	  data7_out,
  output wire 	  data8_out
	
	
 
  
  );

  reg               sr_out;   //output of SR Flip-Flop
  reg               sr_del1;  // SR FF delayed one enabled state
  reg               sr_del2;  // SR FF delayed two
  reg               sr_del3;  // SR FF delayed three
  reg					  sr_del4;
  reg					  sr_del5;
  reg					  sr_del6;
  
  
  reg					 	data1_delay1;
  reg					 	data2_delay1;
  reg					 	data3_delay1;
  reg					 	data4_delay1;
  reg					 	data5_delay1;
  reg					 	data6_delay1;
  reg					 	data7_delay1;
  reg					 	data8_delay1;
  
  
  assign fsync_mclkoneshot_out = sr_del2 && !sr_del3;  // combinatorial output
  assign fsync_i2soneshot_out = sr_del2 && !sr_del6;
  
  assign mclk_out = ~mclk;
 
  
// delay registers  
  always @ (negedge mclk) begin
    if (rst) begin
      sr_del1 <= 0;
      sr_del2 <= 0;
      sr_del3 <= 0;
    end
    else if (ce) begin
      sr_del1 <= sr_out;
      sr_del2 <= sr_del1;
      sr_del3 <= sr_del2;
		sr_del4 <= sr_del3;
		sr_del5 <= sr_del4;
		sr_del6 <= sr_del5;
		
		
		// delay the data by one clk cycle to synchronize data with fsync pulse
		data1_delay1 <= data1_in;
		data1_out <= data1_delay1;
		
		data2_delay1 <= data2_in;
		data2_out <= data2_delay1;
		
		data3_delay1 <= data3_in;
		data3_out <= data3_delay1;
		
		data4_delay1 <= data4_in;
		data4_out <= data4_delay1;
		
		data5_delay1 <= data5_in;
		data5_out <= data5_delay1;
		
		data6_delay1 <= data6_in;
		data6_out <= data6_delay1;
		
		data7_delay1 <= data7_in;
		data7_out <= data7_delay1;
		
		data8_delay1 <= data8_in;
		data8_out <= data8_delay1;
		
    end
  end //always
  
  
// define SR flip-flop  
  always @ *   begin
    if (rst) 
      sr_out <= 0;
    else if (fsync_in == 0)
      sr_out <= 1;
    else if (sr_del3)
      sr_out <= 0;
  end  //always

endmodule
