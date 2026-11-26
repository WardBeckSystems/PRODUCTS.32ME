/*******************************************************************************
*     This file is owned and controlled by Xilinx and must be used             *
*     solely for design, simulation, implementation and creation of            *
*     design files limited to Xilinx devices or technologies. Use              *
*     with non-Xilinx devices or technologies is expressly prohibited          *
*     and immediately terminates your license.                                 *
*                                                                              *
*     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"            *
*     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR                  *
*     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION          *
*     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION              *
*     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS                *
*     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,                  *
*     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE         *
*     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY                 *
*     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE                  *
*     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR           *
*     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF          *
*     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS          *
*     FOR A PARTICULAR PURPOSE.                                                *
*                                                                              *
*     Xilinx products are not intended for use in life support                 *
*     appliances, devices, or systems. Use in such applications are            *
*     expressly prohibited.                                                    *
*                                                                              *
*     (c) Copyright 1995-2004 Xilinx, Inc.                                     *
*     All rights reserved.                                                     *
*******************************************************************************/
// The synopsys directives "translate_off/translate_on" specified below are
// supported by XST, FPGA Compiler II, Mentor Graphics and Synplicity synthesis
// tools. Ensure they are correct for your synthesis tool(s).

// You must compile the wrapper file mult_one_third.v when simulating
// the core, mult_one_third. When compiling the wrapper file, be sure to
// reference the XilinxCoreLib Verilog simulation library. For detailed
// instructions, please refer to the "CORE Generator Help".

`timescale 1ns/1ps

module mult_one_third(
	clk,
	a,
	q,
	sclr);


input clk;
input [23 : 0] a;
output [25 : 0] q;
input sclr;

// synopsys translate_off

      MULT_GEN_V7_0 #(
		9,	// bram_addr_width
		0,	// c_a_type
		24,	// c_a_width
		3,	// c_baat
		1,	// c_b_constant
		1,	// c_b_type
		"10101010101010101010101",	// c_b_value
		23,	// c_b_width
		0,	// c_enable_rlocs
		0,	// c_has_aclr
		0,	// c_has_a_signed
		0,	// c_has_b
		0,	// c_has_ce
		0,	// c_has_loadb
		0,	// c_has_load_done
		0,	// c_has_nd
		0,	// c_has_o
		1,	// c_has_q
		0,	// c_has_rdy
		0,	// c_has_rfd
		1,	// c_has_sclr
		0,	// c_has_swapb
		"mem",	// c_mem_init_prefix
		0,	// c_mem_type
		2,	// c_mult_type
		1,	// c_output_hold
		26,	// c_out_width
		1,	// c_pipeline
		0,	// c_reg_a_b_inputs
		0,	// c_sqm_type
		1,	// c_stack_adders
		1,	// c_standalone
		1,	// c_sync_enable
		1,	// c_use_luts
		0)	// c_v2_speed
	inst (
		.CLK(clk),
		.A(a),
		.Q(q),
		.SCLR(sclr),
		.B(),
		.O(),
		.A_SIGNED(),
		.LOADB(),
		.LOAD_DONE(),
		.SWAPB(),
		.CE(),
		.ACLR(),
		.RFD(),
		.ND(),
		.RDY());


// synopsys translate_on

endmodule

