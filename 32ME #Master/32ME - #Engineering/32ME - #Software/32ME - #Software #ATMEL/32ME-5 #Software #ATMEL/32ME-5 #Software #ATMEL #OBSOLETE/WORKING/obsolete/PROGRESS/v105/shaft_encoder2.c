#include "common.h"

#define SWITCH2_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254
#define SWITCH_ENCODER2_PORT	PINC
#define SHAFT_ENCODER2_PORT		PINC
#define PIN1					BIT7
#define PIN0					BIT6
#define SHAFT_SHIFT				6
#define SWITCH_PIN				BIT5

unsigned char encoder2_data;
unsigned char switch2 = NO, release2 = NO;
unsigned char shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action2; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state2 = 0; // these hold the state machine status of the shaft encoder
unsigned char release2, switch2_counter;

void SWITCH_ENCODER2(void);
unsigned char READ_ENCODER2(void);
void DEBOUNCE_ENCODER2(void);
void SHAFT_ENCODER2(void);
unsigned char READ_SHAFT_ENCODER2(void);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}

/****************************************************************/
unsigned char READ_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Porte pins */

	 i = (SWITCH_ENCODER2_PORT & SWITCH_PIN);
	 
	 return i;
}	
/**************************************************************/
void DEBOUNCE_ENCODER2(void)
{
 if (release2 == YES){
 	if (switch2_counter < SWITCH2_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = NO;
		switch2 = NO;
		}
	}
}
/*****************************************************************/
void SHAFT_ENCODER2(void)
{
 encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
}
		
/*****************************************************************/
unsigned char READ_SHAFT_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Portd pins */

	 i = SHAFT_ENCODER2_PORT;
	 i = ((i & (PIN1 | PIN0)) >> SHAFT_SHIFT);
	 
	 return i;
}	 	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
{
	 switch (encoder2){
	 	case 0:
	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
			 break;
	 	case 2:
	 		 shaft_encoder2 = 1;
			 break;
	 	case 1:
	 		 shaft_encoder2 = 2;
			 break;
	 	default:
	 		 shaft_encoder2 = 3;
		}	
}		

/***************************************************************/
void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
{
  //if (screen == MIX_GAIN_SCREEN){
	// i is the state machine status 
	 
	 switch (encoder_state2+shaft){
	 case 0:
	 	  encoder_state2 = 0;
		  break;
	 case 1:
	 	  encoder_state2 = 20;
		  break;
	 case 2: 
	 	  encoder_state2 = 8;
		  encoder_action2 = 1;
		  //SIEMENS8_lcd_display(line3);
	   	  break;
	 case 3:
	 	  encoder_state2 = 0;
		  break;


	 case 4:
	 	  encoder_state2 = 0;
		  break;
	 case 5:
	 	  encoder_state2 = 4;
		  break;
	 case 6:
	 	  encoder_state2 = 4;
		  break;
	 case 7:
	 	  encoder_state2 = 28;
		  break;


	 case 8:
	 	  encoder_state2 = 16;
		  break;
	 case 9:
	 	  encoder_state2 = 8;
		  break;
	 case 10:
	 	  encoder_state2 = 8;
		  break;
	 case 11:
	 	  encoder_state2 = 12;
		  break;


	 case 12:
	 	  encoder_state2 = 12;
		  break;
	 case 13:
	 	  encoder_state2 = 4;
		  break;
	 case 14:
	 	  encoder_state2 = 24;
		  break;
	 case 15:
	 	  encoder_state2 = 12;
		  break;


	 case 16:
	 	  encoder_state2 = 16;
		  break;
	 case 17:
	 	  encoder_state2 = 20;
		  encoder_action2 = 2;
		  //SIEMENS8_lcd_display(line1);
	   	  break;
	 case 18:
	 	  encoder_state2 = 8;
		  break;
	 case 19:
	 	  encoder_state2 = 16;
		  break;


	 case 20:
	 	  encoder_state2 = 0;
		  break;
	 case 21:
	 	  encoder_state2 = 20;
		  break;
	 case 22:
	 	  encoder_state2 = 20;
		  break;
	 case 23:
	 	  encoder_state2 = 28;
		  break;


	 case 24:
	 	  encoder_state2 = 16;
		  break;
	 case 25:
	 	  encoder_state2 = 24;
		  break;
	 case 26:
	 	  encoder_state2 = 24;
		  break;
	 case 27:
	 	  encoder_state2 = 12;
		  break;


	 case 28:
	 	  encoder_state2 = 28;
		  break;
	 case 29:
	 	  encoder_state2 = 4;
		  break;
	 case 30:
	 	  encoder_state2 = 24;
		  break;
	 default:
	 	  encoder_state2 = 28;
	}
}
