	.module SIEMENS8-3.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\SIEMENS8-3.c
	.dbfunc e SIEMENS8_lcd_initialization _SIEMENS8_lcd_initialization fV
	.even
_SIEMENS8_lcd_initialization::
	.dbline -1
	.dbline 15
; #include "common.h"
; #include "SIEMENS83.h"
; 
; 
; void SIEMENS8_lcd_initialization(void);
; void SIEMENS8_lcd_display(char *data1);
; void SIEMENS8_lcd_display2(char *data1);
; //void SIEMENS8_lcd_display3(char *data1);
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
; 
; unsigned char DataSort(unsigned char jumbled_data);
; 
; /****************************************************************/
; void SIEMENS8_lcd_initialization(void)
; {
	.dbline 16
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 18
; 	 
; 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	.dbline 22
; 	 //NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
; 	 //NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
; 	 
; 	 NOT_SIEMENS_RESET;	// RESET is high					  
	cbi 0x12,6
	.dbline 24
; 	 
; 	 wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 26
; 	 
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 28
; 	 
; 	 SIEMENS_CHIPENABLE1;		// CE is low
	sbi 0x3,5
	.dbline 32
; 	 //SIEMENS_CHIPENABLE2;		// CE is low
; 	 //SIEMENS_CHIPENABLE3;		// CE is low
; 	 
; 	 SIEMENS_FLASH;		// FL is high					  
	sbi 0x12,7
	.dbline 34
; 	 
;  	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	.dbline 38
; 	 //NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
; 	 //NOT_SIEMENS_CHIPENABLE3;	// CE is high
; 	 					  
; 	 PORTG |= 0x10;		// A4 is high					  
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 39
; 	 PORTG &= ~0x08;	// A3 is low					  
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 41
; 	 
; 	 PORTC = 0x00;			// Control word
	clr R2
	out 0x15,R2
	.dbline 43
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 44
; 	 NOP();
	nop
	.dbline 45
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline 47
; 
;  	 SIEMENS_CHIPENABLE1;		// CE is low
	sbi 0x3,5
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SIEMENS8_lcd_display _SIEMENS8_lcd_display fV
; address_counter1 -> R10
;          data1 -> R20,R21
	.even
_SIEMENS8_lcd_display::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 57
; 	 //SIEMENS_CHIPENABLE2;		// CE is low
; //	 SIEMENS_CHIPENABLE3;		// CE is low
; 	 
; }
; 
; /****************************************************************/
; /*	This is the section for the SIEMENS display subroutines  */
; /****************************************************************/
; void SIEMENS8_lcd_display(char *data1)
; {
	.dbline 58
;  unsigned char address_counter1=0;
	clr R10
	.dbline 61
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	xjmp L4
L3:
	.dbline 63
; 	 
; 	 while (*data1) {
	.dbline 64
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 65
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 66
; 		 address_counter1++;
	inc R10
	.dbline 67
; 		 }
L4:
	.dbline 63
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L3
X0:
	.dbline 69
; 	
; 	 SIEMENS_CHIPENABLE1;		// CE is low					  
	sbi 0x3,5
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_display2 _SIEMENS8_lcd_display2 fV
; address_counter1 -> R10
;          data1 -> R20,R21
	.even
_SIEMENS8_lcd_display2::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 74
; 
; }
; /*********************************************************/
; void SIEMENS8_lcd_display2(char *data1)
; {
	.dbline 75
;  unsigned char address_counter1=0;
	clr R10
	.dbline 78
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	cbi 0x3,4
	xjmp L8
L7:
	.dbline 80
; 	 
; 	 while (*data1) {
	.dbline 81
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 82
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 83
; 		 address_counter1++;
	inc R10
	.dbline 84
; 		 }
L8:
	.dbline 80
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L7
X1:
	.dbline 86
; 	
; 	 SIEMENS_CHIPENABLE2;		// CE is low					  
	sbi 0x3,4
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_write_data _SIEMENS8_lcd_write_data fV
; address_counter -> R20
;           data -> R10
	.even
_SIEMENS8_lcd_write_data::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	.dbline -1
	.dbline 108
; 
; }
; /*********************************************************
; void SIEMENS8_lcd_display3(char *data1)
; {
;  unsigned char address_counter1=0;
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
; 	 
; 	 while (*data1) {
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
; 		 data1++;
; 		 address_counter1++;
; 		 }
; 	
; 	 SIEMENS_CHIPENABLE3;		// CE is low					  
; 
; }	 
; /***************************************************************/
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
; {
	.dbline 109
;  	 data = DataSort(data);
	mov R16,R10
	xcall _DataSort
	mov R10,R16
	.dbline 111
; 	 //PORTG = address_counter | DISPLAY_MASK; //RAM address
; 	 RAM_ADDRESS_PORT = address_counter | DISPLAY_MASK; // RAM ADDRESS
	mov R24,R20
	ori R24,248
	out 0x15,R24
	.dbline 113
; 	 	 
; 	 DATA_PORT = data;		// DATA word
	out 0x15,R16
	.dbline 117
; 	 //DATA_PORT_LSB = DATA_PORT_LSB | (data & 0x1F);		// DATA word
; 	 //DATA_PORT_MSB = DATA_PORT_MSB | (data & 0xE0);
; 	 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 118
; 	 NOP();
	nop
	.dbline 119
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r address_counter 20 c
	.dbsym r data 10 c
	.dbend
	.dbfunc e DataSort _DataSort fc
;    sorted_data -> R20
;   jumbled_data -> R16
	.even
_DataSort::
	st -y,R20
	.dbline -1
	.dbline 124
; 	 
; }
; /***************************************************************/
; unsigned char DataSort(unsigned char jumbled_data)
; {
	.dbline 125
;  unsigned char sorted_data = 0;
	.dbline 127
;  
;  sorted_data = jumbled_data & 0x5F;
	mov R20,R16
	andi R20,95
	.dbline 129
;  
;  if ((jumbled_data & BIT7) != 0)
	sbrs R16,7
	rjmp L12
X2:
	.dbline 130
;  	sorted_data |= BIT5;
	ori R20,32
L12:
	.dbline 131
;  if ((jumbled_data & BIT5) != 0)
	sbrs R16,5
	rjmp L14
X3:
	.dbline 132
;  	sorted_data |= BIT7;
	ori R20,128
L14:
	.dbline 134
; 
;  return sorted_data;
	mov R16,R20
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r sorted_data 20 c
	.dbsym r jumbled_data 16 c
	.dbend
; }
; /***************************************************************
; void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
; {
;  SIEMENS_RESET;			// RESET HIGH
;  SIEMENS_FLASH;			// FLASH HIGH
;  NOT_SIEMENS_CHIPENABLE; // CE is low
;  
;  PORTG = 0x00;		    // A4=0, A3=0					  
;  
;  PORTC = udc_number;	// SELECT UDC-X
;  
;  NOT_SIEMENS_WRITE;		// WR is low					  
;  NOP();
;  SIEMENS_WRITE;			// WR is high					  
; 
;  SIEMENS_CHIPENABLE;	// CE is high
;  
;  SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
; }
; /*****************************************************************
; void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
; {
;  unsigned char i = 0;
;  
;  while (i < 7){
;  	   SIEMENS_RESET;			// RESET HIGH
;  	   SIEMENS_FLASH;			// FLASH HIGH
;  	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
;  
;  	   PORTG = 0x08 + i;		   // A4=0, A3=1
; 	   
;  	   PORTC = udc_row_data;	   // SELECT UDC-1
;  
;  	   NOT_SIEMENS_WRITE;		   // WR is low					  
;  	   NOP();
;  	   SIEMENS_WRITE;			   // WR is high					  
; 
;  	   SIEMENS_CHIPENABLE;		   // CE is high
; 	   i++;
; 	   }
; }
; 
; /*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/
; 
