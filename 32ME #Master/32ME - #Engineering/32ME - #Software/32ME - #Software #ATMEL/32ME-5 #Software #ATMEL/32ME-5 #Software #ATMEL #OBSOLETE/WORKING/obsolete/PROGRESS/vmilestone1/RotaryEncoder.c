
#include "RotaryEncoder.h"


/***********************************************************************/	  
/* Desc: Function sets the specified bit location as 1 or zero		   */
/* Vars:  int bit_location : specified bit position 0 - 7 	  		   */
/* 		  int status: value 0 or 1	   	   			  	  	  		   */
/*		  unsigned char data : the byte of data to be set and returned */
/*		  		   			   	   		   		   	  	  	  		   */
/*																	   */
/***********************************************************************/

unsigned char RENCAppendStatusBit(int bitLocation, unsigned int status, unsigned char data)
{
	 if (status == 0)
	 {
	  	data &= ~(1<<bitLocation);  // append 1 to bit_location
	 }
	 else
	 {
	     data |= (1<<bitLocation); // append 0 to bit location "bit_location"
	 
	 }
	 return data;
}


/****************************************************************/
/*				This is the section for the SHAFT Encoder 1		*/
/****************************************************************/
void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1();		 //read the encoder pins
 TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
}
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
   if ((encoder1 & 0x04) == 0)
   {
      if (release1 == 0 && switch1 == 0)
	  {
	     switch1 = 1;	   // encoder1 switch is pressed
		 activity_counter = 0;
		 refresh = YES;
		 input_refresh = YES;
		 communication_monitor_counter = 0;
		   
		 if ((pushbuttons == SETUP_SEQUENCE_COUNTER) && (screen != SETUP_SCREEN))
		 {
		    screen = SETUP_SCREEN;
			screen_display = SETUP_SCREEN;
			system_setup = SETUP_SCREEN;
			setup = VERSION_DISPLAY_SCREEN;
			PROCESS_SETUP_SOURCES();
			SIEMENS8_lcd_display(VersionDis);
			input_refresh = NO;
			information_refresh = YES;
			  	  
			communication_mode = SETUP_SCREEN;
			communication_refresh = YES;
				  
		 }
			  
		 else if ((screen == INFORMATION_SCREEN) || (screen == PRESET_SCREEN))
		 {
		    //SIEMENS8_lcd_display(line2);
			screen = SOURCE_SCREEN;
			screen_display = SOURCE_SCREEN;
			  
			communication_mode = SOURCE_SCREEN;
			source_encoder_pressed = YES;
			  
//			  if (mode == DOLBY_MODE){
			preset = 0;
			input &= ~0x09;  				 // clear presets
			preset_tally = 0;
			input_refresh = YES;
				 
//				 PROCESS_AUDIO_SOURCE(source);
	   
//				 }
         }
			  
		 else if (screen == SOURCE_SCREEN)
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			display = CONFIGURATION;
			screen_display = INFORMATION_SCREEN;
			  
			communication_mode = INFORMATION_SCREEN;
			  
		 }
			
		 else if ((screen == SETUP_SCREEN) && (setup == EXIT_SYSTEM_SCREEN))
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			screen_display = INFORMATION_SCREEN;
			display = CONFIGURATION;	  
			input_refresh = NO;
			information_refresh = YES;
			SAVE_MODE_IN_EEPROM();
			  	 
			communication_mode = INFORMATION_SCREEN;
			communication_refresh = YES;
			if (aes75_enabled == YES)
			{
			   if (source == AES110)
			      source = AES75;
			}
			if (aes75_enabled == NO)
			{
			   if (source == AES75)
			      source = AES110;
			} 
	     }
			    
      }
   }
		
   else
   {
   // encoder1 switch is not pressed
      if (switch1 == 1)
	  {
	     release1 = 1;
		 preset_counter = 0;
		 if (source_encoder_pressed)
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			display = CONFIGURATION;
			screen_display = INFORMATION_SCREEN;
			  
			communication_mode = INFORMATION_SCREEN;
			  
			source_encoder_pressed = NO;
		 }
	  }
   }
}
/****************************************************************/
void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
}
			

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}

 
/**************************************************************/
void TRANSLATE_ENCODER2(unsigned char encoder2)
{
   if ((encoder2 & 0x08) == 0)
   {
      if (release2 == 0 && switch2 == 0)
	  {
	     switch2 = 1;	   // encoder2 switch is pressed
		 if ((screen_display != SETUP_SCREEN) && (screen_display != SYSTEM_SETUP_SCREEN) && (screen_display != ASSIGN_SETUP_SCREEN) && (screen_display != VERSION_SCREEN) && (screen_display != LEFT_MIX_SCREEN) && (screen_display != RIGHT_MIX_SCREEN) && (screen_display != INPUT_SCREEN))
		 {
		    screen_display = VOLUME_SCREEN;
		   	  
			communication_mode = VOLUME_SCREEN;
			  
/* Ali-Rem Start
			 if (mute == NO)
			 {
		   	    mute = YES;
			 	SIEMENS8_lcd_display(mute_temp);
			 	 // changed october 19, 2006
				 //if (volume < Volume_Max)
				if (volume < (Volume_Max+1))
				   mute_level = volume;
			 	volume = 255;
			 }
		     else
			 {
		   	    mute = NO;
			 	volume = mute_level;
			 	PROCESS_VOLUME_INFORMATION(volume);
			 	SIEMENS8_lcd_display(line5);
			 }
//Ali-Rem End */	
//Ali-Add Start
		    pairEncoderPressed = YES;
			encoderSwitchToggle = ~encoderSwitchToggle;
//Ali-Add End		     		 
	     }
      }
   }
   else
   {
	// encoder2 switch is not pressed
      if (switch2 == 1)
      { //Ali-Add
	     release2 = 1;
//Ali_Add Start
		 if (pairEncoderPressed)
		    pairEncoderPressed = NO;
			
      }			
//Ali-Add End
   }
}	

