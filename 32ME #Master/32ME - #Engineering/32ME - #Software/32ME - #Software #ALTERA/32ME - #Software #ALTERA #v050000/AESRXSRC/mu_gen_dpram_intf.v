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


//======================================================================================
//     Mu_gen_dpram_intf
//   Mu generation and Dual ported ram interface
//
// It generates write control to store up to 128 audio words of each channel into a 
// M4k (external to this module);  The write address of the M4K dpram increments whenever 
// end of frame (EofFrame) is true.
// It also generate Mu numerator and denominator at the same time. 
// The measured denominator (in coming AES sample period) is not accurate, therefore, an
// averaging algorithm is used.  In order to be lossless and increase mu resolution, a 
// sum of 64 - 65536 sample periods are used to gain 6-14 more bits of resolution. A total 18 -26 
// bits are used.

//---------------------------------------------------------------------------------------------


`timescale 1ps/1ps
					
//`define mu_sync_debug 1					
					
module mu_gen_dpram_intf	# (
	parameter sys_clk_freq = 2,	// 2 for 98.304Mhz, 3 for 196.608Mhz
	
	// following parameters are not meant to be changed by user
	parameter keep_phase_for_i2sout = 1,  // When set to 1, i2s output relative phase relationships are the
											// same as i2s input.  When set to 0, relative phase relationship
										// are preserved for TDM output even though they are staggered.
	parameter fir_48k_taps_const = 7'd63,
	parameter fir_96k_taps_const = 7'd63,
	parameter mu_denom_width = 26,
	//parameter mu_sync_adj_en = 0	// allow dynamic adjustment of fifo pointer based
								// on jitter, experimental only.  Must set to 0.  
								// It is basically unnecessary to meet AES jitter spec 
								// (with sine characteristics)
	parameter order_num_of_ch_pair = 5
	)
	(
	input reset,
	input clk,
	input i2s_good,
	input EofFrame,
	input [order_num_of_ch_pair:1]ch_pair_ID,
	input [order_num_of_ch_pair:1] ch_pair_next_rd_idx,
	input so_ch_pair_period_fast,	//start of channel pair period at clk domain
	output reg [6:0] word_waddr,   //upper address bits of write data in the dual-ported ram
						// word_waddr is the same for ChA & chB. 7 bits for 2 m4ks, 6 bits for 1
	output reg ready_4farrow,
	output reg [mu_denom_width-1: 0] mu_numer,
	output reg [mu_denom_width-1: 0] mu_denom,	
	output reg [6:0] word_raddr,
	output reg [1:0] in_fsamp,	//determine if the signal is 32/44.1 or 48/96 Khz
		//output reg mu_sync_adj,
	output reg mu_sync_err  // resync when mu_sync_err happen
	//output reg unsigned [12:0] mu_numer_mea	

	);

`include "log2s.v"
localparam fsamp_32khz = 2'b00;
localparam fsamp_48khz = 2'b01;
localparam fsamp_96khz = 2'b10;
localparam fsamp_192khz = 2'b11;

localparam const_avg_denom_cnt = 64;	
//localparam const_avg_denom_cnt = 128;	

localparam max_level2_davg_cnt = (sys_clk_freq==2)? 255:127;	
//reg [4:0] denom_avgr_amplification; //  12 to 16bit of amplification due to averager

wire [mu_denom_width-1:0] const_1_mu_den_width = 'h1;
reg [mu_denom_width-1:0] unit_tick_time;
reg [12:0] i2s_period;
reg [12:0] clk_stamp;	// minimum [11:0] for 32khz input to be resampled to 48khz
reg initiated_ref_clk_stamp;
reg unsigned [mu_denom_width-1:0] ref_clk_stamp;
reg [6:0] word_raddr_ref_EofF;
reg [6:0] word_raddr_sync2mu;

reg [14:0] frame_cnt; // for number of frame period measured
reg [14:6] frame_cnt_reached; // for number of frame period measured
reg mu_denom_rdy;

reg [2:0] sm_denom_avger;
reg EofFrame_2clkdly;
wire unsigned [12:0] davg_ram13_out;	// for 96khz output
reg davg_ram18_ren;
reg davg_ram18_ren_1clkdly;
reg davg_ram18_ren_2clkdly;
reg davg_ram18_wren;
reg [7:0] davg_ram_raddr_cnt;
wire [7:0] davg_ram18_raddr;
//wire [17:0] mu_denom_avg_18b;
wire [18:0] mu_denom_avg_19b;	//for 197.608 Mhz clk
//wire [17:0] davg_ram18_out;
wire [18:0] davg_ram19_out;		//for 197.608 Mhz clk
//wire [23:0] mu_denom_avg_24b;
wire [mu_denom_width-1:0] mu_denom_avg_25b;	//for 197.608 Mhz clk
reg [mu_denom_width-1: 0] mu_denom_mean;	
reg [1:0] last_in_fsamp;
reg [1:0] samp_cnt_left_shift;
reg resync_channel;
reg resync_channel_1clkdly;
reg resync_channel_pulse;
reg ch_resync_mudiff;
reg initiated_ref_clk_stamp_1perioddly;
reg [5:0] waddr_ext;		// word_waddr extension just for count frame to qualify ready4farrow

// for debugging
reg [mu_denom_width-1:0] last_mu_denom;
reg signed [mu_denom_width-1:0] mu_denom_diff;
//reg [mu_denom_width-1:0] last_mu_numer;
//reg signed [mu_denom_width-1:0] mu_numer_diff;

//==============================================================================
always @ (posedge clk or posedge reset)    
if (reset) begin
	clk_stamp <= 'h0;
	i2s_period <= 'h0;
	end
else if (EofFrame) 
         begin
			// i2s_period should be free running and not affected by channel_resync
       		// Reset corresponding time stamp for next period, and record past i2s_period
			i2s_period <= clk_stamp;
			clk_stamp <= 13'h1;
			end
		else 		clk_stamp<= clk_stamp+ 1'b1;

always @ (posedge clk or posedge reset)
if (reset) begin
	resync_channel <= 'b1;
	resync_channel_1clkdly <= 'b0;
	resync_channel_pulse <= 'b0;
	end
	else begin
	resync_channel <=  (in_fsamp[1:0] != last_in_fsamp[1:0]);
	resync_channel_1clkdly <= resync_channel;
	//ch_resync_mudiff <= mu_sync_err_mpx && (ch_pair_next_rd_idx[3:1] == ch_pair_ID[3:1])	// not used since 1-20-08
	//				&& (clk_divider_7==1'b1);  // limited to first half of the ch_period
	resync_channel_pulse <= ~i2s_good || (~resync_channel & resync_channel_1clkdly) || ch_resync_mudiff;
	end

always @ (posedge clk or posedge reset)    //10jan05
	if (reset) begin
		in_fsamp <= 'h0;
		last_in_fsamp <= 'h0;
		samp_cnt_left_shift <= 'h0;
		end
	else begin
	// look for end of ChannelB signal
	//ChannelB_1clkdly <= ChannelB;
	//EofFrame <= ~ ChannelB && ChannelB_1clkdly;
	if (EofFrame && (sys_clk_freq==2) )
			begin
			// Determine the sampling rate of input by examining input frequency/period
			if (i2s_period < 768) 
				begin
				in_fsamp <= fsamp_192khz;   // 96khz = 1024 clks, use 2'b10 if no specific filter for 96khz
				samp_cnt_left_shift <= 2'h2;
				//denom_avgr_amplification <= 5'd16;
				unit_tick_time <=(const_1_mu_den_width << 5'd16);
				end
			else if (i2s_period < 1536) 
				begin
				in_fsamp <= fsamp_96khz;   // 96khz = 1024 clks, use 2'b10 if no specific filter for 96khz
				samp_cnt_left_shift <= 2'h1;
				//denom_avgr_amplification <= 5'd15;
				unit_tick_time <=(const_1_mu_den_width << 5'd15);
				end
			else if (i2s_period < 2560)   // 48khz = 2048 clks, same filter for 32,44.1,48 khz
				begin
			   	in_fsamp <= fsamp_48khz;		// for 48Khz
				samp_cnt_left_shift <= 2'h0;
				//denom_avgr_amplification <= 5'd14;
				unit_tick_time <=(const_1_mu_den_width << 5'd14);
				end
			else begin
				in_fsamp <= fsamp_32khz;
				samp_cnt_left_shift <= 2'h0;
				//denom_avgr_amplification <= 5'd14;
				unit_tick_time <=(const_1_mu_den_width << 5'd14);
				end
			end
			
	else if (EofFrame && (sys_clk_freq==3) )
			begin
			// Determine the sampling rate of input by examining input frequency/period
			if (i2s_period < 768<<1) 
				begin
				in_fsamp <= fsamp_192khz;   // 96khz = 1024 clks, use 2'b10 if no specific filter for 96khz
				samp_cnt_left_shift <= 2'h2;
				//denom_avgr_amplification <= 5'd15;
				unit_tick_time <=(const_1_mu_den_width << 5'd15);
				end
			else if (i2s_period < 1536<<1) 
				begin
				in_fsamp <= fsamp_96khz;   // 96khz = 1024 clks, use 2'b10 if no specific filter for 96khz
				samp_cnt_left_shift <= 2'h1;
				//denom_avgr_amplification <= 5'd14;
				unit_tick_time <=(const_1_mu_den_width << 5'd14);
				end
			else if (i2s_period < 2560<<1)   // 48khz = 2048 clks, same filter for 32,44.1,48 khz
				begin
			   	in_fsamp <= fsamp_48khz;		// for 48Khz
				samp_cnt_left_shift <= 2'h0;
				//denom_avgr_amplification <= 5'd13;
				unit_tick_time <=(const_1_mu_den_width << 5'd13);
				end
			else begin
				in_fsamp <= fsamp_32khz;
				samp_cnt_left_shift <= 2'h0;
				//denom_avgr_amplification <= 5'd13;
				unit_tick_time <=(const_1_mu_den_width << 5'd13);
				end
			end

		if (EofFrame)
			last_in_fsamp[1:0] <= in_fsamp[1:0];

		end

//========================================================================================
//   Section 2 : manage ref_EofFrame, ref_clk_stamp, and word_rdaddr_ref_EofF
//-------------------------------------------------------------------------------------
wire [mu_denom_width-1:0] ref_clk_stamp_plus1 = ref_clk_stamp + unit_tick_time;
//wire [mu_denom_width-1:0] ref_clk_exceed_denom = ref_clk_stamp_plus1 - mu_denom;
//wire ref_EofFrame = ref_clk_stamp_plus1 >= mu_denom;

reg ref_EofFrame;
reg [mu_denom_width-1:0]ref_clk_exceed_denom;
reg [mu_denom_width-1:0]mu_denom_minus1;
always @ (posedge clk or posedge reset)
	if (reset)
		begin
		ref_EofFrame <= 1'b0;
		ref_clk_exceed_denom <= 'h0;
		end
		else begin
			ref_clk_exceed_denom <= ref_clk_stamp_plus1 - mu_denom_minus1;
			if ((ref_clk_stamp_plus1 >= mu_denom_minus1) && !ref_EofFrame && initiated_ref_clk_stamp)
				ref_EofFrame <= 1'b1;
				else ref_EofFrame <= 1'b0;
			end

always @ (posedge clk or posedge reset)    //10jan05
	if (reset)
		begin
		word_waddr <= 7'h0;
		waddr_ext <= 'h0;
		word_raddr_ref_EofF <= 7'h7e;
		initiated_ref_clk_stamp <= 1'b0;
		ref_clk_stamp <= 'h0;
		end
	else if (resync_channel_pulse)
		begin
		word_waddr <= 7'h0;
		waddr_ext <= 'h0;
		word_raddr_ref_EofF <= 7'h7e;
		initiated_ref_clk_stamp <= 1'b0;
		ref_clk_stamp <= 'h0;
		end

	else begin

	if (  EofFrame) 
		begin
		{waddr_ext,word_waddr[6:0]} <= {waddr_ext,word_waddr[6:0]} + 1'b1;
		end
	
	
  	if ( !initiated_ref_clk_stamp && EofFrame && mu_denom_rdy )
      	begin 
 			ref_clk_stamp <= unit_tick_time;
			initiated_ref_clk_stamp <= 1'b1;
	   	end
		else if (initiated_ref_clk_stamp && ref_EofFrame)
			ref_clk_stamp <= ref_clk_exceed_denom;  
			else 
			//ref_clk_stamp <= ref_clk_stamp + unit_tick_time;
			ref_clk_stamp <= ref_clk_stamp_plus1;


	if (!initiated_ref_clk_stamp && EofFrame)
			word_raddr_ref_EofF <= word_waddr - 2'h2;   // set for recent data. When set to -1, the diff between rd/wr is 2 frames apart.
		else if (initiated_ref_clk_stamp && ref_EofFrame)
			begin
			//{waddr_ext,word_waddr[6:0]} <= {waddr_ext,word_waddr[6:0]} + 1'b1;
			word_raddr_ref_EofF <= word_raddr_ref_EofF + 1'b1;   // 1/20/08
			end


	end //always			

//=====================================================================================
// Section 3 :  manage mu_numer, word_raddr_sync2mu

//------------------------------------------------------------------------------------

wire [order_num_of_ch_pair-1:0] ch_pair_ID_slot = keep_phase_for_i2sout? 'b0 : ch_pair_ID[order_num_of_ch_pair:1'b1];
	
always @ (posedge clk or posedge reset)
	if (reset)
		begin
		mu_numer <= 'h0;
		word_raddr_sync2mu <= 7'h0;
		ready_4farrow <= 1'b0;
		initiated_ref_clk_stamp_1perioddly <= 1'b0;
		end
	else if (resync_channel_pulse)
		begin
		mu_numer <= 'h0;
		//word_raddr <= 7'h0;
		ready_4farrow <= 1'b0;
		initiated_ref_clk_stamp_1perioddly <= 1'b0;
		end
	else begin
		// The moment to latch numerator and word_raddr
		// Since the division of Mu took as much as 16 cycles, it is prepared in a prior ch_pair period
		//`ifdef keep_phase_for_i2sout
		//if ( (ch_pair_next_rd_idx[3:1] == 3'h0) && so_ch_pair_period_fast)
		//`else
		//if ( (ch_pair_next_rd_idx[3:1] == ch_pair_ID[3:1]) && so_ch_pair_period_fast)
		//`endif
		
		if ( (ch_pair_next_rd_idx[order_num_of_ch_pair:1] == ch_pair_ID_slot[order_num_of_ch_pair-1:0]) && so_ch_pair_period_fast)

			begin
			word_raddr_sync2mu <= word_raddr_ref_EofF;
			if (initiated_ref_clk_stamp_1perioddly)  
				ready_4farrow <= 1'b1;		//
				
			
			if (initiated_ref_clk_stamp)
				begin
				mu_numer[mu_denom_width-1:0] <= ref_clk_stamp[mu_denom_width-1:0];
				//last_mu_numer <= mu_numer;
				//mu_numer_diff <= mu_numer - last_mu_numer;
				end

			if (initiated_ref_clk_stamp)
				initiated_ref_clk_stamp_1perioddly <= initiated_ref_clk_stamp;
			end
		end


//delay word_raddr_sync2mu for one slot as they are needed one slot after the mu preparation
// mainly for the last channel (7)
//`ifdef keep_phase_for_i2sout
//	else if ( (ch_pair_next_rd_idx[3:1] == 3'h1) && so_ch_pair_period_fast)
//			word_raddr <= word_raddr_sync2mu;
//`else
//	else word_raddr <= word_raddr_sync2mu;
//`endif
generate if (keep_phase_for_i2sout)
	begin
	always @ (posedge clk or posedge reset)
		if (reset)
			word_raddr <= 'h0;
		else if ( (ch_pair_next_rd_idx[order_num_of_ch_pair:1] == 'h1) && so_ch_pair_period_fast)
				word_raddr <= word_raddr_sync2mu;
	end
else  // generate
	
	always @ (posedge clk or posedge reset)
		if (reset)
			word_raddr <= 'h0;
		else  
			word_raddr <= word_raddr_sync2mu;

endgenerate

//=====================================================================================
//   Section 4 : 
// check if the EofFrame and ref_EofFrame are off too much
// check if fifo wraddr and rdaddr are off too much
//
`ifdef mu_sync_debug	
reg unsigned [mu_denom_width-1:0] mu_sync_health_mon;
reg denom_too_large;
always @ (posedge clk or posedge reset)
	if (reset)
		begin
		denom_too_large <= 1'b0;
		mu_sync_health_mon <= 'h0;
		end
		else
		if (EofFrame) 
			begin
			if (ref_clk_stamp[mu_denom_width-1:mu_denom_width-2]==2'b00)
					begin
					denom_too_large <= 1'b0;
					mu_sync_health_mon <= ref_clk_stamp;
					end
				else
					begin
					denom_too_large <= 1'b1;
					mu_sync_health_mon <= mu_denom_mean - ref_clk_stamp;
					end
			end
`endif

localparam num_of_mon_bits = 5;
`ifdef mu_sync_adj_en
begin
// may need to adjust the fifo treshold (between real and ref) by augmenting
// mu_denom_mean

reg [num_of_mon_bits-1 :0] mu_denom_mean_adj;
always @ (posedge clk or posedge reset)
	if (reset) 
		begin
		mu_denom_mean_adj <= 'h0;
		mu_sync_adj <= 'h0;
		end
	else if (resync_channel_pulse)
		mu_denom_mean_adj <= 'h0;
	else if (mu_sync_adj_en)
		begin
		//if (mu_sync_health_mon[mu_denom_width-3:mu_denom_width-3+1-num_of_mon_bits] > 'h2)
		mu_denom_mean_adj <= mu_sync_health_mon[mu_denom_width-3:mu_denom_width-3+1-num_of_mon_bits]>>1'b1;
		mu_sync_adj <= |mu_denom_mean_adj;
		end

always @ (posedge clk)
	if (mu_sync_adj_en)
		begin
		if (denom_too_large)
			mu_denom <= mu_denom_mean - {2'b00,mu_denom_mean_adj,{mu_denom_width-2-num_of_mon_bits{1'b0}}};
			else
			mu_denom <= mu_denom_mean + {2'b00,mu_denom_mean_adj,{mu_denom_width-2-num_of_mon_bits{1'b0}}};
		end
end		
`else
	
	//assign	mu_sync_adj = 'b0;
//	always @ (posedge clk)
//		if (ref_EofFrame)
//			begin
//			mu_denom <= mu_denom_mean;
//			mu_denom_minus1 <= mu_denom_mean - unit_tick_time;
//			end
`endif

		
// second level of protection - restart the mu_sync mechanism
always @ (posedge clk or posedge reset)
	if (reset) 
		begin
		ch_resync_mudiff <= 1'b0;
		mu_sync_err <= 1'b0;
		end
	else if (resync_channel_pulse)
		begin
		ch_resync_mudiff <= 1'b0;
		mu_sync_err <= 1'b0;
		end
	else begin
		if ((word_waddr === word_raddr_ref_EofF) || (word_waddr === (word_raddr_ref_EofF + 3'h6))  )		//1-20-08
			ch_resync_mudiff <= 1'b1;
			else ch_resync_mudiff <= 1'b0;
		if (ch_resync_mudiff)
			`ifdef mu_sync_debug
			mu_sync_err <= |{mu_sync_health_mon,mu_denom_diff};  // just to avoid mu_sync_health_mon get synthesize away
			`else
			mu_sync_err <= 1'b1;
			`endif
			else if (initiated_ref_clk_stamp)
				mu_sync_err <= 1'b0;
		end


//-----------------------------------------------------------------------
// mu_denom_avg is an average value of 64 mu_denom_mea (measured)
// For simultaneous rd/wr to the same address, old contents appear

		/* synthesis translate_off */
		reg [12 :0] mu_denom_mea;
		always @ (posedge clk)
			if (EofFrame)
			mu_denom_mea <= clk_stamp[12:0];
		/* synthesis translate_on */

reg [18:0] mu_denom_avg2_19b;
always @ (posedge clk or posedge reset)
if (reset)
	mu_denom_avg2_19b <= 'h0;
	else begin
	if ( davg_ram18_wren || resync_channel_pulse)
		mu_denom_avg2_19b <= 'h0;
		else if (EofFrame)
		mu_denom_avg2_19b <= mu_denom_avg2_19b + clk_stamp[12:0];
		else mu_denom_avg2_19b <= mu_denom_avg2_19b;    // somehow modelsim needs it.
		end
	
generate if (sys_clk_freq==2)	// 256x18 for cycloneII/III, where clk is set to 98.304
	begin
	//ram_64x20	ram_den_avg18 (
	davg_sdpram_18b	ram_den_avg19 (			//  256x18 for cycloneII/III
		.data ( mu_denom_avg2_19b[17:0]),	//for 196Mhz sys clk
		.wren ( davg_ram18_wren ),
		.wraddress ( frame_cnt[13:6] - 1'b1 ),
		.rdaddress ( davg_ram18_raddr [7:0] ),
		.rden ( davg_ram18_ren ),
		.clock ( clk ),
		//.q ( davg_ram18_out[17:0] )
		.q ( davg_ram19_out[17:0] )	//for 197.608Mhz clock
		);
	assign davg_ram19_out[18] = 1'b0;	
	end
else
	davg_sdpram_19b	ram_den_avg19 (			//  128x19 for stratixII/III only when runs at 196.608Mhz
		.data ( mu_denom_avg2_19b[18:0]),	//for 196Mhz sys clk
		.wren ( davg_ram18_wren ),
		//.wraddress ( frame_cnt[13:6] - 1'b1 ),
		.wraddress ( frame_cnt[12:6] - 1'b1 ),
		//.rdaddress ( davg_ram18_raddr [7:0] ),
		.rdaddress ( davg_ram18_raddr [6:0] ),
		.rden ( davg_ram18_ren ),
		.clock ( clk ),
		//.q ( davg_ram18_out[17:0] )
		.q ( davg_ram19_out[18:0] )	//for 197.608Mhz clock
		);
endgenerate


//acc_18i_24o	acc_denom_avg24 (
// CycloneII/III running at 98Mhz would only provide a 18-bit davg_ram19_out
// Stratix II/III potentially running at 196.608Mhz will have a 19-bit value 
acc_19i_25o	acc_denom_avg25 (		//26 bit output
	//.data ( davg_ram19_out[18:0] ),
	//.aclr ( davg_ram18_ren & ~davg_ram18_ren_1clkdly ),
	//.clken ( davg_ram18_ren_2clkdly ),
	.data ( davg_ram18_ren_2clkdly ? davg_ram19_out[18:0] : 19'h0),
	.clock ( clk ),
	.clken ( davg_ram18_ren_2clkdly || davg_ram18_ren_1clkdly ),
	.sload (~davg_ram18_ren_2clkdly & davg_ram18_ren_1clkdly ),
	.result ( mu_denom_avg_25b[mu_denom_width-1:0] )
	);

localparam davger_idle 		= 3'h0;
localparam davger_wr_rd_ram18 = 3'h1;
localparam davger_sum_64x18 	= 3'h2;
localparam davger_done	 	= 3'h3;
localparam davger_wr_denom  = 3'h4;
reg [1:0] fastframe_cnt;	// to count 96khz or 192khz frame


always @ (posedge clk or posedge reset)
if (reset)
	begin
	`ifdef mu_sync_debug
	mu_denom_mean <= 'h0;
	`endif
	//mu_denom <= mu_denom_diff;	// so that it is not synthesized away
	sm_denom_avger <= 'h0;
	davg_ram18_wren <= 1'b0;
	davg_ram_raddr_cnt <= 6'h0;
	davg_ram18_ren <= 1'b0;
	frame_cnt[12:0] <= 13'h0;
	frame_cnt_reached[12:6] <= 7'h0;
	fastframe_cnt <= 'h0;
	mu_denom_rdy <= 1'b0;
	end
else if (resync_channel_pulse)
   begin
	   //davg_ram12_ren <= 1'b0;
	   //cnt_127 <= 7'h40;
		//davg_ram12_ren_1clkdly <= 1'b0;
		//davg_ram12_ren_2clkdly <= 1'b0;
	   sm_denom_avger <= 'h0;
	   davg_ram18_wren <= 1'b0;
	   davg_ram_raddr_cnt <= 6'h0;
	   davg_ram18_ren <= 1'b0;
	   frame_cnt <= 'h0;
	   frame_cnt_reached[14:6] <= 'h0;
	   fastframe_cnt <= 'h0;
		mu_denom_rdy <= 1'b0;
	end
else
	begin
	
	//davg_ram12_ren_1clkdly <= davg_ram12_ren;
	//davg_ram12_ren_2clkdly <= davg_ram12_ren_1clkdly;
	
	if (EofFrame)
		begin
		fastframe_cnt <= fastframe_cnt +1'b1;
		if ( (samp_cnt_left_shift ==0) ||
			((samp_cnt_left_shift==2'h1) && (fastframe_cnt[0]==1'b1))  ||
			((samp_cnt_left_shift==2'h2) && (fastframe_cnt[1:0]==2'h3))  )
			frame_cnt <= frame_cnt + 1'b1;
		end
	if (frame_cnt[6]) frame_cnt_reached[6]<=1'b1;
	if (frame_cnt[7]) frame_cnt_reached[7]<=1'b1;
	if (frame_cnt[8]) frame_cnt_reached[8]<=1'b1;
	if (frame_cnt[9]) frame_cnt_reached[9]<=1'b1;
	if (frame_cnt[10]) frame_cnt_reached[10]<=1'b1;
	if (frame_cnt[11]) frame_cnt_reached[11]<=1'b1;
	if (frame_cnt[12]) frame_cnt_reached[12]<=1'b1;
	if (frame_cnt[13]) frame_cnt_reached[13]<=1'b1;
	if (frame_cnt[14]) frame_cnt_reached[14]<=1'b1;
		
	case (sm_denom_avger)
	davger_idle: 	
			//if (EofFrame_2clkdly && (frame_cnt[5:0]==6'h3f))
			if (EofFrame && (frame_cnt[5:0]==6'h3f) && 
			      ( (samp_cnt_left_shift ==0) || ((samp_cnt_left_shift==2'h1)&&(fastframe_cnt[0]==1'b1))  ||
			      ((samp_cnt_left_shift==2'h2) && (fastframe_cnt[1:0]==2'h3))  )
			   )
			//if (EofFrame && (frame_cnt[5:0]== ~(8'hc0<<samp_cnt_left_shift))

				begin
				//sm_denom_avger <= davger_sum_64x12;
				//cnt_127 <= 7'h0;
				//davg_ram12_ren <= 1'b1;
				davg_ram18_wren <= 1'b1;
				sm_denom_avger <= davger_wr_rd_ram18;
				end
	davger_wr_rd_ram18 : begin
			davg_ram18_wren <= 1'b0;
			// prepare to read and sum
			davg_ram18_ren <= 1'b1;
			davg_ram_raddr_cnt <= 6'h0;
			sm_denom_avger <= davger_sum_64x18;
			end

	davger_sum_64x18 : begin
			if (davg_ram_raddr_cnt == max_level2_davg_cnt)
				begin
				davg_ram18_ren <= 1'b0;
				sm_denom_avger <= davger_done;
				end
			else
				davg_ram_raddr_cnt <= davg_ram_raddr_cnt + 1'b1;
			end

	davger_done :
			if (davg_ram18_ren_2clkdly == 0)
				begin
					//mu_denom <= mu_denom_avg_24b;
					`ifdef mu_sync_debug
					mu_denom_mean <= mu_denom_avg_25b;
					`endif
					mu_denom_minus1 <= mu_denom_avg_25b - unit_tick_time;
					
					sm_denom_avger <= davger_wr_denom;
					mu_denom_rdy <= 1'b1;
				end
	davger_wr_denom :
				begin
					mu_denom <= mu_denom_avg_25b;
					sm_denom_avger <= davger_idle;
					`ifdef mu_sync_debug
					last_mu_denom<= mu_denom;
					`endif
				end
					
	
	endcase

	davg_ram18_ren_1clkdly <= davg_ram18_ren;
	davg_ram18_ren_2clkdly <= davg_ram18_ren_1clkdly;
	`ifdef mu_sync_debug
	mu_denom_diff <= mu_denom - last_mu_denom;
	`endif
	end


	// the davg_ram18 will be read 64 times of the same location if only one entry is valid,
	// or 32 times repeatedly if 2 entries are valid, indicated by frame_cnt_reached[7]
	// or 16 times repeatedly if 4 entries are valid, indicated by frame_cnt_reached[8]
	// or 8 times repeatedly if 8 entries are valid,
	//  ....
	// or 1 times repeatedly if 64 entries are valid,
assign davg_ram18_raddr[7:0] = {davg_ram_raddr_cnt[7:0]}
            & frame_cnt_reached[14:7];

	
endmodule
	
