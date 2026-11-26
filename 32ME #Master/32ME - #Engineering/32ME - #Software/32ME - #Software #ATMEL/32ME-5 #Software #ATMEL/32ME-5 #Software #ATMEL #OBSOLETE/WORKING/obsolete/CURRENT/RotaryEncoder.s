	.module RotaryEncoder.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\RotaryEncoder.c
	.dbfunc e RENCAppendStatusBit _RENCAppendStatusBit fc
;           data -> R10
;         status -> R14,R15
;    bitLocation -> R12,R13
	.even
_RENCAppendStatusBit::
	xcall push_xgset00FC
	movw R14,R18
	movw R12,R16
	ldd R10,y+6
	.dbline -1
	.dbline 15
; 
; #include "RotaryEncoder.h"
; 
; 
; /***********************************************************************/	  
; /* Desc: Function sets the specified bit location as 1 or zero		   */
; /* Vars:  int bit_location : specified bit position 0 - 7 	  		   */
; /* 		  int status: value 0 or 1	   	   			  	  	  		   */
; /*		  unsigned char data : the byte of data to be set and returned */
; /*		  		   			   	   		   		   	  	  	  		   */
; /*																	   */
; /***********************************************************************/
; 
; unsigned char RENCAppendStatusBit(int bitLocation, unsigned int status, unsigned char data)
; {
	.dbline 16
; 	 if (status == 0)
	tst R14
	brne L2
	tst R15
	brne L2
X0:
	.dbline 17
; 	 {
	.dbline 18
; 	  	data &= ~(1<<bitLocation);  // append 1 to bit_location
	ldi R16,1
	ldi R17,0
	movw R18,R12
	xcall lsl16
	movw R2,R16
	com R2
	com R3
	mov R4,R10
	clr R5
	and R4,R2
	and R5,R3
	mov R10,R4
	.dbline 19
; 	 }
	xjmp L3
L2:
	.dbline 21
; 	 else
; 	 {
	.dbline 22
; 	     data |= (1<<bitLocation); // append 0 to bit location "bit_location"
	ldi R16,1
	ldi R17,0
	movw R18,R12
	xcall lsl16
	mov R2,R10
	clr R3
	or R2,R16
	or R3,R17
	mov R10,R2
	.dbline 24
; 	 
; 	 }
L3:
	.dbline 25
; 	 return data;
	mov R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r data 10 c
	.dbsym r status 14 i
	.dbsym r bitLocation 12 I
	.dbend
	.dbfunc e SWITCH_ENCODER1 _SWITCH_ENCODER1 fV
	.even
_SWITCH_ENCODER1::
	.dbline -1
	.dbline 33
; }
; 
; 
; /****************************************************************/
; /*				This is the section for the SHAFT Encoder 1		*/
; /****************************************************************/
; void SWITCH_ENCODER1(void)
; {
	.dbline 34
;  encoder1_data = READ_ENCODER1();		 //read the encoder pins
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 35
;  TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER1
	.dbline 36
;  DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
	xcall _DEBOUNCE_ENCODER1
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_ENCODER1 _TRANSLATE_ENCODER1 fV
;       encoder1 -> R10
	.even
_TRANSLATE_ENCODER1::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 40
; }
; /**************************************************************/
; void TRANSLATE_ENCODER1(unsigned char encoder1)
; {
	.dbline 41
;    if ((encoder1 & 0x04) == 0)
	sbrc R10,2
	rjmp L6
X1:
	.dbline 42
;    {
	.dbline 43
;       if (release1 == 0 && switch1 == 0)
	lds R2,_release1
	tst R2
	breq X17
	xjmp L7
X17:
X2:
	lds R2,_switch1
	lds R3,_switch1+1
	tst R2
	breq X18
	xjmp L7
X18:
	tst R3
	breq X19
	xjmp L7
X19:
X3:
	.dbline 44
; 	  {
	.dbline 45
; 	     switch1 = 1;	   // encoder1 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch1+1,R25
	sts _switch1,R24
	.dbline 46
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 47
; 		 refresh = YES;
	sts _refresh,R24
	.dbline 48
; 		 input_refresh = YES;
	sts _input_refresh,R24
	.dbline 49
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 51
; 		   
; 		 if ((pushbuttons == SETUP_SEQUENCE_COUNTER) && (screen != SETUP_SCREEN))
	lds R24,_pushbuttons
	cpi R24,66
	brne L10
X4:
	lds R24,_screen
	cpi R24,101
	breq L10
X5:
	.dbline 52
; 		 {
	.dbline 53
; 		    screen = SETUP_SCREEN;
	ldi R24,101
	sts _screen,R24
	.dbline 54
; 			screen_display = SETUP_SCREEN;
	sts _screen_display,R24
	.dbline 55
; 			system_setup = SETUP_SCREEN;
	sts _system_setup,R24
	.dbline 56
; 			setup = VERSION_DISPLAY_SCREEN;
	ldi R24,241
	sts _setup,R24
	.dbline 57
; 			PROCESS_SETUP_SOURCES();
	xcall _PROCESS_SETUP_SOURCES
	.dbline 58
; 			SIEMENS8_lcd_display(VersionDis);
	ldi R16,<_VersionDis
	ldi R17,>_VersionDis
	xcall _SIEMENS8_lcd_display
	.dbline 59
; 			input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 60
; 			information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 62
; 			  	  
; 			communication_mode = SETUP_SCREEN;
	ldi R24,101
	sts _communication_mode,R24
	.dbline 63
; 			communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 65
; 				  
; 		 }
	xjmp L7
L10:
	.dbline 67
; 			  
; 		 else if ((screen == INFORMATION_SCREEN) || (screen == PRESET_SCREEN))
	lds R2,_screen
	tst R2
	breq L14
X6:
	mov R24,R2
	cpi R24,3
	brne L12
X7:
L14:
	.dbline 68
; 		 {
	.dbline 70
; 		    //SIEMENS8_lcd_display(line2);
; 			screen = SOURCE_SCREEN;
	ldi R24,1
	sts _screen,R24
	.dbline 71
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 73
; 			  
; 			communication_mode = SOURCE_SCREEN;
	sts _communication_mode,R24
	.dbline 74
; 			source_encoder_pressed = YES;
	sts _source_encoder_pressed,R24
	.dbline 77
; 			  
; //			  if (mode == DOLBY_MODE){
; 			preset = 0;
	clr R2
	sts _preset,R2
	.dbline 78
; 			input &= ~0x09;  				 // clear presets
	lds R24,_input
	andi R24,246
	sts _input,R24
	.dbline 79
; 			preset_tally = 0;
	sts _preset_tally,R2
	.dbline 80
; 			input_refresh = YES;
	ldi R24,1
	sts _input_refresh,R24
	.dbline 85
; 				 
; //				 PROCESS_AUDIO_SOURCE(source);
; 	   
; //				 }
;          }
	xjmp L7
L12:
	.dbline 87
; 			  
; 		 else if (screen == SOURCE_SCREEN)
	lds R24,_screen
	cpi R24,1
	brne L15
X8:
	.dbline 88
; 		 {
	.dbline 89
; 		    SIEMENS8_lcd_display(information);
	ldi R16,<_information
	ldi R17,>_information
	xcall _SIEMENS8_lcd_display
	.dbline 90
; 			screen = INFORMATION_SCREEN;		// display the information configuration screen
	clr R2
	sts _screen,R2
	.dbline 91
; 			display = CONFIGURATION;
	sts _display,R2
	.dbline 92
; 			screen_display = INFORMATION_SCREEN;
	sts _screen_display,R2
	.dbline 94
; 			  
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 96
; 			  
; 		 }
	xjmp L7
L15:
	.dbline 98
; 			
; 		 else if ((screen == SETUP_SCREEN) && (setup == EXIT_SYSTEM_SCREEN))
	lds R24,_screen
	cpi R24,101
	breq X20
	xjmp L7
X20:
X9:
	lds R24,_setup
	cpi R24,240
	breq X21
	xjmp L7
X21:
X10:
	.dbline 99
; 		 {
	.dbline 100
; 		    SIEMENS8_lcd_display(information);
	ldi R16,<_information
	ldi R17,>_information
	xcall _SIEMENS8_lcd_display
	.dbline 101
; 			screen = INFORMATION_SCREEN;		// display the information configuration screen
	clr R2
	sts _screen,R2
	.dbline 102
; 			screen_display = INFORMATION_SCREEN;
	sts _screen_display,R2
	.dbline 103
; 			display = CONFIGURATION;	  
	sts _display,R2
	.dbline 104
; 			input_refresh = NO;
	sts _input_refresh,R2
	.dbline 105
; 			information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 106
; 			SAVE_MODE_IN_EEPROM();
	xcall _SAVE_MODE_IN_EEPROM
	.dbline 108
; 			  	 
; 			communication_mode = INFORMATION_SCREEN;
	clr R2
	sts _communication_mode,R2
	.dbline 109
; 			communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 110
; 			if (aes75_enabled == YES)
	lds R24,_aes75_enabled
	cpi R24,1
	brne L19
X11:
	.dbline 111
; 			{
	.dbline 112
; 			   if (source == AES110)
	lds R24,_source
	cpi R24,2
	brne L21
X12:
	.dbline 113
; 			      source = AES75;
	ldi R24,1
	sts _source,R24
L21:
	.dbline 114
; 			}
L19:
	.dbline 115
; 			if (aes75_enabled == NO)
	lds R2,_aes75_enabled
	tst R2
	brne L7
X13:
	.dbline 116
; 			{
	.dbline 117
; 			   if (source == AES75)
	lds R24,_source
	cpi R24,1
	brne L7
X14:
	.dbline 118
; 			      source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 119
; 			} 
	.dbline 120
; 	     }
	.dbline 122
; 			    
;       }
	.dbline 123
;    }
	xjmp L7
L6:
	.dbline 126
; 		
;    else
;    {
	.dbline 128
;    // encoder1 switch is not pressed
;       if (switch1 == 1)
	lds R24,_switch1
	lds R25,_switch1+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L27
X15:
	.dbline 129
; 	  {
	.dbline 130
; 	     release1 = 1;
	ldi R24,1
	sts _release1,R24
	.dbline 131
; 		 preset_counter = 0;
	clr R2
	clr R3
	sts _preset_counter+1,R3
	sts _preset_counter,R2
	.dbline 132
; 		 if (source_encoder_pressed)
	lds R2,_source_encoder_pressed
	tst R2
	breq L29
X16:
	.dbline 133
; 		 {
	.dbline 134
; 		    SIEMENS8_lcd_display(information);
	ldi R16,<_information
	ldi R17,>_information
	xcall _SIEMENS8_lcd_display
	.dbline 135
; 			screen = INFORMATION_SCREEN;		// display the information configuration screen
	clr R2
	sts _screen,R2
	.dbline 136
; 			display = CONFIGURATION;
	sts _display,R2
	.dbline 137
; 			screen_display = INFORMATION_SCREEN;
	sts _screen_display,R2
	.dbline 139
; 			  
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 141
; 			  
; 			source_encoder_pressed = NO;
	sts _source_encoder_pressed,R2
	.dbline 142
; 		 }
L29:
	.dbline 143
; 	  }
L27:
	.dbline 144
;    }
L7:
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r encoder1 10 c
	.dbend
	.dbfunc e SHAFT_ENCODER1 _SHAFT_ENCODER1 fV
	.even
_SHAFT_ENCODER1::
	.dbline -1
	.dbline 148
; }
; /****************************************************************/
; void SHAFT_ENCODER1(void)
; {
	.dbline 149
;  encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER1
	sts _encoder1_data,R16
	.dbline 150
;  TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 151
;  PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline -2
L31:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SWITCH_ENCODER2 _SWITCH_ENCODER2 fV
	.even
_SWITCH_ENCODER2::
	.dbline -1
	.dbline 159
; }
; 			
; 
; /***************************************************************/
; /*	This is the section for the SHAFT Encoder 2	       		   */
; /***************************************************************/
; void SWITCH_ENCODER2(void)
; {
	.dbline 160
;  encoder2_data = READ_ENCODER2();		 //read the encoder pins
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 161
;  TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER2
	.dbline 162
;  DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
	xcall _DEBOUNCE_ENCODER2
	.dbline -2
L32:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e TRANSLATE_ENCODER2 _TRANSLATE_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_ENCODER2::
	.dbline -1
	.dbline 168
; }
; 
;  
; /**************************************************************/
; void TRANSLATE_ENCODER2(unsigned char encoder2)
; {
	.dbline 169
;    if ((encoder2 & 0x08) == 0)
	sbrc R16,3
	rjmp L34
X22:
	.dbline 170
;    {
	.dbline 171
;       if (release2 == 0 && switch2 == 0)
	lds R2,_release2
	tst R2
	breq X34
	xjmp L35
X34:
X23:
	lds R2,_switch2
	lds R3,_switch2+1
	tst R2
	brne L35
	tst R3
	brne L35
X24:
	.dbline 172
; 	  {
	.dbline 173
; 	     switch2 = 1;	   // encoder2 switch is pressed
	ldi R24,1
	ldi R25,0
	sts _switch2+1,R25
	sts _switch2,R24
	.dbline 174
; 		 if ((screen_display != SETUP_SCREEN) && (screen_display != SYSTEM_SETUP_SCREEN) && (screen_display != ASSIGN_SETUP_SCREEN) && (screen_display != VERSION_SCREEN) && (screen_display != LEFT_MIX_SCREEN) && (screen_display != RIGHT_MIX_SCREEN) && (screen_display != INPUT_SCREEN))
	lds R2,_screen_display
	mov R24,R2
	cpi R24,101
	breq L35
X25:
	cpi R24,100
	breq L35
X26:
	cpi R24,103
	breq L35
X27:
	cpi R24,104
	breq L35
X28:
	cpi R24,11
	breq L35
X29:
	cpi R24,12
	breq L35
X30:
	cpi R24,102
	breq L35
X31:
	.dbline 175
; 		 {
	.dbline 176
; 		    screen_display = VOLUME_SCREEN;
	ldi R24,10
	sts _screen_display,R24
	.dbline 178
; 		   	  
; 			communication_mode = VOLUME_SCREEN;
	sts _communication_mode,R24
	.dbline 200
; 			  
; /* Ali-Rem Start
; 			 if (mute == NO)
; 			 {
; 		   	    mute = YES;
; 			 	SIEMENS8_lcd_display(mute_temp);
; 			 	 // changed october 19, 2006
; 				 //if (volume < Volume_Max)
; 				if (volume < (Volume_Max+1))
; 				   mute_level = volume;
; 			 	volume = 255;
; 			 }
; 		     else
; 			 {
; 		   	    mute = NO;
; 			 	volume = mute_level;
; 			 	PROCESS_VOLUME_INFORMATION(volume);
; 			 	SIEMENS8_lcd_display(line5);
; 			 }
; //Ali-Rem End */	
; //Ali-Add Start
; 		    pairEncoderPressed = YES;
	ldi R24,1
	sts _pairEncoderPressed,R24
	.dbline 201
; 			encoderSwitchToggle = ~encoderSwitchToggle;
	lds R2,_encoderSwitchToggle
	lds R3,_encoderSwitchToggle+1
	com R2
	com R3
	sts _encoderSwitchToggle+1,R3
	sts _encoderSwitchToggle,R2
	.dbline 203
; //Ali-Add End		     		 
; 	     }
	.dbline 204
;       }
	.dbline 205
;    }
	xjmp L35
L34:
	.dbline 207
;    else
;    {
	.dbline 209
; 	// encoder2 switch is not pressed
;       if (switch2 == 1)
	lds R24,_switch2
	lds R25,_switch2+1
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L40
X32:
	.dbline 210
;       { //Ali-Add
	.dbline 211
; 	     release2 = 1;
	ldi R24,1
	sts _release2,R24
	.dbline 213
; //Ali_Add Start
; 		 if (pairEncoderPressed)
	lds R2,_pairEncoderPressed
	tst R2
	breq L42
X33:
	.dbline 214
; 		    pairEncoderPressed = NO;
	clr R2
	sts _pairEncoderPressed,R2
L42:
	.dbline 216
; 			
;       }			
L40:
	.dbline 218
; //Ali-Add End
;    }
L35:
	.dbline -2
L33:
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
; }	
; 
