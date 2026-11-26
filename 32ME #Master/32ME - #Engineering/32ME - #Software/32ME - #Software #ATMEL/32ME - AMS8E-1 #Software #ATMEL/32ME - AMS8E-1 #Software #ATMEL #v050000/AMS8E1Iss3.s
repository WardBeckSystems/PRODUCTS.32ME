	.module AMS8E1Iss3.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.c
	.dbfunc e initialization _initialization fV
	.even
_initialization::
	.dbline -1
	.dbline 18
; /******************************************************************************/
; /**  Desc:  Atmega 128 I/O initialization for AMS8E-1 Iss3 board			 **/
; /**   Rev:	Created June 25, 2012 - Peter Lo	  	  	   					 **/
; /**
; /******************************************************************************/
; 
; #include "AMS8E1Iss3.h"
; 
; static void AMS832Or64SelectHigh(void);
; static void AMS832Or64SelectLow(void);
; 
; static unsigned int pthirtyTwoGroupSelect;
; 
; 
; /**************************************************************/
; //call this routine to initialise all peripherals
; void initialization(void)
; {
	.dbline 21
;  //stop errant interrupts until set up
; 
;  CLI(); 	   			  //disable all interrupts
	cli
	.dbline 22
;  XDIV  = 0x00; 			  //xtal divider
	clr R2
	out 0x3c,R2
	.dbline 23
;  XMCRA = 0x00; 			  //external memory
	sts 109,R2
	.dbline 24
;  port_init();
	xcall _port_init
	.dbline 25
;  spi_init();
	xcall _spi_init
	.dbline 26
;  watchdog_init();
	xcall _watchdog_init
	.dbline 27
;  uart0_init();
	xcall _uart0_init
	.dbline 29
;  //uart1_init(); plo removed only used on mlc8
;  AMS8Init32Or64SelectIO(); // initialize group select I/O
	xcall _AMS8Init32Or64SelectIO
	.dbline 30
;  MCUCR = 0x00;
	clr R2
	out 0x35,R2
	.dbline 31
;  MCUCSR = 0x00;	 		  //JTAG enabled
	out 0x34,R2
	.dbline 32
;  EICRA = 0x00; 	 		  //extended ext ints
	sts 106,R2
	.dbline 33
;  EICRB = 0x00; 			  //extended ext ints
	out 0x3a,R2
	.dbline 34
;  EIMSK = 0x00;
	out 0x39,R2
	.dbline 35
;  TIMSK = 0x00; 			  //timer interrupt sources
	out 0x37,R2
	.dbline 36
;  ETIMSK = 0x00; 		  //extended timer interrupt sources
	sts 125,R2
	.dbline 37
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
	.dbline 45
; 
;  //all peripherals are now initialised
; }
; /*********************************************************************/
; // in the data direction registers 1 = output, 0 = input
; 
; void port_init(void)
; {
	.dbline 47
;  //PORTA = 0xFF;
;  DDRA  = 0xE0;
	ldi R24,224
	out 0x1a,R24
	.dbline 48
;  PORTA = 0xEF;
	ldi R24,239
	out 0x1b,R24
	.dbline 52
;  
; //Ali-Rem PORTB = 0xF4;
; //Ali-Rem DDRB  = 0xFB;
;  PORTB = 0xE4; //Ali-Add
	ldi R24,228
	out 0x18,R24
	.dbline 53
;  DDRB  = 0xE3; //Ali-Add
	ldi R24,227
	out 0x17,R24
	.dbline 55
;  
;  PORTC = 0xBF; //m103 output only
	ldi R24,191
	out 0x15,R24
	.dbline 56
;  DDRC  = 0xEF;
	ldi R24,239
	out 0x14,R24
	.dbline 58
;  
;  PORTD = 0xFF;
	ldi R24,255
	out 0x12,R24
	.dbline 59
;  DDRD  = 0xBF;
	ldi R24,191
	out 0x11,R24
	.dbline 61
;  
;  PORTE = 0xAF;
	ldi R24,175
	out 0x3,R24
	.dbline 62
;  DDRE  = 0x47;
	ldi R24,71
	out 0x2,R24
	.dbline 64
;  
;  PORTF = 0xFF;
	ldi R24,255
	sts 98,R24
	.dbline 66
;  //DDRF  = 0xFC;
;  DDRF  = 0xF4;
	ldi R24,244
	sts 97,R24
	.dbline 68
;  
;  PORTG = 0x1B;
	ldi R24,27
	sts 101,R24
	.dbline 69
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
	.dbline 78
;  
;  
;  
; }
; /******************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; void watchdog_init(void)
; {
	.dbline 79
;  WDR(); //this prevents a timout on enabling
	wdr
	.dbline 80
;  WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AMS8Init32Or64SelectIO _AMS8Init32Or64SelectIO fV
	.even
_AMS8Init32Or64SelectIO::
	sbiw R28,6
	.dbline -1
	.dbline 84
; }
; 
; void AMS8Init32Or64SelectIO (void)
; {
	.dbline 85
;  	 atmelIOPortInit (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), &AMS832OR64SELDDR, IOPORTOUT, PULLDOWN);
	clr R2
	clr R3
	std y+5,R3
	std y+4,R2
	ldi R24,1
	ldi R25,0
	std y+3,R25
	std y+2,R24
	ldi R24,52
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 86
; 	 AMS832Or64SelectLow();
	xcall _AMS832Or64SelectLow
	.dbline -2
L4:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e AMS8Check32Or64Select _AMS8Check32Or64Select fV
; thirtyTwoGroupSelect -> R10,R11
	.even
_AMS8Check32Or64Select::
	st -y,R10
	st -y,R11
	movw R10,R16
	.dbline -1
	.dbline 97
; 	 
; }
; //=======================================================//
; //  Name: AMS8Check32Or64Select							 //
; //  Desc: Function checks to see if 32/64 group selector //
; //		  has been toggled.  If so, change of state is	 //
; //		  indicated to fpga. 			   	  		  	 //
; //		  			   									 //
; //=======================================================//
; void AMS8Check32Or64Select (unsigned int thirtyTwoGroupSelect)
; {
	.dbline 98
;  	 if (pthirtyTwoGroupSelect != thirtyTwoGroupSelect)
	lds R2,_pthirtyTwoGroupSelect
	lds R3,_pthirtyTwoGroupSelect+1
	cp R2,R10
	cpc R3,R11
	breq L6
X0:
	.dbline 99
; 	 {
	.dbline 101
; 	 	 
; 	 	 if (thirtyTwoGroupSelect == 0)
	tst R10
	brne L8
	tst R11
	brne L8
X1:
	.dbline 102
; 	 	 {
	.dbline 103
; 	  	  	AMS832Or64SelectLow();
	xcall _AMS832Or64SelectLow
	.dbline 104
; 			NOP();
	nop
	.dbline 105
; 	 	 }
	xjmp L9
L8:
	.dbline 107
; 	 	 else
; 	 	 {
	.dbline 108
; 	  	  	AMS832Or64SelectHigh();
	xcall _AMS832Or64SelectHigh
	.dbline 109
; 			NOP();
	nop
	.dbline 110
; 	 	 }
L9:
	.dbline 111
; 	 }
L6:
	.dbline 113
; 	 
; 	 pthirtyTwoGroupSelect = thirtyTwoGroupSelect;
	sts _pthirtyTwoGroupSelect+1,R11
	sts _pthirtyTwoGroupSelect,R10
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r thirtyTwoGroupSelect 10 i
	.dbend
	.dbfunc s AMS832Or64SelectHigh _AMS832Or64SelectHigh fV
	.even
_AMS832Or64SelectHigh:
	sbiw R28,2
	.dbline -1
	.dbline 117
; }
; 
; static void AMS832Or64SelectHigh(void)
; {
	.dbline 118
;  	  atmelWrite (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), 1);
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,1
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L10:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc s AMS832Or64SelectLow _AMS832Or64SelectLow fV
	.even
_AMS832Or64SelectLow:
	sbiw R28,2
	.dbline -1
	.dbline 122
; }
; 
; static void AMS832Or64SelectLow(void)
; {
	.dbline 123
;  	  atmelWrite (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), 0);
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,1
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.c
_pthirtyTwoGroupSelect:
	.blkb 2
	.dbsym s pthirtyTwoGroupSelect _pthirtyTwoGroupSelect i
; }
; 
; 
