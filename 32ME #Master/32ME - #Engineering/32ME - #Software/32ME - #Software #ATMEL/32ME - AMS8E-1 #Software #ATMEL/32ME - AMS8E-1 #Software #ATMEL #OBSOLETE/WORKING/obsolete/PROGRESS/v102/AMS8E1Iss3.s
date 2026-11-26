	.module AMS8E1Iss3.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\AMS8E1Iss3.c
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 13
; /******************************************************************************/
; /**  Desc:  Atmega 128 I/O initialization for AMS8E-1 Iss3 board			 **/
; /**   Rev:	Created June 25, 2012 - Peter Lo	  	  	   					 **/
; /**
; /******************************************************************************/
; 
; #include "AMS8E1Iss3.h"
; 
; 
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 16
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 17
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 18
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 19
;  port_init();
	xcall _port_init
	.dbline 20
;  spi_init();
	xcall _spi_init
	.dbline 21
;  watchdog_init();
	xcall _watchdog_init
	.dbline 22
;  uart0_init();
	xcall _uart0_init
	.dbline 25
;  //uart1_init(); plo removed only used on mlc8
;  
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 26
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 27
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 28
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 29
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 30
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 31
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 32
;  SEI();   				  //re-enable interrupts
	sei
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 40
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 41
;  PORTA = 0xFF;
	ldi R24,255
	out 0x1b,R24
	.dbline 42
;  DDRA  = 0xF0;
	ldi R24,240
	out 0x1a,R24
	.dbline 46
;  
; //Ali-Rem PORTB = 0xF4;
; //Ali-Rem DDRB  = 0xFB;
;  PORTB = 0xE4; //Ali-Add
	ldi R24,228
	out 0x18,R24
	.dbline 47
;  DDRB  = 0xE3; //Ali-Add
	ldi R24,227
	out 0x17,R24
	.dbline 49
;  
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 50
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 52
;  
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 53
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 55
;  
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 56
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 58
;  
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 60
;  //DDRF  = 0xFC;
;  DDRF  = 0xF4;
	ldi R24,244
	sts 97,R24
	.dbline 62
;  
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 63
;  DDRG  = 0xFD;
	ldi R24,253
	sts 100,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 70
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 71
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 72
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
; }
