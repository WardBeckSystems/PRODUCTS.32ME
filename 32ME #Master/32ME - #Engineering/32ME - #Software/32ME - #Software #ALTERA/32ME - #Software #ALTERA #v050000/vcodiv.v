//---------------- Xilinx, CTD Systems & Apps  ------------------------
//
//
// FileName: vcodiv.v
//
// Author: Justin Gaither
//
// Begin Date: Tue Nov  9 10:04:11 2004
//
// Description: Divides the clock from vco and generates pulses and bitsel to
//   SPI interface
//
//
//                       Revision History
//-----------------------------------------------------------------
// Date Modified             User Name            Full Name
//        Descrition of Changes
//-----------------------------------------------------------------
// $Log: vcodiv.v,v $
// Revision 1.3  2005/02/02 22:58:31  jgaither
// fixed bug in vco divider
//
// Revision 1.2  2005/01/31 22:10:57  jgaither
// added clk divider to pd
//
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

module vcodiv(/*AUTOARG*/
   // Outputs
   clkendac, rstcnt, bitsel, sync, sclk, pdclk, 
   // Inputs
   clk, divcnt, vcodiv
);
input           clk;
input   [7:0]   divcnt;
input   [3:0]   vcodiv;
output          clkendac;
output          rstcnt;
output  [3:0]   bitsel;
output          sync;
output          sclk;
output          pdclk;

reg     [3:0]   bitsel;
reg             rstcnt;
wire            clkendac;
reg     [7:0]   cnt;
reg     [3:0]   vcnt;
reg             sync;

initial 
begin
    cnt = 1;
    vcnt = 1;
    bitsel = 4'hf;
    sync = 0;
    rstcnt = 0;
end

always @ (posedge clk) 
begin
    vcnt <= `TPDB (vcnt < vcodiv) ? vcnt + 1 : 4'h1;
    cnt <= `TPDB (cnt < divcnt) ? cnt + 1 : 8'h01;
    if(clkendac & bitsel == 4'h3) 
        rstcnt <= `TPDB 1;
    else // single clk pulse
        rstcnt <= `TPDB 0;
  
    if (clkendac) 
    begin
        if(bitsel == 4'h0) begin
        bitsel <= `TPDB 4'hf;
        sync <= `TPDB 0;
    end
    else if(sync)
        bitsel <= `TPDB bitsel - 1;
    else 
        sync <= `TPDB 1;
    end
end
  
assign clkendac = (cnt == divcnt);
assign sclk = (cnt <= {1'b0,divcnt[7:1]});
assign pdclk = (vcnt <= {1'b0,vcodiv[3:1]});

endmodule 
