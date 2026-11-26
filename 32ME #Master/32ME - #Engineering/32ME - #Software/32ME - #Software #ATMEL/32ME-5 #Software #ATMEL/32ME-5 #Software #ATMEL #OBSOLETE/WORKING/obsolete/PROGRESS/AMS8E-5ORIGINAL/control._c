#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define ASSIGNS						0
#define INTERNAL					0

#define NO							0
#define YES							1

#define SET1_ANALOG					0
#define SET1_AES75					1
#define SET1_AES110					2
#define SET1_SDI12					3
#define SET1_SDI34					4
#define SET2_ANALOG					5
#define SET2_AES75					6
#define SET2_AES110					7
#define SET2_SDI12					8
#define SET2_SDI34					9
#define SET3_ANALOG					10
#define SET3_AES75					11
#define SET3_AES110					12
#define SET3_SDI12					13
#define SET3_SDI34					14

#define SOURCE_SCREEN				1

#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5

#define SET1						1
#define SET2						2
#define SET3						3
#define SET4						4

extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
extern unsigned char sdi12_enabled, sdi34_enabled;
extern unsigned char inputs_enabled;
extern unsigned char refresh;
extern unsigned char screen, screen_display;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
extern unsigned char mode;
extern unsigned char mode5_setup;
extern unsigned char prologic;

void RETURN_FROM_INPUT_SCREEN(void);
void PROCESS_SOURCE_INCREMENT(void);
void PROCESS_SOURCE_DECREMENT(void);
extern void MODE5_SOURCE_INCREMENT(void);
extern void MODE5_SOURCE_DECREMENT(void);

/*************************************************************/
void RETURN_FROM_INPUT_SCREEN(void)
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
 switch(source){
 	case ANALOG:
		 if (analog_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (aes75_enabled == YES){
		 	   source = AES75;
			   }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	     source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
			}
		 break;

	case AES75:
		 if (aes75_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (aes110_enabled == YES){
		 	   source = AES110;
			   }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    }
		 break;
	
	case AES110:
		 if (aes110_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	   source = SDI12;
			   }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		 	}
		 break;

	case SDI12:
		 if (sdi12_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	   source = SDI34;
			   }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    }
		 break;

	case SDI34:
		 if (sdi34_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (audio_source_min == ASSIGNS){
		 	   source = ASSIGNS;
			   }
		 	else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI12;
			  	 }
		 	}
		 break;

	default:
			NOP();
			}
}

/***************************************************************/
void PROCESS_SOURCE_INCREMENT(void)
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
 if (mode != MODE5){
 	switch(source){
 	 case ANALOG:
		 if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	 source = ANALOG;
		 break;

	 case AES75:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else
		 	 source = AES75;
		 break;
	
	 case AES110:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else
		 	source = AES110;
		 break;

	 case SDI12:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else
		 	source = SDI12;
		 break;

	 case SDI34:
		 if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else
		 	source = SDI34;
		 break;

	 case ASSIGNS:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	 default:
			NOP();
			}
	 }
  else if (mode == MODE5){
  	 MODE5_SOURCE_INCREMENT();
	 if (mode5_setup == SET3)
	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	 else 
	 	prologic = YES;		 
	 }
}
/*************************************************************/
void PROCESS_SOURCE_DECREMENT(void)
{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
 if (mode != MODE5){
  switch(source){
 	case ANALOG:
		 if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else
		 	 source = ANALOG;
		 break;

	case AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else
		 	 source = AES75;
		 break;
	
	case AES110:
		 if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else
		 	source = AES110;
		 break;

	case SDI12:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else
		 	source = SDI12;
		 break;

	case SDI34:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	source = SDI34;
		 break;

	case ASSIGNS:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	default:
			NOP();
			}
	}

  else if (mode == MODE5){
  	 MODE5_SOURCE_DECREMENT();
	 if (mode5_setup == SET3)
	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	 else 
	 	prologic = YES;		 
	 }
}
