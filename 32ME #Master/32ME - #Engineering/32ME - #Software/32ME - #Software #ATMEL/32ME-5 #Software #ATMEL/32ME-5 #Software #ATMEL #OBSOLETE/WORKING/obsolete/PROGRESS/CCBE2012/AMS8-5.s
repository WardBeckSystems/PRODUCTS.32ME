	.module AMS8-5.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\PROGRESS\CCBE2012\AMS8-5.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\PROGRESS\CCBE2012\AMS8-5.c
_selectorToggle:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\PROGRESS\CCBE2012\AMS8-5.c
	.dbsym s selectorToggle _selectorToggle i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\PROGRESS\CCBE2012\AMS8-5.c
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 9
; //AMS8-5 for AMS8-1B
; #include "AMS8-5.h"
; //void SHIFT_OUT(unsigned char data_out);
; 
; static unsigned int selectorToggle = 0;  // Global variable
; 
; /*******************************************************************/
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
	.dbfunc e AMS8Init32SelectorIO _AMS8Init32SelectorIO fV
	.even
_AMS8Init32SelectorIO::
	sbiw R28,6
	.dbline -1
	.dbline 39
; }
; 
; /*==================== 33/ 64 SELECTOR RELATED FUNCTIONS ====================**/
; 
; /******************************************************************************/
; /** Desc: Initializes Atega128 IO as output to selector LED's				 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; void AMS8Init32SelectorIO(void)
; {
	.dbline 42
;  	 // initialize port, pins, data direction on atmel
; 	 // 33 - 64 LED indicator
; 	 atmelIOPortInit(&SEL64PORT, BIT(SEL64PIN), &SEL64DDR, IOPORTOUT, PULLDOWN);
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
	ldi R18,2
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelIOPortInit
	.dbline 45
;  	 
; 	 // 1 - 32 LED indicator
; 	 atmelIOPortInit(&SEL32PORT, BIT(SEL32PIN), &SEL32DDR, IOPORTOUT, PULLDOWN);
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
	.dbline 47
; 	 
; 	 AMS832SelectorOn(); // turn on 1-32 Selector LED upon intialization
	xcall _AMS832SelectorOn
	.dbline 48
; 	 AMS864SelectorOff();
	xcall _AMS864SelectorOff
	.dbline -2
L8:
	.dbline 0 ; func end
	adiw R28,6
	ret
	.dbend
	.dbfunc e AMS8ToggleSelector _AMS8ToggleSelector fi
	.even
_AMS8ToggleSelector::
	.dbline -1
	.dbline 64
; 	 
; }
; 
; /******************************************************************************/
; /** Desc: Alternates turning on the 1-32 Selector LED or 33 - 64 LED on 	 **/
; /**		  each time this function is called.  Both selector LED's will never **/
; /**		  be illuminated simultaneously.	   								 **/
; /**
; /** Params: selectorToggle
; /**			- a static global variable used to toggle between 1st selector and 
; 			  2nd selector LED.
; /**
; /**
; /******************************************************************************/
; unsigned int AMS8ToggleSelector(void)
; {
	.dbline 65
;  	  selectorToggle = ~selectorToggle;
	lds R2,_selectorToggle
	lds R3,_selectorToggle+1
	com R2
	com R3
	sts _selectorToggle+1,R3
	sts _selectorToggle,R2
	.dbline 70
; 	//  AMS864SelectorOff();
; 	//  AMS832SelectorOn();
; 	  
; 	   
; 	  if (selectorToggle == 0)
	tst R2
	brne L10
	tst R3
	brne L10
X2:
	.dbline 71
; 	  {
	.dbline 72
; 	   	 AMS864SelectorOff();
	xcall _AMS864SelectorOff
	.dbline 73
; 		 AMS832SelectorOn();
	xcall _AMS832SelectorOn
	.dbline 75
; 		 
; 		 return selectorToggle;
	lds R16,_selectorToggle
	lds R17,_selectorToggle+1
	xjmp L9
L10:
	.dbline 78
; 	  }
; 	  else
; 	  {
	.dbline 79
; 	   	  AMS832SelectorOff();
	xcall _AMS832SelectorOff
	.dbline 80
; 		  AMS864SelectorOn();
	xcall _AMS864SelectorOn
	.dbline 82
; 		  
; 		  return selectorToggle;
	lds R16,_selectorToggle
	lds R17,_selectorToggle+1
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s AMS832SelectorOn _AMS832SelectorOn fV
	.even
_AMS832SelectorOn:
	sbiw R28,2
	.dbline -1
	.dbline 92
; 	  }	  
; }
; 
; /******************************************************************************/
; /** Desc: Turns on 1-32 Selector LED									 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; static void AMS832SelectorOn(void)
; {
	.dbline 93
;  	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 1 );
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
L12:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc s AMS832SelectorOff _AMS832SelectorOff fV
	.even
_AMS832SelectorOff:
	sbiw R28,2
	.dbline -1
	.dbline 102
; }
; 
; /******************************************************************************/
; /** Desc: Turns off 1-32 Selector LED									 	 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; static void AMS832SelectorOff(void)
; {
	.dbline 103
;  	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 0 );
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
L13:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc s AMS864SelectorOn _AMS864SelectorOn fV
	.even
_AMS864SelectorOn:
	sbiw R28,2
	.dbline -1
	.dbline 112
; }
; 
; /******************************************************************************/
; /** Desc: Turns on 33-64 Selector LED									 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; static void AMS864SelectorOn(void)
; {
	.dbline 113
;  	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 1 );
	ldi R24,1
	ldi R25,0
	std y+1,R25
	std y+0,R24
	ldi R18,2
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L14:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
	.dbfunc s AMS864SelectorOff _AMS864SelectorOff fV
	.even
_AMS864SelectorOff:
	sbiw R28,2
	.dbline -1
	.dbline 117
; }
; 
; static void AMS864SelectorOff(void)
; {
	.dbline 118
;  	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 0 );
	clr R2
	clr R3
	std y+1,R3
	std y+0,R2
	ldi R18,2
	ldi R19,0
	ldi R16,53
	ldi R17,0
	xcall _atmelWrite
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbend
; }
; 
; /**======================END OF SELECTOR FUNCTIONS ===========================**/
; 
; 
; 
; 
