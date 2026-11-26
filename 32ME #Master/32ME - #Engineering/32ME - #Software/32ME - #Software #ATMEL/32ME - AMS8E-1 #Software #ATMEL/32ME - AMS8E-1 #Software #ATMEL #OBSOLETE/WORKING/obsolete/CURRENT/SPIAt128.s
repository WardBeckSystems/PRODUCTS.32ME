	.module SPIAt128.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.c
	.dbfunc e spi_init _spi_init fV
	.even
_spi_init::
	.dbline -1
	.dbline 7
; #include "SPIAt128.h"
; 
; /*******************************************************************/
; //SPI initialisation
; // clock rate: 1228799hz
; void spi_init(void)
; {
	.dbline 8
;  SPCR = 0xCC; //setup SPI
	ldi R24,204
	out 0xd,R24
	.dbline 9
;  SPSR = 0x00; //setup SPI
	clr R2
	out 0xe,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_control _SPI_control fV
	.even
_SPI_control::
	.dbline -1
	.dbline 13
; }
; /*****************************************************************/
; void SPI_control(void)
; {
	.dbline 14
;  if (buffer_count >= SPI_BUFFER_CONSTANT){
	lds R24,_buffer_count
	cpi R24,3
	brlo L3
X0:
	.dbline 14
	.dbline 15
;  	SPI_disable1();
	xcall _SPI_disable1
	.dbline 16
; 	}
	xjmp L4
L3:
	.dbline 17
;  else if (loop_counter == LOOP_CONSTANT){
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	cpi R24,144
	ldi R30,1
	cpc R25,R30
	brne L5
X1:
	.dbline 17
	.dbline 18
; 	SPI_enable1();
	xcall _SPI_enable1
	.dbline 19
; 	}
	xjmp L6
L5:
	.dbline 21
;  else
;   	loop_counter++;
	lds R24,_loop_counter
	lds R25,_loop_counter+1
	adiw R24,1
	sts _loop_counter+1,R25
	sts _loop_counter,R24
L6:
L4:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_disable1 _SPI_disable1 fV
	.even
_SPI_disable1::
	.dbline -1
	.dbline 27
; 	
; }
; 
; 	
; void SPI_disable1(void)
; {
	.dbline 28
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 29
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 30
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline 31
;  buffer_count = 0;
	sts _buffer_count,R2
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_enable1 _SPI_enable1 fV
	.even
_SPI_enable1::
	.dbline -1
	.dbline 35
; }
; 
; void SPI_enable1(void)
; {
	.dbline 36
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 37
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline 38
;  loop_counter = 0;
	clr R3
	sts _loop_counter+1,R3
	sts _loop_counter,R2
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_disable _SPI_disable fV
	.even
_SPI_disable::
	.dbline -1
	.dbline 43
; }
; 
; 	
; void SPI_disable(void)
; {
	.dbline 44
;  SPCR &= ~0x80;		  // disable the SPI interrupt
	cbi 0xd,7
	.dbline 45
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SPI_enable _SPI_enable fV
	.even
_SPI_enable::
	.dbline -1
	.dbline 51
;  //loop_counter = 0;
;  //buffer_count = 0;
; }
; 
; void SPI_enable(void)
; {
	.dbline 52
;  SPCR |= 0x80;		 // enable the SPI interrupt
	sbi 0xd,7
	.dbline 53
;  buffer_full = NO;
	clr R2
	sts _buffer_full,R2
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 68
	jmp _spi_stc_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.c
	.dbfunc e spi_stc_isr _spi_stc_isr fV
	.even
_spi_stc_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 59
;  //loop_counter = 0;
; }
; /*****************************************************************/
; #pragma interrupt_handler spi_stc_isr:18
; void spi_stc_isr(void)
; {
	.dbline 63
;  
;  //byte in SPDR has been sent/received
; 
;  if (frame_sync == NO){
	lds R2,_frame_sync
	tst R2
	brne L12
X2:
	.dbline 63
	.dbline 64
;  	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	lds R2,_frame_sync1
	sts _frame_sync2,R2
	.dbline 65
; 	frame_sync1 = SPDR;						//move the new byte to the LSByte
	in R2,0xf
	sts _frame_sync1,R2
	.dbline 67
; 	
; 	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	lds R24,_frame_sync2
	cpi R24,2
	brne L13
X3:
	mov R24,R2
	cpi R24,207
	brne L13
X4:
	.dbline 67
	.dbline 68
; 	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	ldi R24,1
	sts _frame_sync,R24
	.dbline 69
; 	   receive_in = 0;					   //reset index
	clr R2
	sts _receive_in,R2
	.dbline 70
; 	   }
	.dbline 71
; 	 }   
	xjmp L13
L12:
	.dbline 73
;  
;  else if (frame_sync == YES){
	lds R24,_frame_sync
	cpi R24,1
	brne L16
X5:
	.dbline 73
	.dbline 74
;  	if (receive_in < 134){
	lds R24,_receive_in
	cpi R24,134
	brsh L18
X6:
	.dbline 74
	.dbline 75
; 	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	ldi R24,<_SPI_data_buffer
	ldi R25,>_SPI_data_buffer
	lds R30,_receive_in
	clr R31
	add R30,R24
	adc R31,R25
	in R2,0xf
	std z+0,R2
	.dbline 76
; 	   receive_in++;				  			//increment index
	lds R24,_receive_in
	subi R24,255    ; addi 1
	sts _receive_in,R24
	.dbline 77
; 	   }
	xjmp L19
L18:
	.dbline 78
; 	else{
	.dbline 79
; 	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	in R2,0xf
	sts _SPI_data_buffer+135,R2
	.dbline 80
; 	   frame_sync = NO;		  					//look for next frame sync
	clr R2
	sts _frame_sync,R2
	.dbline 81
; 	   buffer_full = YES;						//buffer is full, allow for translation
	ldi R24,1
	sts _buffer_full,R24
	.dbline 82
; 	   }
L19:
	.dbline 83
; 	}
L16:
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	reti
	.dbend
; 
; }
; 
