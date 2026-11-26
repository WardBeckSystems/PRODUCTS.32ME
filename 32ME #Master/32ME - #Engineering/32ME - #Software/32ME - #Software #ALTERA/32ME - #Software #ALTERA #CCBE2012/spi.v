//---------------- Xilinx, CTD Systems & Apps  ------------------------
//
//
// FileName: spi.v
//
// Author: Justin Gaither
//
// Begin Date: Fri Nov 12 09:23:19 2004
//
// Description: Serial Peripheral Interface
//
//
//  Disclaimer: LIMITED WARRANTY AND DISCLAMER. These designs are
//              provided to you "as is". Xilinx and its licensors make, and you
//              receive no warranties or conditions, express, implied,
//              statutory or otherwise, and Xilinx specifically disclaims any
//              implied warranties of merchantability, non-infringement, or
//              fitness for a particular purpose. Xilinx does not warrant that
//              the functions contained in these designs will meet your
//              requirements, or that the operation of these designs will be
//              uninterrupted or error free, or that defects in the Designs
//              will be corrected. Furthermore, Xilinx does not warrant or
//              make any representations regarding use or the results of the
//              use of the designs in terms of correctness, accuracy,
//              reliability, or otherwise.
//
//              LIMITATION OF LIABILITY. In no event will Xilinx or its
//              licensors be liable for any loss of data, lost profits, cost
//              or procurement of substitute goods or services, or for any
//              special, incidental, consequential, or indirect damages
//              arising from the use or operation of the designs or
//              accompanying documentation, however caused and on any theory
//              of liability. This limitation will apply even if Xilinx
//              has been advised of the possibility of such damage. This
//              limitation shall apply not-withstanding the failure of the
//              essential purpose of any limited remedies herein.
//
//  Copyright  2002 Xilinx, Inc.
//  All rights reserved
//
//                       Revision History
//-----------------------------------------------------------------
// Date Modified             User Name            Full Name
//        Descrition of Changes
//-----------------------------------------------------------------
// $Log: spi.v,v $
// Revision 1.1  2005/01/19 20:26:49  jgaither
// Initial revision
//
//
//
//-----------------------------------------------------------------
// NOTES:
//-----------------------------------------------------------------
//
//
//-----------------------------------------------------------------
`timescale 1ns/100ps
`ifdef TPDA
`else
 `define TPDB #0.1
 `define TPDA #0.1
`endif

module spi(/*AUTOARG*/
   // Outputs
   SYNC, SDO, SCLK, dout, syn, 
   // Inputs
   clk, data, isync, sclki, clkendac, bitsel
);

input clk;
input [15:0] data;
input   isync;
input   sclki;
input   clkendac;
input [3:0]     bitsel;
output  SYNC;
output  SDO;
output  SCLK;
output  dout,syn;

reg         syn,dout,en,busy;
reg [3:0]   cnt;
reg [15:0]  datav;
reg         clko;
   
//   OBUF sclk_buf (.O(SCLK), .I(clko));
//   OBUF sdo_buf  (.O(SDO),  .I(dout));
//   OBUF sync_buf (.O(SYNC), .I(syn));
assign SCLK  = clko;
assign SDO   = dout;
assign SYNC  = syn;
      
always@(posedge clk) begin
    clko <= `TPDB sclki;
    if(clkendac) begin
        if(!isync)
            datav <= `TPDB data;
        syn <= `TPDB ~isync;
        dout <= `TPDB datav[bitsel];
    end
end
   
   
endmodule // spi

     
