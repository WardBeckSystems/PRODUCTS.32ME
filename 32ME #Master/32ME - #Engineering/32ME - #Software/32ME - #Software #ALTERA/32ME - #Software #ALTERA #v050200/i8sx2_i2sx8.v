//This module accepts 2 streams of I8S audio with 8 channels each and generates 8 streams of I2S audio with 2 channels each
//output_sclk and output_lrclk MUST be synchronous to input_mclk
//This module only handles 48KHz audio for now
module i8sx2_i2sx8 
(	
	input 				input_mclk, 				//12.288 MHz input clock
	input  				input_fsync,				//48 KHz input fsync
	input		[1:0]		i8s_in,						//i8s input streams
	input					output_sclk,				//3.072 MHz output clock
	input					output_lrclk,				//48 KHz output fsync
	output	[7:0] 	i2s_out						//i2s output streams
);

	reg 		[255:0] 	input_i8s0_reg;			//Serial input registers
	reg 		[255:0] 	input_i8s1_reg;			//Serial input registers
	reg 		[255:0] 	input_i8s0_buffer;		//Serial input buffers
	reg 		[255:0] 	input_i8s1_buffer;		//Serial input buffers
	
	reg 		[63:0]	output_i2s0_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s1_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s2_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s3_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s4_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s5_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s6_reg;			//Serial output registers
	reg 		[63:0] 	output_i2s7_reg;			//Serial output registers

	wire					input_fsync_oneshot;		//1 input_mclk period wide, synced to input_fsync				
	wire					output_lrclk_oneshot;	//1 output_sclk period wide, synced to output_lrclk

	//Input shift registers. record every input bit.
	always @(posedge input_mclk)
	begin
		input_i8s0_reg[255:1] 	<= input_i8s0_reg[254:0];
		input_i8s0_reg[0] 		<= i8s_in[0];
		input_i8s1_reg[255:1] 	<= input_i8s1_reg[254:0];
		input_i8s1_reg[0] 		<= i8s_in[1];
	end

	//Input buffers. every sample period copy 256 bits into buffer until next sample
	always @(posedge input_mclk)
	begin
		if (input_fsync_oneshot) //New Sample
		begin
			input_i8s0_buffer[255:0] <= input_i8s0_reg[255:0];		
			input_i8s1_buffer[255:0] <= input_i8s1_reg[255:0];		
		end
	end
	
	//load pulse for input buffer, synced to input_fsync, 1 input_mclk period wide
	sync_one_shot sos_input_fsync
	(
		.clk_in(input_mclk),
		.pulse_in(input_fsync),
		.pulse_out(input_fsync_oneshot)
	);

	//output shift registers
	always @(negedge output_sclk)
	begin
		if (output_lrclk_oneshot) //New Sample
		begin
			output_i2s0_reg[63:0] <= input_i8s0_buffer[255:192];
			output_i2s1_reg[63:0] <= input_i8s0_buffer[191:128];
			output_i2s2_reg[63:0] <= input_i8s0_buffer[127:64];
			output_i2s3_reg[63:0] <= input_i8s0_buffer[63:0];
			output_i2s4_reg[63:0] <= input_i8s1_buffer[255:192];
			output_i2s5_reg[63:0] <= input_i8s1_buffer[191:128];
			output_i2s6_reg[63:0] <= input_i8s1_buffer[127:64];
			output_i2s7_reg[63:0] <= input_i8s1_buffer[63:0];
		end
		else //Shift Out
		begin
			output_i2s0_reg[63:1] <= output_i2s0_reg[62:0];
			output_i2s1_reg[63:1] <= output_i2s1_reg[62:0];
			output_i2s2_reg[63:1] <= output_i2s2_reg[62:0];
			output_i2s3_reg[63:1] <= output_i2s3_reg[62:0];
			output_i2s4_reg[63:1] <= output_i2s4_reg[62:0];
			output_i2s5_reg[63:1] <= output_i2s5_reg[62:0];
			output_i2s6_reg[63:1] <= output_i2s6_reg[62:0];
			output_i2s7_reg[63:1] <= output_i2s7_reg[62:0];
		end		
	end
	
	//load pulse for output buffer, synced to output_lrclk, 1 output_sclk period wide
	sync_one_shot sos_output_lrclk
	(
		.clk_in(~output_sclk),
		.pulse_in(~output_lrclk),
		.pulse_out(output_lrclk_oneshot)
	);

	//assign outputs
	assign i2s_out[0] = output_i2s0_reg[63];
	assign i2s_out[1] = output_i2s1_reg[63];
	assign i2s_out[2] = output_i2s2_reg[63];
	assign i2s_out[3] = output_i2s3_reg[63];
	assign i2s_out[4] = output_i2s4_reg[63];
	assign i2s_out[5] = output_i2s5_reg[63];
	assign i2s_out[6] = output_i2s6_reg[63];
	assign i2s_out[7] = output_i2s7_reg[63];

endmodule
