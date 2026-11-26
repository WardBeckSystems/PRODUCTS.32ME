//============================================================================
//  functions log2 special
//	 log2s(0) = 0;
//   log2s(1) = 1;
//   log2s(2) = 1;
//   log2s(3) = 2;
//   log2s(4) = 2;
//============================================================================
	function [4:0] log2s;	// log2s special, log2s(0) = 0
	input [23:0] number;
	reg [23:0]temp;
			begin
				log2s=0;
				if (number !=0)
					begin
					temp = number-1'b1;
					if (temp > 0)
						while (temp!=9'b0001)
							begin 
							log2s=log2s+1'b1;
							temp = temp/2'h2;
							end
					log2s=log2s+1'b1;
					end
			end
			endfunction