//
//
//     simple SPI register interfaceinterface
//     CPOl = 1  
//     CPHA = 1
//		Description;  First bit recieved is the rw bit
//								rw = 1 : atmel requests data from FPGA
//								rw = 0 : atmel writes data to FPGA

module spicontrol(
	   //global
	   input  wire       sclk,    // serial clock rising edge
	   input  wire       sdin,    // serial input data mosi
	   input  wire       cs,      // chip select
	   input  wire       reset_n, // active low reset
	   output reg        sdout,   // serial data output to micro 
	   
	   
		input reg	[15:0]	madiChanActive,
		output reg rw_out,
		output reg [7:0] address_out
		
		
	   
	   );
   
   
   // registers general
   
   reg [7:0] 	  shift_in;  //Data from micro
   reg [7:0] 	  shift_out; //Data to micro
   reg [3:0] 	  cnt;       // count 8 bits
   reg 		  	  rw;        // read 1   write 0
   reg 		  	  da;        // data 1   address 0		   
   reg [6:0] 	  address;   // address
   reg 		  	  ack;       // ack anck error		   
   reg           fpga_sdout;
   
	reg [15:0]	madiChanActivex;
	reg [7:0] test;
   
	assign madiChanActivex[15:0] = madiChanActive[15:0];  
	assign sdout = (cs & fpga_sdout);
	assign rw_out = rw;
	assign address_out = address;
   
   always @(posedge sclk or negedge reset_n) begin  // all logic scynchronized to clk
      if (reset_n == 0) begin                      // except or reset_n
			//reset state
	
			
	 
			rw        <= 1'b0;
			da        <= 1'b0;
			address   <= 7'h00;
			ack       <= 1'b0;

			cnt       <= 4'h0;
	 
	 
      end 
		else begin
		// out of reset ( mission mode)
	 
			if (cs == 1'b1) begin
	        
				if (cnt[3:0] == 4'b0000) begin
					rw <= sdin;
					cnt[3:0] <= cnt [3:0] + 1;   
				end 
				else if (cnt[3:0] == 4'b0111) begin
					address[6:0]   <= {shift_in[5:0],sdin};
					cnt[3:0] <= cnt [3:0] + 1;
				
					//------------- READ BEGINS ---------------//
					if (rw == 1'b1) begin  // read
						case ( {shift_in[5:0],sdin} )
							7'h00: shift_out[7:0] <= madiChanActivex[7:0];
							7'h01: shift_out[7:0] <= madiChanActivex[15:8];
							//7'h02: shift_out[7:0] <= scratch1[7:0];   
					
						endcase //
					end // if (rw == 1'b1)
				end else  // if (cnt[3:0] == 4'b0111)
	  

				if (cnt[3:0] == 4'b1111) begin
					cnt[3:0] <= 4'b0000;
					
					// ------------- WRITE BEGINS ------------//
					if (rw == 1'b0) begin // write
						case (address)
							7'h02: test[7:0]     <= {shift_in[6:0],sdin} ;
							
		    
						endcase // case(address)
					end // if (rw == 1'b0)
					
					else if (rw == 1'b1) begin
						fpga_sdout          <= shift_out[7];
					end
	       
				end // if (cnt[3:0] == 4'b1111)
	    
	    
				else begin
					shift_in[0]    <= sdin;
					shift_in[7:1]  <= shift_in[6:0];
					fpga_sdout     <= shift_out[7];
					shift_out[7:1] <= shift_out[6:0];
					shift_out[0]   <= 1'b0;
					cnt[3:0] <= cnt[3:0] + 1;
				end // else: !if(rw == 1'b0)
	    
			end // if (cs == 1'b1)
		
			else if (cs == 1'b0) begin
				cnt[3:0] <= 4'h0;
	   
	    
			end // else: !if(cs)
		end // else: !if(reset_n == 0)
	end // always @ (posedge sclk or negedge reset_n)		  
endmodule // spi

	 

 	    