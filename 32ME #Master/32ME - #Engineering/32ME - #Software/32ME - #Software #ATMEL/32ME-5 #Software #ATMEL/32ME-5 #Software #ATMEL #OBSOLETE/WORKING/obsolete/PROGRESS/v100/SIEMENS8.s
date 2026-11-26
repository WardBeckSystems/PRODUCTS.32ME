	.module SIEMENS8.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS8.c
	.dbfunc e SIEMENS8_lcd_initialization _SIEMENS8_lcd_initialization fV
	.even
_SIEMENS8_lcd_initialization::
	.dbline -1
	.dbline 35
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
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
; 
; void SIEMENS8_lcd_initialization(void);
; void SIEMENS8_lcd_display(char *data1);
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
; void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
; void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
; 
; // from common.c
; 
; extern void wait_ms(int time);
; 
; /****************************************************************/
; void SIEMENS8_lcd_initialization(void)
; {
	.dbline 36
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 37
; 	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	cbi 0x3,5
	.dbline 38
; 	 NOT_SIEMENS_RESET;	// RESET is high					  
	cbi 0x12,6
	.dbline 40
; 	 
; 	 wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 42
; 	 
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 43
; 	 SIEMENS_CHIPENABLE;		// CE is low
	sbi 0x3,5
	.dbline 45
; 	 
; 	 SIEMENS_FLASH;		// FL is high					  
	sbi 0x12,7
	.dbline 47
; 	 
;  	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	cbi 0x3,5
	.dbline 48
; 	 PORTG |= 0x10;		// A4 is high					  
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 49
; 	 PORTG &= ~0x08;	// A3 is low					  
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 51
; 	 
; 	 PORTC = 0x00;			// Control word
	clr R2
	out 0x15,R2
	.dbline 53
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 54
; 	 NOP();
	nop
	.dbline 55
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline 57
; 
;  	 SIEMENS_CHIPENABLE;		// CE is low
	sbi 0x3,5
	.dbline 59
; 	 
; 	 SIEMENS8_UDC_CREATOR(1, UDC1);	// create character for UDC1
	ldi R18,16
	ldi R16,1
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 60
; 	 SIEMENS8_UDC_CREATOR(2, UDC2);	// create character for UDC2
	ldi R18,24
	ldi R16,2
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 61
; 	 SIEMENS8_UDC_CREATOR(3, UDC3);	// create character for UDC3
	ldi R18,28
	ldi R16,3
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 62
; 	 SIEMENS8_UDC_CREATOR(4, UDC4);	// create character for UDC4
	ldi R18,30
	ldi R16,4
	xcall _SIEMENS8_UDC_CREATOR
	.dbline 63
; 	 SIEMENS8_UDC_CREATOR(5, UDC5);	// create character for UDC5
	ldi R18,31
	ldi R16,5
	xcall _SIEMENS8_UDC_CREATOR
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
	.dbline 70
; 	 					  
; }
; /****************************************************************/
; /*	This is the section for the SIEMENS display subroutines  */
; /****************************************************************/
; void SIEMENS8_lcd_display(char *data1)
; {
	.dbline 71
;  unsigned char address_counter1=0;
	clr R10
	.dbline 74
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE;	// CE is high					  
	cbi 0x3,5
	xjmp L4
L3:
	.dbline 76
; 	 
; 	 while (*data1) {
	.dbline 77
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 78
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 79
; 		 address_counter1++;
	inc R10
	.dbline 80
; 		 }
L4:
	.dbline 76
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L3
X0:
	.dbline 82
; 	
; 	 SIEMENS_CHIPENABLE;		// CE is low					  
	sbi 0x3,5
	.dbline -2
L2:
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
	.dbline 88
; 
; }
; 	 
; /***************************************************************/
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
; {
	.dbline 91
;  	 
; 	 //PORTG = DISPLAY_MASK; 
; 	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	mov R24,R18
	ori R24,248
	sts 101,R24
	.dbline 93
; 	 
; 	 PORTC = data;		// DATA word
	out 0x15,R16
	.dbline 95
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 96
; 	 NOP();
	nop
	.dbline 97
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline -2
L6:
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
	.dbline 103
; 
;  	 
; }
; /***************************************************************/
; void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
; {
	.dbline 104
;  SIEMENS_RESET;			// RESET HIGH
	sbi 0x12,6
	.dbline 105
;  SIEMENS_FLASH;			// FLASH HIGH
	sbi 0x12,7
	.dbline 106
;  NOT_SIEMENS_CHIPENABLE; // CE is low
	cbi 0x3,5
	.dbline 108
;  
;  PORTG = 0x00;		    // A4=0, A3=0					  
	clr R2
	sts 101,R2
	.dbline 110
;  
;  PORTC = udc_number;	// SELECT UDC-X
	out 0x15,R12
	.dbline 112
;  
;  NOT_SIEMENS_WRITE;		// WR is low					  
	cbi 0x3,6
	.dbline 113
;  NOP();
	nop
	.dbline 114
;  SIEMENS_WRITE;			// WR is high					  
	sbi 0x3,6
	.dbline 116
; 
;  SIEMENS_CHIPENABLE;	// CE is high
	sbi 0x3,5
	.dbline 118
;  
;  SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
	mov R16,R10
	xcall _SIEMENS8_ROW_CREATOR
	.dbline -2
L7:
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
	.dbline 122
; }
; /*****************************************************************/
; void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
; {
	.dbline 123
;  unsigned char i = 0;
	clr R20
	xjmp L10
L9:
	.dbline 125
;  
;  while (i < 7){
	.dbline 126
;  	   SIEMENS_RESET;			// RESET HIGH
	sbi 0x12,6
	.dbline 127
;  	   SIEMENS_FLASH;			// FLASH HIGH
	sbi 0x12,7
	.dbline 128
;  	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
	cbi 0x3,5
	.dbline 130
;  
;  	   PORTG = 0x08 + i;		   // A4=0, A3=1
	mov R24,R20
	subi R24,248    ; addi 8
	sts 101,R24
	.dbline 132
; 	   
;  	   PORTC = udc_row_data;	   // SELECT UDC-1
	out 0x15,R16
	.dbline 134
;  
;  	   NOT_SIEMENS_WRITE;		   // WR is low					  
	cbi 0x3,6
	.dbline 135
;  	   NOP();
	nop
	.dbline 136
;  	   SIEMENS_WRITE;			   // WR is high					  
	sbi 0x3,6
	.dbline 138
; 
;  	   SIEMENS_CHIPENABLE;		   // CE is high
	sbi 0x3,5
	.dbline 139
; 	   i++;
	inc R20
	.dbline 140
; 	   }
L10:
	.dbline 125
	cpi R20,7
	brlo L9
X1:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r udc_row_data 16 c
	.dbend
; }
; 
; /*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/
; 
