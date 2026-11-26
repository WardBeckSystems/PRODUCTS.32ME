//This module accepts 8 streams of I2S audio with 2 channels each and generates 2 streams of I8S audio with 8 channels each
//input_sclk and input_lrclk MUST be synchronous to output_mclk
//This module only handles 48KHz audio for now
module i2sx8_i8sx2
(	
	input 				input_sclk,					//3.072 MHz input clock
	input 				input_lrclk,				//48 KHz input fsync
	input		[7:0]		i2s_in,						//i2s input streams
	input        		output_mclk,				//12.288 MHz output clock
	input					output_fsync,				//48 KHz output fsync
	output 	[1:0]		i8s_out						//i8s output streams
);

	reg 		[63:0]	input_i2s0_reg;			//Serial input registers
	reg 		[63:0]	input_i2s1_reg;			//Serial input registers
	reg 		[63:0]	input_i2s2_reg;			//Serial input registers
	reg 		[63:0]	input_i2s3_reg;			//Serial input registers
	reg 		[63:0]	input_i2s4_reg;			//Serial input registers
	reg 		[63:0]	input_i2s5_reg;			//Serial input registers
	reg 		[63:0]	input_i2s6_reg;			//Serial input registers
	reg 		[63:0]	input_i2s7_reg;			//Serial input registers
	reg 		[63:0]	input_i2s0_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s1_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s2_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s3_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s4_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s5_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s6_buffer;		//Serial input buffers
	reg 		[63:0]	input_i2s7_buffer;		//Serial input buffers

	reg 		[255:0] 	output_i8s0_reg;			//Serial output registers
	reg 		[255:0] 	output_i8s1_reg;			//Serial output registers

	wire					input_lrclk_oneshot;		//1 input_sclk period wide, synced to input_lrclk
	wire					output_fsync_oneshot;	//1 output_mclk period wide, synced to output_fsync
	
	//input shift registers. record every input bit.
	always @(negedge input_sclk)
	begin
		input_i2s0_reg[63:1]	<= input_i2s0_reg[62:0];
		input_i2s0_reg[0] 	<= i2s_in[0];
		input_i2s1_reg[63:1] <= input_i2s1_reg[62:0];
		input_i2s1_reg[0] 	<= i2s_in[1];
		input_i2s2_reg[63:1] <= input_i2s2_reg[62:0];
		input_i2s2_reg[0] 	<= i2s_in[2];
		input_i2s3_reg[63:1] <= input_i2s3_reg[62:0];
		input_i2s3_reg[0] 	<= i2s_in[3];
		input_i2s4_reg[63:1] <= input_i2s4_reg[62:0];
		input_i2s4_reg[0] 	<= i2s_in[4];
		input_i2s5_reg[63:1] <= input_i2s5_reg[62:0];
		input_i2s5_reg[0] 	<= i2s_in[5];
		input_i2s6_reg[63:1] <= input_i2s6_reg[62:0];
		input_i2s6_reg[0] 	<= i2s_in[6];
		input_i2s7_reg[63:1] <= input_i2s7_reg[62:0];
		input_i2s7_reg[0] 	<= i2s_in[7];
	end
	
	//Input buffers. every sample period copy 64 bits into buffer until next sample
	always @(negedge input_sclk)
	begin
		if (input_lrclk_oneshot) //New Sample
		begin
			input_i2s0_buffer[63:0]	<= input_i2s0_reg[63:0];		
			input_i2s1_buffer[63:0]	<= input_i2s1_reg[63:0];		
			input_i2s2_buffer[63:0]	<= input_i2s2_reg[63:0];		
			input_i2s3_buffer[63:0]	<= input_i2s3_reg[63:0];		
			input_i2s4_buffer[63:0]	<= input_i2s4_reg[63:0];		
			input_i2s5_buffer[63:0]	<= input_i2s5_reg[63:0];		
			input_i2s6_buffer[63:0]	<= input_i2s6_reg[63:0];		
			input_i2s7_buffer[63:0]	<= input_i2s7_reg[63:0];		
		end
	end

	//load pulse for input buffer, synced to input_lrclk, 1 input_sclk period wide
	sync_one_shot sos_input_lrclk
	(
		.clk_in(~input_sclk),
		.pulse_in(~input_lrclk),
		.pulse_out(input_lrclk_oneshot)
	);
	
	//output shift registers
	always @(posedge output_mclk)
	begin
		if (output_fsync_oneshot) //New Sample
		begin
			output_i8s0_reg[255:192] 	<= input_i2s0_buffer[63:0];
			output_i8s0_reg[191:128] 	<= input_i2s1_buffer[63:0];
			output_i8s0_reg[127:64]  	<= input_i2s2_buffer[63:0];
			output_i8s0_reg[63:0]    	<= input_i2s3_buffer[63:0];
			output_i8s1_reg[255:192] 	<= input_i2s4_buffer[63:0];
			output_i8s1_reg[191:128] 	<= input_i2s5_buffer[63:0];
			output_i8s1_reg[127:64]  	<= input_i2s6_buffer[63:0];
			output_i8s1_reg[63:0]    	<= input_i2s7_buffer[63:0];
		end
		else //Shift Out
		begin 
			output_i8s0_reg[255:1] 		<= output_i8s0_reg[254:0];
			output_i8s1_reg[255:1] 		<= output_i8s1_reg[254:0];
		end
	end
	
	//load pulse for output buffer, synced to output_fsync, 1 output_mclk period wide
	sync_one_shot sos_output_fsync
	(
		.clk_in(output_mclk),
		.pulse_in(output_fsync),
		.pulse_out(output_fsync_oneshot)
	);
	
	//assign outputs
	assign i8s_out[0] = output_i8s0_reg[255];
	assign i8s_out[1] = output_i8s1_reg[255];
	
endmodule
