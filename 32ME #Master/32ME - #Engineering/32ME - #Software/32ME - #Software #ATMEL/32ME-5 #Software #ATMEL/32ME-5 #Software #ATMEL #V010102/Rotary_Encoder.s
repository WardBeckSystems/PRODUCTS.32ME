	.module Rotary_Encoder.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Rotary_Encoder.c
	.dbfunc e append_status_bit _append_status_bit fc
;           data -> R10
;         status -> R14,R15
;   bit_location -> R12,R13
	.even
_append_status_bit::
	xcall push_xgset00FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+6
	.dbline -1
	.dbline 16
; 
; unsigned char append_status_bit(int bit_position, unsigned int status, unsigned char data); 
; 
; 
; 
; /***********************************************************************/	  
; /* Desc: Function sets the specified bit location as 1 or zero		   */
; /* Vars:  int bit_location : specified bit position 0 - 7 	  		   */
; /* 		  int status: value 0 or 1	   	   			  	  	  		   */
; /*		  unsigned char data : the byte of data to be set and returned */
; /*		  		   			   	   		   		   	  	  	  		   */
; /*																	   */
; /***********************************************************************/
; 
; unsigned char append_status_bit(int bit_location, unsigned int status, unsigned char data)
; {
	.dbline 17
; 	 if (status == 0)
	tst R14
	brne L2
	tst R15
	brne L2
X0:
	.dbline 18
; 	 {
	.dbline 19
; 	  	data &= ~(1<<bit_location);  // append 1 to bit_location
	ldi R16,1
	ldi R17,0
	movw R18,R12
	xcall lsl16
	movw R2,R16
	com R2
	com R3
	mov R4,R10
	clr R5
	and R4,R2
	and R5,R3
	mov R10,R4
	.dbline 20
; 	 }
	xjmp L3
L2:
	.dbline 22
; 	 else
; 	 {
	.dbline 23
; 	     data |= (1<<bit_location); // append 0 to bit location "bit_location"
	ldi R16,1
	ldi R17,0
	movw R18,R12
	xcall lsl16
	mov R2,R10
	clr R3
	or R2,R16
	or R3,R17
	mov R10,R2
	.dbline 25
; 	 
; 	 }
L3:
	.dbline 26
; 	 return data;
	mov R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r data 10 c
	.dbsym r status 14 i
	.dbsym r bit_location 12 I
	.dbend
; }
; 
