module sync_one_shot
(	
	input 			clk_in,
	input        	pulse_in,
  
	output			pulse_out
);

	reg               sr_out;   // SR Flip-Flop
	reg               sr_del1;  // SR FF delayed one enabled state
	reg               sr_del2;  // SR FF delayed two enabled state

	assign pulse_out = sr_del1 && !sr_del2;  // combinatorial output
  
// delay registers  
	always @ (negedge clk_in) 
	begin
		sr_del1 <= sr_out;
		sr_del2 <= sr_del1;
	end
		
// define SR flip-flop  
	always @ *   
		if (pulse_in)
			sr_out <= 1;
		else if (sr_del2)
			sr_out <= 0;

endmodule
