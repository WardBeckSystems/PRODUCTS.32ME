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
//     i2s_rx_phy
//  This module samples the asynchronous I2S input, retrieves the data serially and store them
//  into dual-port-ram.
//-------------------------------------------------------------------------------------

`timescale 1ps/1ps

module i2s_rx_phy (
	input reset, 
	input clk_src,
	input i2s_sdata,
	input i2s_early_ws,	// early word select, low for left channel
	input i2s_sclk, 	// sample data and ws at rising edge of this clock
	output reg sdata_samp,
	output reg sdata_samp_valid,	//synchronize with sdata_samp
	output reg [4:0] serial_bit_addr,
	output reg wsel,		// word select aligned with MSB data, sync with sdata_samp_valid
	output reg i2s_good,
	output reg EofCh
);

reg 	samp_i_sdata;
reg		samp_sdata;
reg 	samp_ie_ws;
reg 	samp_e_ws;
reg 	samp_i_sclk;
reg 	samp_sclk;
reg 	e_wsel;
reg 	sclk_pulse;
reg [5:0] sclks_per_subch;
reg i2s_ok;

always @ (posedge clk_src or posedge reset)
if (reset) 
	begin
	sdata_samp <= 1'b0;
	sdata_samp_valid <= 1'b0;
	serial_bit_addr <= 5'h0;
	EofCh <= 1'b0;
	wsel <= 1'b0;
	i2s_ok <= 1'b0;
	samp_i_sdata <= 1'b0;
	samp_sdata <= 1'b0;
	samp_ie_ws <= 1'b0;
	samp_e_ws <= 1'b0;
	samp_i_sclk <= 1'b0;
	samp_sclk <= 1'b0;
	//samp_sclk_1clkdly <= 1'b0;
	sclk_pulse <=1'b0;
	e_wsel <= 1'b0;
	sclks_per_subch <= 6'h0;
	end
else begin
	// synchronize data with 2 stages of flip-flop, as inputs can be totally asynchronous.
	samp_i_sdata <= i2s_sdata;
	samp_sdata <= samp_i_sdata;
	samp_ie_ws <= i2s_early_ws;
	samp_e_ws <= samp_ie_ws;
	samp_i_sclk <= i2s_sclk;
	samp_sclk <= samp_i_sclk;
	//samp_sclk_1clkdly <= samp_sclk;
	
	// sample sdata at rising edge of sclk
	sclk_pulse <= (samp_i_sclk ^ samp_sclk) & samp_i_sclk;  // 1-18-08, for 192khz
	if (sclk_pulse)
		begin
		sdata_samp <= samp_sdata;
		e_wsel <= samp_e_ws;
		wsel <= e_wsel;
		if (e_wsel != wsel)
			begin
			// reset addr for MSB
			serial_bit_addr <= 5'h1f;
			//check if L/R channel has same number of clocks
			if (sclks_per_subch != ~serial_bit_addr)
				i2s_ok<=1'b0;
				else
				i2s_ok <= 1'b1;
			// record clks_per_subch for next comparision
			sclks_per_subch <= ~serial_bit_addr;
			end
//		else	// commented on 5/18/10.
//			serial_bit_addr <= serial_bit_addr - 1'b1;
//		end	
		// Also check if i2s_early_ws is toggling, suggested by Gerald.  5/18/10
		  else if (serial_bit_addr != 5'h00)
				serial_bit_addr <= serial_bit_addr - 1'b1;
		  else
			i2s_ok <= 1'b0;
		  end   

	
	// EofCh is moved a couple bit time ahead to allow higher jitter
	// 5/17/05
		if ((serial_bit_addr == 5'h04)&& sclk_pulse && e_wsel)
			// end of L/R channel
			EofCh <= 1'b1;
			else EofCh <=1'b0;
	
	sdata_samp_valid <= sclk_pulse;

	end //always

reg [7:0] sclk_inactive_cnt;
always @ (posedge clk_src or posedge reset)
if (reset) 
	begin
	i2s_good <= 1'b0;
	sclk_inactive_cnt <= 'h0;
	end
	else begin
	// synchronize i2s_good to beginning of a cycle	
	if (sclk_pulse)
		sclk_inactive_cnt <= 'h0;
		else if (sclk_inactive_cnt[7]==0)
			sclk_inactive_cnt <= sclk_inactive_cnt +1'b1;
			
	if (i2s_ok && (sclk_inactive_cnt[7]==0))
	   i2s_good <=1'b1;
	   else 
	      i2s_good <= 1'b0;	
	end

endmodule