	.module shaft_encoder1.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
_switch1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
	.dbsym e switch1 _switch1 c
_release1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
	.dbsym e release1 _release1 c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
	.dbsym e encoder_state1 _encoder_state1 c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
	.dbfunc e SWITCH_ENCODER1 _SWITCH_ENCODER1 fV
	.even
_SWITCH_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER1 _SHAFT_ENCODER1 fV
	.even
_SHAFT_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
	.even
_READ_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
	.even
_READ_SHAFT_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R0
	.even
_TRANSLATE_SHAFT_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbsym l encoder1 0 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
;          shaft -> R0
	.even
_PROCESS_SHAFT_ENCODER1::
	.dbline 0 ; func end
	ret
	.dbsym l shaft 0 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
; #include "common.h"
; 
; #define SWITCH1_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; #define SWITCH_ENCODER1_PORT	PINC
; #define SHAFT_ENCODER1_PORT		PINC
; #define PIN1					BIT4
; #define PIN0					BIT3
; #define SHAFT_SHIFT				3
; #define SWITCH_PIN				BIT2
; 
; unsigned char encoder1_data;
; unsigned char switch1 = NO, release1 = NO;
; unsigned char shaft_encoder1;  // these hold the status of the encoder shaft
; signed char encoder_action1; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
; unsigned char release1, switch1_counter;
; 
; void SWITCH_ENCODER1(void);
; unsigned char READ_ENCODER1(void);
; void DEBOUNCE_ENCODER1(void);
; void SHAFT_ENCODER1(void);
; unsigned char READ_SHAFT_ENCODER1(void);
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
; 
; /****************************************************************/
; /*				This is the section for the SHAFT Encoder 1		*/
; /****************************************************************/
; void SWITCH_ENCODER1(void)
; {
;  encoder1_data = READ_ENCODER1();		 //read the encoder pins
;  DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
; }
; /****************************************************************/
; void SHAFT_ENCODER1(void)
; {
;  encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
;  TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
;  PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
; }
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = (SWITCH_ENCODER1_PORT & SWITCH_PIN);
; 	 
; 	 return i;
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
;  if (release1 == YES){
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
; 	   ++switch1_counter;
; 	else{
; 		switch1_counter = 0;
; 		release1 = NO;
; 		switch1 = NO;
; 		}
; 	}
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = SHAFT_ENCODER1_PORT;
; 	 i = ((i & (PIN1 | PIN0)) >> SHAFT_SHIFT);
; 	 
; 	 return i;
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
; 	 switch (encoder1){
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
; 			 break;
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
; 			 break;
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
; 			 break;
; 	 	default:
; 	 		 shaft_encoder1 = 3;
; 		}	
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
; 	 case 0:
; 	 	  encoder_state1 = 0;
; 		  break;
; 	 case 1:
; 	 	  encoder_state1 = 20;
; 		  break;
; 	 case 2: 
; 	 	  encoder_state1 = 8;
; 		  encoder_action1 = UP;
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
; 	 case 3:
; 	 	  encoder_state1 = 0;
; 		  break;
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
; 		  break;
; 	 case 5:
; 	 	  encoder_state1 = 4;
; 		  break;
; 	 case 6:
; 	 	  encoder_state1 = 4;
; 		  break;
; 	 case 7:
; 	 	  encoder_state1 = 28;
; 		  break;
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
; 		  break;
; 	 case 9:
; 	 	  encoder_state1 = 8;
; 		  break;
; 	 case 10:
; 	 	  encoder_state1 = 8;
; 		  break;
; 	 case 11:
; 	 	  encoder_state1 = 12;
; 		  break;
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
; 		  break;
; 	 case 13:
; 	 	  encoder_state1 = 4;
; 		  break;
; 	 case 14:
; 	 	  encoder_state1 = 24;
; 		  break;
; 	 case 15:
; 	 	  encoder_state1 = 12;
; 		  break;
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
; 		  break;
; 	 case 17:
; 	 	  encoder_state1 = 20;
; 		  encoder_action1 = DOWN;
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
; 	 case 18:
; 	 	  encoder_state1 = 8;
; 		  break;
; 	 case 19:
; 	 	  encoder_state1 = 16;
; 		  break;
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
; 		  break;
; 	 case 21:
; 	 	  encoder_state1 = 20;
; 		  break;
; 	 case 22:
; 	 	  encoder_state1 = 20;
; 		  break;
; 	 case 23:
; 	 	  encoder_state1 = 28;
; 		  break;
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
; 		  break;
; 	 case 25:
; 	 	  encoder_state1 = 24;
; 		  break;
; 	 case 26:
; 	 	  encoder_state1 = 24;
; 		  break;
; 	 case 27:
; 	 	  encoder_state1 = 12;
; 		  break;
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
; 		  break;
; 	 case 29:
; 	 	  encoder_state1 = 4;
; 		  break;
; 	 case 30:
; 	 	  encoder_state1 = 24;
; 		  break;
; 	 default:
; 	 	  encoder_state1 = 28;
; 	}
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
