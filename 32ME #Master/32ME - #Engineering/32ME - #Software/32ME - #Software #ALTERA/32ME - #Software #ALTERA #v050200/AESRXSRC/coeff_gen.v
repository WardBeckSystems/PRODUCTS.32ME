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
//        coeff_gen
//
// This module generates the coefficients of the 63-tap filter by evaluating
// the polynomial with Mu.  Coefficients are rounded finally.
// By running the clk at 98Mhz or 128 times the channel-pair multiplexing rate (96K * 8), 
// we have 128 clocks to calculate all 63 or more coefficients. 
// Both operation are put together as they can share the same multiplier, 
// and both operation has to be finished within 128 clocks or 1 ch pair time slot
// This module uses 4 36x36 multiplier
//--------------------------------------------------------------------------------------------------
`timescale 1ps/1ps
`define poly_order_8 1   // Quartus can inherited this from parent, but not modelsim

// altera message_off 10274
module coeff_gen #(
	parameter coeff_width=28,
	parameter mu_width = 26
	)
	(
	input clk,
	input reset,
	input ch_en_mpx,
	input so_ch_pair_period_fast,
	input ready_4farrow_mpx,
	input [1:0]filter_map_mpx,
	input [6:0]fir_taps_num_mpx,
	input [7:0] clk_cnt,
  	input unsigned [mu_width-1:0] operand_mu_ef,
  	input unsigned [mu_width-1:0] operand_mu_cd,
  	input unsigned [mu_width-1:0] operand_mu_ab,
	`ifdef poly_order_8
  	input unsigned [mu_width-1:0] operand_mu_gh,
	output reg [3:0] mu_raddr_gh,
	`endif
	output reg [3:0] mu_raddr_ef,
	output reg [3:0] mu_raddr_cd,
	output reg [3:0] mu_raddr_ab,
	output align_signal,
	output signed [coeff_width+2:0] fir_coeffs
	);

localparam megacore_36x36_and_98Mhz = 0;  // do not set to 1, the megacore mac is bulky and slow
			// The my_poly_mac_s27_s28 is smaller and faster.  This is because the megacore
			// one must require the full bitwidth (instead of MSBs) to accumulate
reg [1:0]latched_filter_map_mpx;
reg [1:0]latched2_filter_map_mpx;
wire signed [coeff_width-1:0] operand_signed_ab, operand_signed_cd, operand_signed_ef;
wire signed [coeff_width-1:0] operand_signed_gh;
reg [5:0] polyrom_addr;   // maximum 64 taps coeffs
reg polyrom_addr_bdf;	// Select coeff B or D - upper section of ROM
wire accum_sload;
reg  align_pulse_end;
reg [10:0] align_pulse;	// modified Jan08
//reg [5:1] reverse;
reg [7:1] reverse;	// modified Jan08
//wire signed [coeff_width-1:0] poly_44k_romout_ab, poly_44k_romout_cd, poly_44k_romout_ef ;	
wire signed [coeff_width-1:0] poly_48k_romout_ab, poly_48k_romout_cd, poly_48k_romout_ef ;	
wire signed [coeff_width-1:0] poly_48k_romout_gh;

wire signed [coeff_width + mu_width : 0] 		// use 55 bits 
		mac_result_ab, mac_result_cd, mac_result_ef, mac_result_gh;

wire signed [coeff_width+5:0] partial_coeff;

wire signed [coeff_width-1:0] poly_const_romout;
reg [6:0] polyrom_cnst0_addr;
reg signed [coeff_width+5:0] fir_coeffs_out;

localparam RAM_LAT = 2;		
//localparam MAC_LAT = megacore_36x36_and_98Mhz ? 3 : 5;	// with Olivier's old my_poly_mac_s26_s24
localparam MAC_LAT = megacore_36x36_and_98Mhz ? 3 : 4;	// with Colman's my_poly_mac_s27_s28

localparam PARTIAL_LAT = 1;
	
assign align_signal = align_pulse [RAM_LAT + MAC_LAT-1]&& 
						(ready_4farrow_mpx ||reverse[5]); //mask align_signal when ch is not ready.


always @ (posedge clk or posedge reset)
if (reset)
	begin
	align_pulse_end <= 1'b0;
	align_pulse<= 'h0;
	end
else begin
	// Initial setup for every session
	if ( ch_en_mpx && (so_ch_pair_period_fast || (~align_pulse_end && ready_4farrow_mpx)) && (clk_cnt < fir_taps_num_mpx*2) && (clk_cnt[0]==0))
		begin
		align_pulse_end <= 1'b0;
		align_pulse[0] <= 1'b1;
		end
		else if ((clk_cnt >= fir_taps_num_mpx*2) )
			begin
			align_pulse_end <= 1'b1;
			align_pulse[0]<= 1'b0;
			end
		else
			align_pulse[0]<= 1'b0;
			
	latched_filter_map_mpx <= filter_map_mpx;	//unnecessary
	//if (align_pulse[8] && ~align_pulse[10])	// for poly coeff i address
	if (align_pulse[RAM_LAT + MAC_LAT] && ~align_pulse[RAM_LAT+MAC_LAT+2])	// for poly coeff i address
		latched2_filter_map_mpx <= filter_map_mpx;
	
	
	align_pulse[10:1] <= align_pulse[9:0];
	polyrom_addr_bdf <= ~align_pulse[0];   // 0 for a,c,e, 1 for b,d,f
	reverse[7:2] <= reverse[6:1];

	if (so_ch_pair_period_fast)		// for debug only
	//if (so_ch_pair_period_fast && ch_en_mpx)
			begin  // initialize addr
			polyrom_addr[5:0]<= 6'h3f;	// so that the next increment is 0
			`ifdef poly_order_8
			mu_raddr_gh[3:0] <= 4'h1;
			mu_raddr_ef[3:0] <= 4'h3;
			mu_raddr_cd[3:0] <= 4'h5;
			mu_raddr_ab[3:0] <= 4'h7;
			`else
			mu_raddr_ef[3:0] <= 4'h1;
			mu_raddr_cd[3:0] <= 4'h3;
			mu_raddr_ab[3:0] <= 4'h5;
			`endif
			reverse[1] <= 'h0;
			end
		else 	// processing, propagation of control signals
			begin
				`ifdef poly_order_8
				mu_raddr_gh[0] <= align_pulse[0];   // 0 for f (mu) , 1 for e (mu^2)
				`endif
				mu_raddr_ef[0] <= align_pulse[0];   // 0 for f (mu) , 1 for e (mu^2)
				mu_raddr_cd[0] <= align_pulse[0];
				mu_raddr_ab[0] <= align_pulse[0];
				
				if (clk_cnt > fir_taps_num_mpx && align_pulse[0])
					// using the symmetric property of the filter and polynomial
					// The first polynomial is the mirror image of the last polynomial
					// Poly_last(mu) == poly_first(1-mu)
					begin
						polyrom_addr <= polyrom_addr - 1'b1;
						`ifdef poly_order_8
						mu_raddr_gh[3] <= 1'b1;
						`endif
						mu_raddr_ef[3] <= 1'b1;
						mu_raddr_cd[3] <= 1'b1;
						mu_raddr_ab[3] <= 1'b1;
						reverse[1] <= 1'b1;
					end
					else if (align_pulse[0])
						// increment once for every two clocks
						polyrom_addr <= polyrom_addr +1'b1;
					else polyrom_addr <= polyrom_addr;  //modelsim bug??
			end
	
	end  //reset

// polycoeff for filter with 96khz and 48Khz sampling rate and 22/20khz Fpass
// both filters share the m4ks
polycoeff_48k_96k_m4k_ab	polycoeff_48k_96k_ab (
	.clken ( (latched_filter_map_mpx[1]==1'b1) /* && ready_4farrow_mpx */ ),
	.address ( {latched_filter_map_mpx[0],polyrom_addr_bdf, polyrom_addr[4:0]} ),
	.clock ( clk ),
	.q ( poly_48k_romout_ab )
	);
polycoeff_48k_96k_m4k_cd	polycoeff_48k_96k_cd (
	.clken ( (latched_filter_map_mpx[1]==1'b1) /* && ready_4farrow_mpx */ ),
	.address ( {latched_filter_map_mpx[0],polyrom_addr_bdf,polyrom_addr[4:0]} ),
	.clock ( clk ),
	.q ( poly_48k_romout_cd )
	);
polycoeff_48k_96k_m4k_ef	polycoeff_48k_96k_ef (
	.clken ( (latched_filter_map_mpx[1]==1'b1) /* && ready_4farrow_mpx */ ),
	.address ( {latched_filter_map_mpx[0],polyrom_addr_bdf,polyrom_addr[4:0]} ),
	.clock ( clk ),
	.q ( poly_48k_romout_ef )
	);

`ifdef poly_order_8
//wire signed [coeff_width-1:0] poly_48k_romout_gh;
polycoeff_48k_96k_m4k_gh	polycoeff_48k_96k_gh (
	.clken ( (latched_filter_map_mpx[1]==1'b1) /* && ready_4farrow_mpx */ ),
	.address ( {latched_filter_map_mpx[0],polyrom_addr_bdf,polyrom_addr[4:0]} ),
	.clock ( clk ),
	.q ( poly_48k_romout_gh )
	);
`endif
/*
// polycoeff for filter with 111 tap 44.1k sampling rate and 20khz cutoff
polycoeff_44k_m4k_ab	polycoeff_44k_ab (
	.enable ( (latched_filter_map_mpx[1]==1'b0) ),
	.address ( {polyrom_addr_bdf,polyrom_addr[5:0]} ),
	.clock ( clk ),
	.q ( poly_44k_romout_ab )
	);
polycoeff_44k_m4k_cd	polycoeff_44k_cd (
	.enable ( (latched_filter_map_mpx[1]==1'b0) ),
	.address ( {polyrom_addr_bdf,polyrom_addr[5:0]} ),
	.clock ( clk ),
	.q ( poly_44k_romout_cd )
	);
polycoeff_44k_m4k_ef	polycoeff_44k_ef (
	.enable ( (latched_filter_map_mpx[1]==1'b0) ),
	.address ( {polyrom_addr_bdf,polyrom_addr[5:0]} ),
	.clock ( clk ),
	.q ( poly_44k_romout_ef )
	);
*/
	
// Multiplex ROM output
/*	
assign operand_signed_ef = (latched_filter_map_mpx[1]== 1'b0) ? poly_44k_romout_ef :
								poly_48k_romout_ef;
assign operand_signed_cd = (latched_filter_map_mpx[1]== 1'b0) ? poly_44k_romout_cd :
								poly_48k_romout_cd;
assign operand_signed_ab = (latched_filter_map_mpx[1]== 1'b0) ? poly_44k_romout_ab :
								poly_48k_romout_ab;
*/
// No need of multiplexing if only filter 2 or 3 is used
assign operand_signed_ef = poly_48k_romout_ef;
assign operand_signed_cd = poly_48k_romout_cd;
assign operand_signed_ab = poly_48k_romout_ab;

assign accum_sload = align_pulse[RAM_LAT+1];		

`ifdef poly_order_8
assign operand_signed_gh = poly_48k_romout_gh;
//wire signed [coeff_width + mu_width : mu_width-4] mac_result_gh;

generate if (megacore_36x36_and_98Mhz == 1)
	  poly_mac_s27_s28	polycoeff_mac_gh (	// becomes S27 * S28
		.dataa ( {1'b0,operand_mu_gh[mu_width-1:0]} ),	// add a leading 0 forunsigned to signed
		.datab ( operand_signed_gh ),	//signed for polycoeff, 
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (1'b1),
		.result ( mac_result_gh[coeff_width+mu_width:0] )	//Note that it is coeff_width * (mu_width+1)
		);
else
	//my_poly_mac_s26_s24	polycoeff_mac_gh (		// becomes S27 * S28
	my_poly_mac_s27_s28	polycoeff_mac_gh (		// output is upper 33 bits
		.dataa ( {1'b0,operand_mu_gh[mu_width-1:0]} ),	// add a leading 0 forunsigned to signed
		.datab ( operand_signed_gh ),	//signed for polycoeff, 
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (1'b1),
		.result ( mac_result_gh[coeff_width+mu_width:mu_width-4] )
		);
endgenerate
`endif

generate if (megacore_36x36_and_98Mhz == 1)
	poly_mac_s27_s28	polycoeff_mac_ef (
		.dataa ( {1'b0,operand_mu_ef[mu_width-1:0]} ),	//unsigned to signed
		.datab ( operand_signed_ef ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (1'b1),
		.result ( mac_result_ef[coeff_width+mu_width:0] )
		);
else		
	//my_poly_mac_s26_s24	polycoeff_mac_ef (
	my_poly_mac_s27_s28	polycoeff_mac_ef (
		.dataa ( {1'b0,operand_mu_ef[mu_width-1:0]} ),	//unsigned to signed
		.datab ( operand_signed_ef ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (1'b1),
		.result ( mac_result_ef[coeff_width+mu_width:mu_width-4] )
		);
endgenerate
		
generate if (megacore_36x36_and_98Mhz == 1)
	poly_mac_s27_s28	polycoeff_mac_cd (
		.dataa ( {1'b0,operand_mu_cd[mu_width-1:0]} ),	//unsigned 
		.datab ( operand_signed_cd ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (align_pulse[2] || align_pulse[3] || align_pulse[8] || align_pulse[9] ),
		.result ( mac_result_cd[coeff_width+mu_width:0] )
		);
else		
	//my_poly_mac_s26_s24	polycoeff_mac_cd (
	my_poly_mac_s27_s28	polycoeff_mac_cd (
		.dataa ( {1'b0,operand_mu_cd[mu_width-1:0]} ),	//unsigned 
		.datab ( operand_signed_cd ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (align_pulse[2] || align_pulse[3] || align_pulse[8] || align_pulse[9] ),
		.result ( mac_result_cd[coeff_width+mu_width:mu_width-4] )
		);
endgenerate
	
generate if (megacore_36x36_and_98Mhz == 1)
	poly_mac_s27_s28	polycoeff_mac_ab (
		.dataa ( {1'b0,operand_mu_ab[mu_width-1:0]} ),	//unsigned, mu_width = 24 bit
		.datab ( operand_signed_ab ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (align_pulse[2] || align_pulse[3] || align_pulse[8] || align_pulse[9] ),
		.result ( mac_result_ab[coeff_width+mu_width:0] )
		);
else			
	//my_poly_mac_s26_s24	polycoeff_mac_ab (
	my_poly_mac_s27_s28	polycoeff_mac_ab (
		.dataa ( {1'b0,operand_mu_ab[mu_width-1:0]} ),	//unsigned, mu_width = 24 bit
		.datab ( operand_signed_ab ),	//signed for polycoeff, unsigned for mu calculation
		.accum_sload ( accum_sload ),
		.clock0 ( clk ),
		.ena0 (align_pulse[2] || align_pulse[3] || align_pulse[8] || align_pulse[9] ),
		.result ( mac_result_ab[coeff_width+mu_width:mu_width-4] )
		);
endgenerate	


`ifdef poly_order_8
add4	partial_coeff_add (   //32 bits input and 34 bits output
	.clken ( align_pulse[RAM_LAT+MAC_LAT+2] ),
	.clock ( clk ),
	.data3x ( mac_result_gh[coeff_width+mu_width-1 : mu_width-4] ),
	.data2x ( mac_result_ef[coeff_width+mu_width-1 : mu_width-4] ),
	.data1x ( mac_result_cd[coeff_width+mu_width-1 : mu_width-4] ),
	.data0x ( mac_result_ab[coeff_width+mu_width-1 : mu_width-4] ),
	.result ( partial_coeff[2+coeff_width+4-1  : 0] )
	);
`else
add3	partial_coeff_add (   //27 bits input and 29 bits output
	.clken ( align_pulse[RAM_LAT+MAC_LAT+2] ),
	.clock ( clk ),
	.data2x ( mac_result_ab[coeff_width+mu_width-1 : mu_width-3] ),
	.data1x ( mac_result_cd[coeff_width+mu_width-1 : mu_width-3] ),
	.data0x ( mac_result_ef[coeff_width+mu_width-1 : mu_width-3] ),
	.result ( partial_coeff[2+coeff_width+4-1 : 0] )
	);
`endif

//----------------------------------------------------------------------------
// Step 3.
// For 6th order polynomial, Read Polynomial term G from M4k and add to partial_coeff
// For 8th order polynomial, Read Polynomial term I from M4k and add to partial_coeff
wire [6:0] polyrom_const_addr;
// This m4k contains coeff G for all 3 filters
`ifdef poly_order_8
polycoeff_48k_96k_m4k_i	polycoeff_48k_96k_i (
`else	
polycoeff_combined_g_m4k	polycoeff_g (
`endif
	.address ( polyrom_const_addr ),
	.clock ( clk ),
	//.enable ( ready_4farrow_mpx),
	.clken ( 1'b1),
	.q ( poly_const_romout )
	);

assign polyrom_const_addr[6] = latched2_filter_map_mpx[1];
assign polyrom_const_addr[5] = latched2_filter_map_mpx[1]? latched2_filter_map_mpx[0]
                           : polyrom_cnst0_addr[5];
assign polyrom_const_addr[4:0] = polyrom_cnst0_addr[4:0];

always @ (posedge clk )
if (align_pulse[MAC_LAT] && ~align_pulse[MAC_LAT+2]) 
	polyrom_cnst0_addr <= 6'h3f;
else begin
	 //lower 128 entries is for 44khz, next 64 for 48khz, last 64 entries for 96khz if applicable
	//polyrom_cnst0_addr[7] <= latched_filter_map_mpx[1]; 
	if (~reverse[RAM_LAT+MAC_LAT] && align_pulse[RAM_LAT+MAC_LAT] )
			polyrom_cnst0_addr[5:0] <= polyrom_cnst0_addr[5:0] + 1'b1 ;
		else if ( reverse[RAM_LAT+MAC_LAT] && align_pulse[RAM_LAT+MAC_LAT] )
			polyrom_cnst0_addr[5:0] <= polyrom_cnst0_addr[5:0] - 1'b1 ;
			
	if ( align_pulse[RAM_LAT+MAC_LAT+1+RAM_LAT])
		   fir_coeffs_out[1+coeff_width+3-1:0] <= {partial_coeff[1+coeff_width+4-1:1]} +
				 {poly_const_romout[coeff_width-1],poly_const_romout[coeff_width-1:0],
					3'b001};//1'b1 is added for rounding of fir coeffs out, v6.1b5
	end

assign fir_coeffs[1+coeff_width+2-1:0]= fir_coeffs_out[1+coeff_width+3-1:1];   // multiply by 4


endmodule
			
	