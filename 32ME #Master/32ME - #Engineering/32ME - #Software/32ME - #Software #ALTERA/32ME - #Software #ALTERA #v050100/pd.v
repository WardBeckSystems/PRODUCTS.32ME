//---------------- Xilinx, CTD Systems & Apps  ------------------------
//
//
// FileName: pd.v
//
// Author: Justin Gaither
//
// Begin Date: Thu Dec 23 15:15:40 2004
//
// Description: Sampling Bang-Bang Phase detector
//
//
//
//                       Revision History
//-----------------------------------------------------------------
// Date Modified             User Name            Full Name
//        Descrition of Changes
//-----------------------------------------------------------------
// $Log: pd.v,v $
// Revision 1.1  2005/01/31 22:10:57  jgaither
// Initial revision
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

module pd (/*AUTOARG*/
   // Outputs
   data, phase_error, 
   // Inputs
   refsig, rstcnt, vcoclk, reset
);

input           refsig;
input           rstcnt;
input           vcoclk;
output          data;
output  [8:0]   phase_error;
input           reset;

reg             a,b,t,ta;
reg             up, down;
wire            data;
reg     [8:0]   phase_error;
reg     [15:0]  upcnt,dncnt;
wire    [15:0]  new_pe;

initial 
begin
    upcnt = 0;
    dncnt = 0;
    phase_error = 0;
end

assign data =  a;


//-----------------------------------------------------------------
// Standard Bang-Bang Phase Detector
//-----------------------------------------------------------------

always @(negedge vcoclk or posedge reset)
    if(reset) 
        ta <= `TPDB 0;
    else 
        ta <= `TPDB refsig;

always@(posedge vcoclk or posedge reset)
    if(reset) begin
        a <= `TPDB 0;
        b <= `TPDB 0;
        t <= `TPDB 0;
    end
    else 
    begin
        b <= `TPDB refsig;
        a <= `TPDB b;
        t <= `TPDB ta;
    end

//-----------------------------------------------------------------
// Decode phase detector outputs
//-----------------------------------------------------------------

always @ (a or b or t)
    case({a,t,b})
        3'b000 :begin // no trans
                    up = 0;
                    down = 0;
                end
        3'b001 :begin // too fast
                    up = 0;
                    down = 1;
                end
        3'b010 :begin // invalid
                    up = 1;
                    down = 1;
                    //$display("Error in PFD %b %b %b %t",a,t,b,$time);
                end
        3'b011 :begin // too slow
                    up = 1;
                    down = 0;
                end
        3'b100 :begin // too slow
                    up = 1;
                    down = 0;
                end
        3'b101 :begin // invalid
                    up = 1;
                    down = 1;
                    //$display("Error in PFD %b %b %b %t",a,t,b,$time);
                end
        3'b110 :begin // too fast
                    up = 0;
                    down = 1;
                end
        3'b111 :begin // no trans
                    up = 0;
                    down = 0;
                end
    endcase // case(a,t,b)


//-----------------------------------------------------------------
// Up and Down Counters
//-----------------------------------------------------------------

always @ (posedge vcoclk) 
begin
    if(rstcnt) 
    begin
        upcnt <= `TPDB 16'h0000;
        dncnt <= `TPDB 16'h0000;
        phase_error  <= `TPDB {new_pe[15],new_pe[7:0]};
    end
    else if(up & !down)
        upcnt <= `TPDB upcnt + 1;
    else if(down & !up)
        dncnt <= `TPDB dncnt + 1;
end

assign new_pe = upcnt - dncnt;

endmodule // pd
