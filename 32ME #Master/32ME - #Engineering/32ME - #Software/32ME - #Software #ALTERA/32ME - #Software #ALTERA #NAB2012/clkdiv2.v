module clkdiv2
(
	input wire clk_in,
	input wire reset_n,
	
	output reg clk_div2
);

	always @ (posedge clk_in) begin
		if (reset_n == 1'b0)
			clk_div2 <= 1'b0;
		else
			clk_div2 <= ~clk_div2;

	end 

endmodule