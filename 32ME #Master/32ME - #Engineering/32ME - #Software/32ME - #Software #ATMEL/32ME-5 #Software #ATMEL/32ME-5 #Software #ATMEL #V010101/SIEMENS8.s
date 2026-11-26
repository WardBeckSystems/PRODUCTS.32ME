	.module SIEMENS8.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\SIEMENS8.c
	.dbfunc s wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 39
; #include "SIEMENS83.H"
; /*
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; */
; /*
; #define DISPLAY_MASK		 0xF8
; 
; #define SIEMENS_FLASH				PORTD |= 0x80
; #define SIEMENS_RESET				PORTD |= 0x40
; #define SIEMENS_WRITE				PORTE |= 0x40
; #define SIEMENS_CHIPENABLE			PORTE |= 0x20
; #define SIEMENS_READ				PORTE |= 0x80
; #define NOT_SIEMENS_WRITE			PORTE &= ~0x40
; #define NOT_SIEMENS_RESET			PORTD &= ~0x40
; #define NOT_SIEMENS_FLASH			PORTD &= ~0x80
; #define NOT_SIEMENS_CHIPENABLE		PORTE &= ~0x20
; 
; #define UDC1						0x10
; #define UDC2						0x18
; #define UDC3						0x1C
; #define UDC4						0x1E
; #define UDC5						0x1F
; */
; 
; //void SIEMENS8_lcd_initialization(void);
; //void SIEMENS8_lcd_display(char *data1);
; //void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
; //void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
; //void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
; 
; // from common.c
; 
; //extern void wait_ms(int time);
; static void wait_ms(int time);
; 
; static void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 42
; 	int i;
; 	
; 	while(time){
	.dbline 43
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 44
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 43
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 43
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 46
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 47
; 			  }
L3:
	.dbline 42
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e SIEMENS8_lcd_initialization _SIEMENS8_lcd_initialization fV
	.even
_SIEMENS8_lcd_initialization::
	.dbline -1
	.dbline 53
; 			  
; }	
; 
; /****************************************************************/
; void SIEMENS8_lcd_initialization(void)
; {
	.dbline 54
; 	SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 55
; 	 SIEMENS_CHIPENABLE;	// CE is high		
	lds R24,98
	ori R24,1
	sts 98,R24
	.dbline 56
; 	 SIEMENS_WRITE;		// ~WR IS HIGH
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 57
; 	 SIEMENS_READ;			// ~RD IS HIGH		
	sbi 0x3,7
	.dbline 58
; 	 SIEMENS_FLASH;		// FL IS HIGH	  
	sbi 0x12,7
	.dbline 59
; 	 NOT_SIEMENS_RESET;	// RESET is LOW					  
	cbi 0x12,6
	.dbline 61
; 	 
; 	 wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 63
; 	 
; 	 SIEMENS_RESET;		// RESET is HIGH	
	sbi 0x12,6
	.dbline 65
; 	 
; 	 wait_ms(1);		  
	ldi R16,1
	ldi R17,0
	xcall _wait_ms
	.dbline 67
; 	 
;  	 NOT_SIEMENS_CHIPENABLE;	// CE is LOW
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline 68
; 	 PORTG |= 0x10;		// A4 is high					  
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 69
; 	 PORTG &= ~0x08;	// A3 is low					  
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 71
; 	 
; 	 PORTC = 0x00;			// Control word
	clr R2
	out 0x15,R2
	.dbline 73
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	lds R24,98
	andi R24,253
	sts 98,R24
	.dbline 74
; 	 NOP();
	nop
	.dbline 75
; 	 SIEMENS_WRITE;		// WR is high					  
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 77
; 
;  	 SIEMENS_CHIPENABLE;		// CE is low
	lds R24,98
	ori R24,1
	sts 98,R24
	.dbline 79
; 	 
; 	 SIEMENS8_UDC_CREATOR(1, UDC1);	// create character for UDC1
	ldi R18,16
	ldi R16,1
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 80
; 	 SIEMENS8_UDC_CREATOR(2, UDC2);	// create character for UDC2
	ldi R18,24
	ldi R16,2
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 81
; 	 SIEMENS8_UDC_CREATOR(3, UDC3);	// create character for UDC3
	ldi R18,28
	ldi R16,3
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 82
; 	 SIEMENS8_UDC_CREATOR(4, UDC4);	// create character for UDC4
	ldi R18,30
	ldi R16,4
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 83
; 	 SIEMENS8_UDC_CREATOR(5, UDC5);	// create character for UDC5
	ldi R18,31
	ldi R16,5
	xcall _SIEMENS8_UDC_CREATOR
	.dbline -2
L9:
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
	.dbline 90
; 	 					  
; }
; /****************************************************************/
; /*	This is the section for the SIEMENS display subroutines  */
; /****************************************************************/
; void SIEMENS8_lcd_display(char *data1)
; {
	.dbline 91
;  unsigned char address_counter1=0;
	clr R10
	.dbline 94
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	lds R24,98
	andi R24,254
	sts 98,R24
	xjmp L12
L11:
	.dbline 96
; 	 
; 	 while (*data1) {
	.dbline 97
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 98
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 99
; 		 address_counter1++;
	inc R10
	.dbline 100
; 		 }
L12:
	.dbline 96
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L11
X2:
	.dbline 102
; 	
; 	 SIEMENS_CHIPENABLE;		// CE is low					  
	lds R24,98
	ori R24,1
	sts 98,R24
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_write_data _SIEMENS8_lcd_write_data fV
; address_counter -> R18
;           data -> R16
	.even
_SIEMENS8_lcd_write_data::
	.dbline -1
	.dbline 108
; 
; }
; 	 
; /***************************************************************/
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
; {
	.dbline 111
;  	 
; 	 //PORTG = DISPLAY_MASK; 
; 	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	mov R24,R18
	ori R24,248
	sts 101,R24
	.dbline 113
; 	 
; 	 PORTC = data;		// DATA word
	out 0x15,R16
	.dbline 115
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	lds R24,98
	andi R24,253
	sts 98,R24
	.dbline 116
; 	 NOP();
	nop
	.dbline 117
; 	 SIEMENS_WRITE;		// WR is high					  
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r address_counter 18 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e SIEMENS8_UDC_CREATOR _SIEMENS8_UDC_CREATOR fV
;        udc_row -> R10
;     udc_number -> R12
	.even
_SIEMENS8_UDC_CREATOR::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 123
; 
;  	 
; }
; /***************************************************************/
; void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
; {
	.dbline 124
;  SIEMENS_RESET;			// RESET HIGH
	sbi 0x12,6
	.dbline 125
;  SIEMENS_FLASH;			// FLASH HIGH
	sbi 0x12,7
	.dbline 126
;  NOT_SIEMENS_CHIPENABLE; // CE is low
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline 128
;  
;  PORTG = 0x00;		    // A4=0, A3=0					  
	clr R2
	sts 101,R2
	.dbline 130
;  
;  PORTC = udc_number;	// SELECT UDC-X
	out 0x15,R12
	.dbline 132
;  
;  NOT_SIEMENS_WRITE;		// WR is low					  
	lds R24,98
	andi R24,253
	sts 98,R24
	.dbline 133
;  NOP();
	nop
	.dbline 134
;  SIEMENS_WRITE;			// WR is high					  
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 136
; 
;  SIEMENS_CHIPENABLE;	// CE is high
	lds R24,98
	ori R24,1
	sts 98,R24
	.dbline 138
;  
;  SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
	mov R16,R10
	xcall _SIEMENS8_ROW_CREATOR
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r udc_row 10 c
	.dbsym r udc_number 12 c
	.dbend
	.dbfunc e SIEMENS8_ROW_CREATOR _SIEMENS8_ROW_CREATOR fV
;              i -> R20
;   udc_row_data -> R16
	.even
_SIEMENS8_ROW_CREATOR::
	st -y,R20
	.dbline -1
	.dbline 142
; }
; /*****************************************************************/
; void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
; {
	.dbline 143
;  unsigned char i = 0;
	clr R20
	xjmp L18
L17:
	.dbline 145
;  
;  while (i < 7){
	.dbline 146
;  	   SIEMENS_RESET;			// RESET HIGH
	sbi 0x12,6
	.dbline 147
;  	   SIEMENS_FLASH;			// FLASH HIGH
	sbi 0x12,7
	.dbline 148
;  	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
	lds R24,98
	andi R24,254
	sts 98,R24
	.dbline 150
;  
;  	   PORTG = 0x08 + i;		   // A4=0, A3=1
	mov R24,R20
	subi R24,248    ; addi 8
	sts 101,R24
	.dbline 152
; 	   
;  	   PORTC = udc_row_data;	   // SELECT UDC-1
	out 0x15,R16
	.dbline 154
;  
;  	   NOT_SIEMENS_WRITE;		   // WR is low					  
	lds R24,98
	andi R24,253
	sts 98,R24
	.dbline 155
;  	   NOP();
	nop
	.dbline 156
;  	   SIEMENS_WRITE;			   // WR is high					  
	lds R24,98
	ori R24,2
	sts 98,R24
	.dbline 158
; 
;  	   SIEMENS_CHIPENABLE;		   // CE is high
	lds R24,98
	ori R24,1
	sts 98,R24
	.dbline 159
; 	   i++;
	inc R20
	.dbline 160
; 	   }
L18:
	.dbline 145
	cpi R20,7
	brlo L17
X3:
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r udc_row_data 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\SIEMENS8.c
_time:
	.blkb 1
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; }
; 
; /*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/
; 
