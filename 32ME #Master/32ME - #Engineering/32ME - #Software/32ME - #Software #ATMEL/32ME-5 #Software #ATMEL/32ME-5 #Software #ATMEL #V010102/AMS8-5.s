	.module AMS8-5.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c
_selectorToggle:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c
	.dbsym s selectorToggle _selectorToggle i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c
	.dbfunc e SHIFT_OUT _SHIFT_OUT fV
;              i -> R20
;       data_out -> R16
	.even
_SHIFT_OUT::
	st -y,R20
	.dbline -1
	.dbline 23
; //AMS8-5 for AMS8-1B
; #include "AMS8-5.h"
; //void SHIFT_OUT(unsigned char data_out);
; 
; extern unsigned char thirtyTwoMEAudioStatus;// = 0;
; 
; extern char Volume[];// = {chV, chO, chL, chU, chM, chE, SPACE, SPACE, NULL};
; extern char PairSel[];// = {chP, cha, chi, chr, SPACE, chS, che, chl, NULL};
; extern char Sel3264[];// = {NO3, NO2, SPACE, chO, chR, SPACE, NO6, NO4, NULL};
; extern char sampleRateScreen[];// = {chS, chR, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
; 
; extern char line4[];// =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
; extern char line5[];// = {SPACE, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
; extern unsigned char pairSelect;
; 
; 
; 
; 
; static unsigned int selectorToggle = 0;  // Global variable
; 
; /*******************************************************************/
; void SHIFT_OUT(unsigned char data_out)
; {
	.dbline 26
;  unsigned char i;
;  
;  SHIFT_STROBE_LOW;
	cbi 0x1b,2
	.dbline 27
;  SHIFT_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x1b,0
	.dbline 29
;  
;  for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
	clr R20
	xjmp L5
L2:
	.dbline 30
;  {
	.dbline 31
;   if ((data_out & BIT7) == 0)
	sbrc R16,7
	rjmp L6
X0:
	.dbline 32
;   	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
	cbi 0x1b,1
	xjmp L7
L6:
	.dbline 34
;   else
;   	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
	sbi 0x1b,1
L7:
	.dbline 36
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 38
; 
;   SHIFT_CLOCK_HIGH;
	sbi 0x1b,0
	.dbline 39
;   SHIFT_CLOCK_LOW;
	cbi 0x1b,0
	.dbline 40
;   }
L3:
	.dbline 29
	inc R20
L5:
	.dbline 29
	cpi R20,8
	brlo L2
X1:
	.dbline 42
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
	.dbfunc e ams8FunctionalStateMachine _ams8FunctionalStateMachine fV
; encoderActionx -> R0
	.even
_ams8FunctionalStateMachine::
	.dbline 0 ; func end
	ret
	.dbsym l encoderActionx 0 c
	.dbend
	.dbfunc e ams8ToggleBit _ams8ToggleBit fc
;           bitx -> R1
;          bytex -> R0
	.even
_ams8ToggleBit::
	.dbline 0 ; func end
	ret
	.dbsym l bitx 2 c
	.dbsym l bytex 0 c
	.dbend
	.dbfunc e AMS8Init32SelectorIO _AMS8Init32SelectorIO fV
	.even
_AMS8Init32SelectorIO::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e AMS8ToggleSelector _AMS8ToggleSelector fi
	.even
_AMS8ToggleSelector::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s AMS832SelectorOn _AMS832SelectorOn fV
	.even
_AMS832SelectorOn:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s AMS832SelectorOff _AMS832SelectorOff fV
	.even
_AMS832SelectorOff:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s AMS864SelectorOn _AMS864SelectorOn fV
	.even
_AMS864SelectorOn:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s AMS864SelectorOff _AMS864SelectorOff fV
	.even
_AMS864SelectorOff:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c
_time:
	.blkb 1
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; }
; 
; /*==================== FUNCTION BASED ON STATE ================================*/
; /*******************************************************************************/
; /* Name ams8FunctionalStateMachine 
; /* Global Variables: unsigned int rotaryEncoder_currentstate
; /* Desc : 
; /* 
; /*
; /*
; /******************************************************************************/
; void ams8FunctionalStateMachine(unsigned char encoderActionx)
; {
;  	 switch (rotaryEncoder_currentstate)
; 	 {
; 	  		case ROTARYENCODER_VOLUME_STATE:
; 				 
; 				 screen = SETUP_SCREEN;
; 				 setup = VOLUME_SETUP_SCREEN;
; 				 communication_mode = SETUP_SCREEN;
; 				 screen_display = VOLUME_SCREEN;
; 				 if (encoderActionx == UP)
; 				 {
; 	   	  	   	  	if (volume_setup_level >= Volume_Max)
; 	   	  	      	   volume_setup_level = Volume_Max;	// reset
; 	   	  	   		else
; 	   	  	 	  	   volume_setup_level++;	//
; 		  		 }
; 	        	 else if (encoderActionx == DOWN)
; 				 {
; 		  	   	  	if (volume_setup_level <= Volume_Min)
; 		   	      	   volume_setup_level = Volume_Min; // reset
; 		  	  	    else
; 		  	 	  	   volume_setup_level--; 	 //
; 		  		 }
; 				 PROCESS_VOLUME_INFORMATION(volume_setup_level);
; 				 SIEMENS8_lcd_display(line5);
; 				 			
; 			break;
; 			
; 			case ROTARYENCODER_PAIRSELECTOR_STATE:
; 				 
; 				 screen_display = VOLUME_SCREEN;
; 				 SIEMENS8_lcd_display(PairSel);
; 			
; 				 if (encoderActionx == UP)
; 				 { 
; 			   	   	if ((0x7F & pairSelect) == PAIR_SELECT_MAX)
; 			   	   	{
; 			       	   pairSelect = pairSelect - PAIR_SELECT_MAX;
; 			   	   	}
; 			   	   	else   
; 			   	   	{   
; 				   	   pairSelect = pairSelect + 2;
; 				   	}
; 				   
; 				 }  
; 				 
; 				 else if (encoder_action2 == DOWN)
; 		 		 {
; 				  	 if ((0x7F & pairSelect) == PAIR_SELECT_MIN)
; 			   		 {
; 			      	  	pairSelect = pairSelect + PAIR_SELECT_MAX;
; 				  
; 			   	  	 }
; 			   		 else
; 			   		 {   
; 			      	 	 pairSelect = pairSelect - 2;
; 				 
;                	  	 }
; 				 
; 				 
; 				 }
; 				 else
; 				 {
; 				  	 NOP(); //do nothing
; 				 }
; 				 break;
; 			
; 			case ROTARYENCODER_GROUPSELECTOR_STATE:
; 			
; 				 thirtyTwoMEAudioStatus = 0;
; 				 screen_display = VOLUME_SCREEN;
; 				 
; 				 ams8ToggleBit(thirtyTwoMEAudioStatus, GROUPSELREGBIT);
; 				 
; 				 SIEMENS8_lcd_display(Sel3264);
; 				
; 				// PROCESS_VOLUME_INFORMATION(volume, pushbuttonCounter);
; 			
; 			break;
; 			
; 			case ROTARYENCODER_SAMPLERATESELECTOR_STATE:
; 				 
; 				 screen_display = VOLUME_SCREEN;
; 				 SIEMENS8_lcd_display(sampleRateScreen);
; 			
; 				// PROCESS_VOLUME_INFORMATION(volume, pushbuttonCounter);
; 			
; 			break;
; 			
; 			default: // back to ROTARYENCODER_VOLUME_STATE
; 			
; 			break;
; 				
; 	 }
; 	 
; 	 encoder_action2 = 0;
; 	 
; }
; 
; unsigned char ams8ToggleBit(unsigned char bytex, unsigned char bitx)
; {
;  	unsigned char tempByte;
; 	
; 	// toggle neccessary bits
; 	tempByte = bytex;
; 	tempByte = ~tempByte;
; 	tempByte &= (tempByte & bitx);
; 	
; 	// append to original byte
; 	bytex &= ~bitx;
; 	bytex |= tempByte;
; 	
; 	return bytex;
; }
; 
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
;  	 // initialize port, pins, data direction on atmel
; 	 // 33 - 64 LED indicator
; 	 atmelIOPortInit(&SEL64PORT, BIT(SEL64PIN), &SEL64DDR, IOPORTOUT, PULLDOWN);
;  	 
; 	 // 1 - 32 LED indicator
; 	 atmelIOPortInit(&SEL32PORT, BIT(SEL32PIN), &SEL32DDR, IOPORTOUT, PULLDOWN);
; 	 
; 	 AMS832SelectorOn(); // turn on 1-32 Selector LED upon intialization
; 	 AMS864SelectorOff();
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
;  	  selectorToggle = ~selectorToggle;
; 	   
; 	  if (selectorToggle == 0)
; 	  {
; 	   	 AMS864SelectorOff();
; 		 AMS832SelectorOn();
; 		 
; 		 return selectorToggle;
; 	  }
; 	  else
; 	  {
; 	   	  AMS832SelectorOff();
; 		  AMS864SelectorOn();
; 		  
; 		  return selectorToggle;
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
;  	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 1 );
; }
; 
; /******************************************************************************/
; /** Desc: Turns off 1-32 Selector LED									 	 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; static void AMS832SelectorOff(void)
; {
;  	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 0 );
; }
; 
; /******************************************************************************/
; /** Desc: Turns on 33-64 Selector LED									 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /**		  	  	  	  	   	  		   		   								 **/
; /******************************************************************************/
; static void AMS864SelectorOn(void)
; {
;  	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 1 );
; }
; 
; static void AMS864SelectorOff(void)
; {
;  	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 0 );
; }
; 
; /**======================END OF SELECTOR FUNCTIONS ===========================**/
; 
; 
; 
; 
