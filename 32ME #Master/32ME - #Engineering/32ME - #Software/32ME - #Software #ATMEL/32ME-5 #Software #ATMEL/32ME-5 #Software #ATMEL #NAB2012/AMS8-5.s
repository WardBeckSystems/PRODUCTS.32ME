	.module AMS8-5.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.c
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 9
; //AMS8-5 for AMS8-1B
; 
; #include "common.h"
; 
; void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 12
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0x1b,2
	.dbline 13
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,0
	.dbline 15
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L5
L2:
	.dbline 16
;  {
	.dbline 17
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L6
X0:
	.dbline 18
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,1
	xjmp L7
L6:
	.dbline 20
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,1
L7:
	.dbline 22
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 24
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0x1b,0
	.dbline 25
;   SHIFT_CLOCK_LOW;
	cbi 0x1b,0
	.dbline 26
;   }
L3:
	.dbline 15
	inc R20
L5:
	.dbline 15
	cpi R20,8
	brlo L2
X1:
	.dbline 28
;   
;   SHIFT_STROBE_HIGH;
	sbi 0x1b,2
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
; }
; 
