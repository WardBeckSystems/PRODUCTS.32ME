

/*#include "common.h"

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
*/

#include "control.h"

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
 	switch(source){
 	 case ANALOG:
		 if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else if (aes75_enabled != YES){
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
		 if (aes75_enabled != YES){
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
		 else if (aes75_enabled != YES){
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
		 else if (aes75_enabled != YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else
		 	source = SDI34;
		 break;

	 default:
			NOP();
			}
}
/*************************************************************/
void PROCESS_SOURCE_DECREMENT(void)
{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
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
		 else if (aes75_enabled != YES){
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
		 else if (aes75_enabled != YES){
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
		 if (aes75_enabled != YES){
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
		 else if (aes75_enabled != YES){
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

	 
	default:
			NOP();
			}

}
