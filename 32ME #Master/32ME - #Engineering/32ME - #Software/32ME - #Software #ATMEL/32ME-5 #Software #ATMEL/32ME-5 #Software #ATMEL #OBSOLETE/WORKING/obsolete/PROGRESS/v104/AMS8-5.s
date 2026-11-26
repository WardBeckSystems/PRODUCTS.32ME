	.module AMS8-5.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\AMS8-5.c
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 8
; //AMS8-5 for AMS8-1B
; #include "common.h"
; #include "AMS8-5.h"
; //void SHIFT_OUT(unsigned char data_out);
; 
; /********************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 11
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0x1b,2
	.dbline 12
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,0
	.dbline 14
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L5
L2:
	.dbline 15
;  {
	.dbline 16
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L6
X0:
	.dbline 17
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,1
	xjmp L7
L6:
	.dbline 19
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,1
L7:
	.dbline 21
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 23
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0x1b,0
	.dbline 24
;   SHIFT_CLOCK_LOW;
	cbi 0x1b,0
	.dbline 25
;   }
L3:
	.dbline 14
	inc R20
L5:
	.dbline 14
	cpi R20,8
	brlo L2
X1:
	.dbline 27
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
