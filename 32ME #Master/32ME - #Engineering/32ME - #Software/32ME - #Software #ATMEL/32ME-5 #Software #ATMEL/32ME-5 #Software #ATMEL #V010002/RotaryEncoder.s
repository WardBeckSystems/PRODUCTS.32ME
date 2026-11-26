	.module RotaryEncoder.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
_overflowCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym e overflowCounter _overflowCounter i
_rotaryEncoder_currentstate::
	.blkb 2
	.area idata
	.word 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym e rotaryEncoder_currentstate _rotaryEncoder_currentstate i
_pushbuttonCounter:
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s pushbuttonCounter _pushbuttonCounter i
_switchHoldTime:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s switchHoldTime _switchHoldTime c
_switchHoldTimer::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym e switchHoldTimer _switchHoldTimer I
_timerSelect:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s timerSelect _timerSelect c
_debounceTimer:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s debounceTimer _debounceTimer c
_rotationIgnoreTimer:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotationIgnoreTimer _rotationIgnoreTimer c
_rotEncCounter:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotEncCounter _rotEncCounter c
_rotationIgnoreUpCounter:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotationIgnoreUpCounter _rotationIgnoreUpCounter c
_rotationIgnoreDownCounter:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotationIgnoreDownCounter _rotationIgnoreDownCounter c
_rotationIgnoreUpFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotationIgnoreUpFlag _rotationIgnoreUpFlag c
_rotationIgnoreDownFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotationIgnoreDownFlag _rotationIgnoreDownFlag c
_holdServiceFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s holdServiceFlag _holdServiceFlag c
_rotEncRotationDirection:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotEncRotationDirection _rotEncRotationDirection c
_rotEncRotationPhase1:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s rotEncRotationPhase1 _rotEncRotationPhase1 c
_newUpdateFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s newUpdateFlag _newUpdateFlag c
_lastAction:
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s lastAction _lastAction c
_switchPinReading:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s switchPinReading _switchPinReading c
_debounceFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s debounceFlag _debounceFlag c
_testingdebug:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s testingdebug _testingdebug c
_serviceReqFlag:
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbsym s serviceReqFlag _serviceReqFlag c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e rotEncDebug _rotEncDebug fV
	.even
_rotEncDebug::
	.dbline -1
	.dbline 108
; /******************************************************************************/
; /*
; /*
; /*
; /*Dependants: timerLib.c, TimerLib.h
; /*
; /*
; /* Rev: Feb. 14, 2013 - Modifications to allow firmware version display.  
; /* 		Peter Lo 	  	Also remove group select menu function when in a sample
; /*			  		    rate beyond 50khz.
; /*		March 21, 2013 a) Modified startup default audio level to -30dBFS
; /*		Peter Lo  	   b) Modified code to display "SR Select" title menu when
; /*					     SR Select state is entered from ie. Volume state, before
; /*						 Volume title menu is displayed after a knob rotation.
; /*					   c) When in ie. Volume menu and knob is rotated to display
; /*					      current volume level.  If knob is pressed before the
; /*						  volume level times out, I see the screen flicker 
; /*						  "Volume" before changing to the "Mon Sel" menu.
; /*
; /*		March 27, 2013 - When i programmed a new board fresh from production, I
; /*			  	  	     discovered that the group select value was not changing
; /*						 on the display when I select between ch 1-32 or ch 33 - 64.
; /*						 This problem was due to incorrect data in the eeprom for
; /*						 this information.  From now on, I have to bit mask the unused
; /*						 bits when saving and restoring from eeprom.
; /*
; /******************************************************************************/
; 
; 
; #include "RotaryEncoder.h"
; 
; 
; unsigned int overflowCounter = 0;
; 
; /*
; char Volume[] = {chV, chO, chL, chU, chM, chE, SPACE, SPACE, NULL};
; char PairSel[] = {chP, cha, chi, chr, SPACE, chS, che, chl, NULL};
; char Sel3264[] = {NO3, NO2, SPACE, chO, chR, SPACE, NO6, NO4, NULL};
; extern char line5[];
; extern char line6[];
; extern char line7[];
; */
; 
; /*======================= global variables ====================================*/
; unsigned int rotaryEncoder_currentstate=1;
; 
; 
; /*================ static local variables used in RotaryEncoder.c ============*/
; static unsigned char currentPair, currentLevel, currentGroup, currentSampleRate;
; static unsigned char levelMax, levelMin, levelStartUp;
; 
; static volatile unsigned char *upPort, *downPort, *switchPort, *upDDR, *downDDR, *upPin, *downPin, *switchDDR, *switchPin;
; static int upBit, downBit, switchBit;
; static unsigned char upPinLevel, downPinLevel;  // variables to store the input level on the rotary encoder
; 	   				 			 				// phase1, phase2 inputs for rotation detection.  Used to count
; 												// ?? not sure how to use this yet.
; static unsigned char tempUpPinLevel, tempDownPinLevel;
; 												
; static unsigned int pushbuttonCounter=0;
; 
; static unsigned char encoderState;
; static unsigned char rotEncoderAction;
; static unsigned char rotEncRunningRotationalCounter; // keeps count of how far the 
; 	   				 								 // rotary encoder has deviated from position 0
; static unsigned char switchHoldTime = 0; switchHoldTimer = 0;
; static unsigned char timerSelect = 0, debounceTimer = 0, rotationIgnoreTimer = 0;
; static unsigned char rotEncCounter = 0, rotationIgnoreUpCounter = 0, rotationIgnoreDownCounter = 0;
; static unsigned char rotationIgnoreUpFlag = 0, rotationIgnoreDownFlag = 0;  // flag indicating that the rotary encoder phase 1 or 2 input pins
; 	   				 					  	   						  		// have been low too long
; static unsigned char rotEncSwitchPress;
; static unsigned char holdServiceFlag = 0;			 // prevents switch press isr from running a second time
; 	   				 				   				 // when switch is held down.
; static unsigned char rotEncRotationDirection = 0, rotEncRotationPhase1 = ROTENCNOROTATION;
; static unsigned char newUpdateFlag = 0;
; static unsigned char lastAction = LASTACTIONPUSH; // variable used as a flag indicating to the main software
; 	   				 			  				  // when switch push action has been serviced or not.  
; 												  // Flag set to LASTACTIONROTATE after push has been serviced.
; 												  
; static unsigned char switchPinReading = 0;	 // variable used in switch interrupt service routine to store 
; 	   				 			   	 	 // reading of switch input pin.				
; 
; static unsigned char debounceFlag = DEBOUNCEFLAGOFF; // status flag used to indicate that switch is in
; 	   				 			   	 				   // debouncing state which ignores switch input during
; 													   // this duration of time.
; static unsigned char debounceDelay0, debounceDelay1;
; static unsigned char testingdebug = 0;
; 
; static unsigned char serviceReqFlag = SERVICEREQFLAGNO;
; 													 
; /*======================= static function prototyping =========================*/
; static unsigned char rotEncRead(void);
; static unsigned char rotEncTranslate(unsigned char encoder2);
; static unsigned char rotEncProcess(unsigned char shaft);
; static unsigned char retemp, retemp2, tempdebug;
; static void rotEncTimerReset(unsigned char timerSelectx);
; static void rotEncFunction (unsigned char rotDirectionx, unsigned char currentStatex);
; static unsigned char rotEncToggleBit(unsigned char bytex, unsigned char bitx);
; void rotEncDebounceOverFlow_isr(void);
; static void rotEncBeginDebounce(void);
; static void serviceSelectionTimeOut(void);
; static void enableSelectionTimeOut(void);
; void rotEncHalfRotationIgnoreTimerOverFlow_isr(void);
; static void rotationIgnoreTimerReset(void);
; static void rotationIgnoreTimerOn(void);
; static void rotationIgnoreTimerOff(void);
; 
; void rotEncDebug (void)
; {
	.dbline 109
;  	 DDRC = 0X03;
	ldi R24,3
	out 0x14,R24
	.dbline 110
; 	 PORTC = 0X03;
	out 0x15,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncUsingInterruptsInit _rotEncUsingInterruptsInit fV
;     switchDDRx -> y+30
;     switchPinx -> y+28
;     switchBitx -> y+26
;    switchPortx -> y+24
;       downDDRx -> y+22
;       downPinx -> y+20
;       downBitx -> y+18
;      downPortx -> y+16
;         upDDRx -> y+14
;         upPinx -> y+12
;         upBitx -> y+10
;        upPortx -> y+8
; debounceTimerx -> R12
;   timerSelectx -> R10
	.even
_rotEncUsingInterruptsInit::
	st -y,R10
	st -y,R12
	mov R12,R18
	mov R10,R16
	sbiw R28,6
	.dbline -1
	.dbline 138
; }
; 
; /*
; void rotEncInit(volatile unsigned char *upPortx, int upBitx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *switchPortx, int switchPinx)
; {
;  	 upPort = upPortx;
; 	 downPort = downPortx;
; 	 switchPort = switchPortx;
; 	 
; 	 upPin = upPinx;
; 	 downPin = downPinx;
; 	 switchPin = switchPinx; 
; 	 
; 	 encoderState = 0;
; 	 rotEncoderAction = 0;
; 	 
; 	 
; }*/
; 
; /******************************************************************************/
; /* Name: rotEncUsingInterruptsInit
; /* Desc: initializes rotary encoder with interrupt driven switch, and rotation
; /*
; /*
; /*
; /******************************************************************************/
; void rotEncUsingInterruptsInit(unsigned char timerSelectx, unsigned char debounceTimerx, volatile unsigned char *upPortx, int upBitx, volatile unsigned char *upPinx, volatile unsigned char *upDDRx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *downPinx, volatile unsigned char *downDDRx, volatile unsigned char *switchPortx, int switchBitx, volatile unsigned char *switchPinx, volatile unsigned char *switchDDRx)
; {
	.dbline 139
;  	 upPort = upPortx;					// rotary encoder phase 1, and phase 2 pin assignments
	ldd R0,y+8
	ldd R1,y+9
	sts _upPort+1,R1
	sts _upPort,R0
	.dbline 140
; 	 downPort = downPortx;
	ldd R0,y+16
	ldd R1,y+17
	sts _downPort+1,R1
	sts _downPort,R0
	.dbline 141
; 	 switchPort = switchPortx;
	ldd R0,y+24
	ldd R1,y+25
	sts _switchPort+1,R1
	sts _switchPort,R0
	.dbline 143
; 	 
; 	 upBit = upBitx;		  			
	ldd R0,y+10
	ldd R1,y+11
	sts _upBit+1,R1
	sts _upBit,R0
	.dbline 144
; 	 downBit = downBitx;
	ldd R0,y+18
	ldd R1,y+19
	sts _downBit+1,R1
	sts _downBit,R0
	.dbline 145
; 	 switchBit = switchBitx; 
	ldd R0,y+26
	ldd R1,y+27
	sts _switchBit+1,R1
	sts _switchBit,R0
	.dbline 147
; 	 
; 	 downPin = downPinx;
	ldd R0,y+20
	ldd R1,y+21
	sts _downPin+1,R1
	sts _downPin,R0
	.dbline 148
; 	 upPin = upPinx;
	ldd R0,y+12
	ldd R1,y+13
	sts _upPin+1,R1
	sts _upPin,R0
	.dbline 149
; 	 switchPin = switchPinx;
	ldd R0,y+28
	ldd R1,y+29
	sts _switchPin+1,R1
	sts _switchPin,R0
	.dbline 151
; 	 
; 	 upDDR = upDDRx;
	ldd R0,y+14
	ldd R1,y+15
	sts _upDDR+1,R1
	sts _upDDR,R0
	.dbline 152
; 	 downDDR = downDDRx;
	ldd R0,y+22
	ldd R1,y+23
	sts _downDDR+1,R1
	sts _downDDR,R0
	.dbline 153
; 	 switchDDR = switchDDRx;
	ldd R0,y+30
	ldd R1,y+31
	sts _switchDDR+1,R1
	sts _switchDDR,R0
	.dbline 155
; 	 
; 	 debounceTimer = debounceTimerx;
	sts _debounceTimer,R12
	.dbline 157
; 	 
; 	 encoderState = 0;
	clr R2
	sts _encoderState,R2
	.dbline 158
; 	 rotEncoderAction = 0;
	sts _rotEncoderAction,R2
	.dbline 160
; 	 
; 	 rotEncRunningRotationalCounter = 0;
	sts _rotEncRunningRotationalCounter,R2
	.dbline 161
; 	 timerSelect = timerSelectx;
	sts _timerSelect,R10
	.dbline 163
; 	 
; 	 rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 165
; 	 
; 	 timerInit (timerSelect, 0); // intitialize idle timeout timer for menus.  When sample rate menu is idle for n
	clr R18
	mov R16,R10
	xcall _timerInit
	.dbline 168
; 	 		   				 	 // seconds it, the system jumps back to default menu "Volume"
; 	 		   				 	 
; 	 timerInit(debounceTimer, DEBOUNCETIME); // Initialize debounce timer used to debounce the push button switch
	ldi R18,250
	lds R16,_debounceTimer
	xcall _timerInit
	.dbline 171
; 	 						  	  			  				   // on rotary encoder
; 	 
; 	 externalInterruptInit(switchPort, switchBit, switchDDR, SWITCHPULL, SWITCHTRIGGER);
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	std y+3,R25
	std y+2,R24
	lds R2,_switchDDR
	lds R3,_switchDDR+1
	std y+1,R3
	std y+0,R2
	lds R18,_switchBit
	lds R19,_switchBit+1
	lds R16,_switchPort
	lds R17,_switchPort+1
	xcall _externalInterruptInit
	.dbline 173
; 	 
; 	 externalInterruptInit(upPort, upBit, upDDR, ROTATIONPULL, ROTATIONTRIGGER); // rotary phase1 interrupt. up Interrupt
	ldi R24,2
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_upDDR
	lds R3,_upDDR+1
	std y+1,R3
	std y+0,R2
	lds R18,_upBit
	lds R19,_upBit+1
	lds R16,_upPort
	lds R17,_upPort+1
	xcall _externalInterruptInit
	.dbline 174
; 	 externalInterruptInit(downPort, downBit, downDDR, DOWNROTATIONPULL, DOWNROTATIONTRIGGER); // // added to fix rot enc bug 1.  rotary encoder phase 2 interrupt
	ldi R24,1
	ldi R25,0
	std y+5,R25
	std y+4,R24
	clr R2
	clr R3
	std y+3,R3
	std y+2,R2
	lds R2,_downDDR
	lds R3,_downDDR+1
	std y+1,R3
	std y+0,R2
	lds R18,_downBit
	lds R19,_downBit+1
	lds R16,_downPort
	lds R17,_downPort+1
	xcall _externalInterruptInit
	.dbline 176
; 	 
; 	 rotEncLevelInit (LEVELMAXDEFAULT, LEVELMINDEFAULT, LEVELSTARTUPDEFAULT);
	ldi R24,30
	std y+0,R24
	clr R18
	ldi R16,76
	xcall _rotEncLevelInit
	.dbline 178
; 	 
; 	 lastAction = LASTACTIONROTATE; //LASTACTIONPUSH; //Feb. 14, 2013 modification used to allow firmware version display
	clr R2
	sts _lastAction,R2
	.dbline 179
; 	 rotEncRotationPhase1 = ROTENCNOROTATION;
	sts _rotEncRotationPhase1,R2
	.dbline 181
; 	 
; 	 currentLevel = LEVELSTARTUPDEFAULT; // March 21, 2013 - added
	ldi R24,30
	sts _currentLevel,R24
	.dbline 182
; 	 currentPair = 0;
	sts _currentPair,R2
	.dbline 183
; 	 currentGroup = 0;
	sts _currentGroup,R2
	.dbline 184
; 	 currentSampleRate = 0;
	sts _currentSampleRate,R2
	.dbline 185
; 	 switchPinReading  = 0;
	sts _switchPinReading,R2
	.dbline 186
; 	 debounceFlag = DEBOUNCEFLAGOFF; // debounce flag
	sts _debounceFlag,R2
	.dbline 187
; 	 debounceDelay0 = 0;
	sts _debounceDelay0,R2
	.dbline 188
; 	 debounceDelay1 = 0;
	sts _debounceDelay1,R2
	.dbline 189
; 	 serviceReqFlag = SERVICEREQFLAGNO;
	sts _serviceReqFlag,R2
	.dbline -2
L2:
	.dbline 0 ; func end
	adiw R28,6
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l switchDDRx 30 pc
	.dbsym l switchPinx 28 pc
	.dbsym l switchBitx 26 I
	.dbsym l switchPortx 24 pc
	.dbsym l downDDRx 22 pc
	.dbsym l downPinx 20 pc
	.dbsym l downBitx 18 I
	.dbsym l downPortx 16 pc
	.dbsym l upDDRx 14 pc
	.dbsym l upPinx 12 pc
	.dbsym l upBitx 10 I
	.dbsym l upPortx 8 pc
	.dbsym r debounceTimerx 12 c
	.dbsym r timerSelectx 10 c
	.dbend
	.dbfunc e rotEncLevelInit _rotEncLevelInit fV
;  levelStartUpx -> y+0
;      levelMinx -> R18
;      levelMaxx -> R16
	.even
_rotEncLevelInit::
	.dbline -1
	.dbline 209
; 	 
; //	 rotationIgnoreTimer = TIMER2;
; 	 // jan 14, 2013 testing of timer2
; //	 timerInit(rotationIgnoreTimer, 255);  // TIMER2 is an 8 bit timer therefore 255 is max comparator value
; //	 rotationIgnoreUpCounter = 0;
; //	 rotationIgnoreDownCounter = 0;
; //	 rotationIgnoreUpFlag = ROTATIONIGNOREFLAGNO;
; //	 rotationIgnoreDownFlag = ROTATIONIGNOREFLAGNO;
; 	 
; }
; 
; /******************************************************************************/
; /* Name: rotEncLevelInit
; /* Desc: Intializes the conditions for the level when rotary encoder is rotated
; /*
; /*
; /*
; /******************************************************************************/
; void rotEncLevelInit (unsigned char levelMaxx, unsigned char levelMinx, unsigned char levelStartUpx)
; {
	.dbline 210
;  	 levelMax = levelMaxx;
	sts _levelMax,R16
	.dbline 211
; 	 levelMin = levelMinx;
	sts _levelMin,R18
	.dbline 212
; 	 levelStartUp = levelStartUpx;
	ldd R0,y+0
	sts _levelStartUp,R0
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbsym l levelStartUpx 0 c
	.dbsym r levelMinx 18 c
	.dbsym r levelMaxx 16 c
	.dbend
	.area vector(rom, abs)
	.org 28
	jmp _rotEncUpExternalInterrupt_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e rotEncUpExternalInterrupt_isr _rotEncUpExternalInterrupt_isr fV
	.even
_rotEncUpExternalInterrupt_isr::
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R24
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 230
; 	 
; }
; 
; 
; 
; /******************************************************************************/
; /* Name: rotEncUpExternalInterrupt_isr
; /* Desc: Using external interrupts, this interrupt service routine translate
; /* 		 the rotation into information indicating an up or down rotation. Currently
; /*		 interrupt occurs on a falling edge.
; /*
; /*		 ALSO updates the pair select, volume level, group select and smux values
; /*		 after a rotation is detected.
; /*
; /******************************************************************************/
; #pragma interrupt_handler rotEncUpExternalInterrupt_isr:iv_EXT_INT6
; void rotEncUpExternalInterrupt_isr(void)
; {
	.dbline 237
;  	 
; 	 //retemp = (*downPin & downBit);
; 	 
; 	 //retemp = PINE & BIT6;
; 	 //upPinLevel = *downPin & downBit;
; 	 
; 	 if ((*downPin & downBit) == 0) // counter clock wise
	lds R2,_downBit
	lds R3,_downBit+1
	lds R30,_downPin
	lds R31,_downPin+1
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	tst R4
	brne L5
	tst R5
	brne L5
X0:
	.dbline 238
; 	 {
	.dbline 243
; 	  	// ROT ENC BUG 1: when knob is rotated slightly in the up direction, software is fooled
; 		// into believing there was a full turn in the right direction.  added bug fix to look at
; 		// phase 2 input from rotary encoder to ensure there was also a pulse there before assuming
; 		// that the rotation is in the up direction.
; 		rotEncRotationPhase1 = ROTENCDOWN; // added to fix rot enc bug 1
	ldi R24,2
	sts _rotEncRotationPhase1,R24
	.dbline 252
; 	  	
; // jan 16, 2013 rotationIgnoreTimerOn(); // NOT NEEDEd SOLVED ANOTHER WAY turn timer on to count how long the low pulse width is.  If low pulse width
; 								 // is greater than n seconds ie. 300ms then the knob is stuck on a partial pulse 
; 								 // turn.  This can cause problems!  Need to handle this situtation a little
; 								 // differently.
; 		
; 		
; 		
; 	 }
	xjmp L6
L5:
	.dbline 254
; 	 else // clock wise
; 	 {
	.dbline 255
; 	  	 rotEncRotationPhase1 = ROTENCUP; // added to fix rot enc bug 1
	ldi R24,1
	sts _rotEncRotationPhase1,R24
	.dbline 258
; 		 //rotEncRotationDirection = ROTENCUP;
; 		 
; 	 }
L6:
	.dbline 264
; 	 
; 	 // update variables depending on the current state.  Specific to 32ME
; 	 //rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
; 	 
; //dec 21, 2012	 lastAction = LASTACTIONROTATE;
; 	 NOP();
	nop
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R24,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc s rotationIgnoreTimerOn _rotationIgnoreTimerOn fV
	.even
_rotationIgnoreTimerOn:
	.dbline -1
	.dbline 270
; 	 //RIGHT_ENCODER_UPDATE();
; 	 
; }
; 
; static void rotationIgnoreTimerOn(void)
; {
	.dbline 271
;  	 timerOff(rotationIgnoreTimer);
	lds R16,_rotationIgnoreTimer
	xcall _timerOff
	.dbline 273
; 	// rotationIgnoreTimerReset();
;  	 timerOn(rotationIgnoreTimer);
	lds R16,_rotationIgnoreTimer
	xcall _timerOn
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s rotationIgnoreTimerOff _rotationIgnoreTimerOff fV
	.even
_rotationIgnoreTimerOff:
	.dbline -1
	.dbline 277
; }
; 
; static void rotationIgnoreTimerOff(void)
; {
	.dbline 278
;  	   timerOff(rotationIgnoreTimer);
	lds R16,_rotationIgnoreTimer
	xcall _timerOff
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s rotationIgnoreUpCounterReset _rotationIgnoreUpCounterReset fV
	.even
_rotationIgnoreUpCounterReset:
	.dbline -1
	.dbline 282
; }
; 
; static void rotationIgnoreUpCounterReset(void)
; {
	.dbline 283
;  	 rotationIgnoreUpCounter = 0;
	clr R2
	sts _rotationIgnoreUpCounter,R2
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s rotationIgnoreDownCounterReset _rotationIgnoreDownCounterReset fV
	.even
_rotationIgnoreDownCounterReset:
	.dbline -1
	.dbline 287
; }
; 
; static void rotationIgnoreDownCounterReset(void)
; {
	.dbline 288
; 	 rotationIgnoreDownCounter = 0;
	clr R2
	sts _rotationIgnoreDownCounter,R2
	.dbline -2
L10:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 24
	jmp _rotEncDownExternalInterrupt_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e rotEncDownExternalInterrupt_isr _rotEncDownExternalInterrupt_isr fV
	.even
_rotEncDownExternalInterrupt_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	st -y,R10
	.dbline -1
	.dbline 299
; }
; 
; 
; /*******************************************************************************
; /* Name: rotEncDownExternalInterrupt_isr
; /* Desc: function needed to fix "ROT ENC BUG 1"
; /******************************************************************************/
; #pragma interrupt_handler rotEncDownExternalInterrupt_isr:iv_EXT_INT5
; // added to fix rot enc bug 1
; void rotEncDownExternalInterrupt_isr(void)
; {
	.dbline 300
;  	 upPinLevel = *upPin & upBit;
	lds R2,_upBit
	lds R3,_upBit+1
	lds R30,_upPin
	lds R31,_upPin+1
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	sts _upPinLevel,R4
	.dbline 301
; 	 downPinLevel = *downPin & downBit;
	lds R2,_downBit
	lds R3,_downBit+1
	lds R30,_downPin
	lds R31,_downPin+1
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	sts _downPinLevel,R4
	.dbline 303
; 	 
; 	 NOP();
	nop
	.dbline 309
; 	 
; // jan 16, reference	 rotationIgnoreFlag = ROTATIONIGNOREFLAGYES
; 	
;   // If statement executes code on a rising edge of this dual edge interrupt.  Added this if statement to improve performance of
;   // knob.  Previously, this function was created for a rising edge trigger.	 
;   if (downPinLevel != PINLEVELLOW)
	tst R4
	brne X9
	xjmp L12
X9:
X1:
	.dbline 310
;   {
	.dbline 316
; 	 // The following if statement required to solve problem with rotary encoder rotation input.
; 	 // description of problem: when knob rotated a 1/4 turn, then back to its original position, this should
; 	 // not be detected by the software as a rotation.  This if statement used to help ignore this false rotation.
; 	 // False rotation occurs if on the falling edge and rising edge of the rotary encoder input phase 1, the value
; 	 // of phase 2 is the same.  ie. on falling and rising edge of phase 1, phase 2 = high both times.
; 	 if (tempUpPinLevel == upPinLevel)
	lds R2,_upPinLevel
	lds R3,_tempUpPinLevel
	cp R3,R2
	brne L14
X2:
	.dbline 317
; 	 {
	.dbline 318
; 	  	NOP();
	nop
	.dbline 320
; 	  	// Do nothing because rotary encoder has encountered an error state.
; 	 }
	xjmp L15
L14:
	.dbline 322
; 	 
; 	 else if (rotEncRotationPhase1 == ROTENCUP) // rotary encoder rotated in up directoin
	lds R24,_rotEncRotationPhase1
	cpi R24,1
	brne L16
X3:
	.dbline 323
; 	 {
	.dbline 324
; 	  	rotEncRotationDirection = ROTENCUP;
	ldi R24,1
	sts _rotEncRotationDirection,R24
	.dbline 328
; 		
; 		// Do not update selection (ie. current sample rate setting 30-50, or 60-100 etc.) the first time the knob
; 		// is rotated when display is displaying the title menu (ie. Volume, SR Sel).
; 		if (lastAction == LASTACTIONROTATE)
	lds R2,_lastAction
	tst R2
	brne L18
X4:
	.dbline 329
; 		{
	.dbline 331
; 		   // update variables depending on the current state.  Specific to 32ME
; 	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
	xcall _rotEncGetCurrentState
	mov R18,R16
	lds R16,_rotEncRotationDirection
	xcall _rotEncFunction
	.dbline 332
; 		}
	xjmp L19
L18:
	.dbline 335
; 		
; 		
; 		else if (rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE)
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brne L20
X5:
	.dbline 336
; 		{ // This else if needed due to bug.  unit was ignoring rotation on monitor select after 1 second timeout.
	.dbline 338
; 		   // update variables depending on the current state.  Specific to 32ME
; 	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
	xcall _rotEncGetCurrentState
	mov R18,R16
	lds R16,_rotEncRotationDirection
	xcall _rotEncFunction
	.dbline 339
; 		}
	xjmp L21
L20:
	.dbline 342
; 		// Update display with current setting without changes
; 		else
; 		{
	.dbline 343
; 		 	serviceReqFlag = SERVICEREQFLAGYES;
	ldi R24,1
	sts _serviceReqFlag,R24
	.dbline 344
; 		}
L21:
L19:
	.dbline 345
; 		enableSelectionTimeOut(); // after rotation, turn on timer to provide interrupt after n seconds to bring
	xcall _enableSelectionTimeOut
	.dbline 347
; 								  // LCD display back to the current selection title menu
; 	 }
	xjmp L17
L16:
	.dbline 348
; 	 else if (rotEncRotationPhase1 == ROTENCDOWN) // rotary encoder rotated in down direction
	lds R24,_rotEncRotationPhase1
	cpi R24,2
	brne L22
X6:
	.dbline 349
; 	 {
	.dbline 350
; 		 rotEncRotationDirection = ROTENCDOWN;
	ldi R24,2
	sts _rotEncRotationDirection,R24
	.dbline 353
; 		 
; 		 // Do not update selection the first time the knob is rotated within the current Title Menu.
; 		 if (lastAction == LASTACTIONROTATE)
	lds R2,_lastAction
	tst R2
	brne L24
X7:
	.dbline 354
; 		 {
	.dbline 356
; 		  	// update variables depending on the current state.  Specific to 32ME
; 	     	rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
	xcall _rotEncGetCurrentState
	mov R10,R16
	mov R18,R10
	lds R16,_rotEncRotationDirection
	xcall _rotEncFunction
	.dbline 357
; 		 }
	xjmp L25
L24:
	.dbline 358
; 		 else if (rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE)
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brne L26
X8:
	.dbline 359
; 		{ // This else if needed due to bug.  unit was ignoring rotation on monitor select after 1 second timeout.
	.dbline 361
; 		   // update variables depending on the current state.  Specific to 32ME
; 	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
	xcall _rotEncGetCurrentState
	mov R10,R16
	mov R18,R10
	lds R16,_rotEncRotationDirection
	xcall _rotEncFunction
	.dbline 362
; 		}
	xjmp L27
L26:
	.dbline 365
; 		 // update display without changing the setting.
; 		 else
; 		{
	.dbline 366
; 		 	serviceReqFlag = SERVICEREQFLAGYES;
	ldi R24,1
	sts _serviceReqFlag,R24
	.dbline 367
; 		}
L27:
L25:
	.dbline 369
; 		 
; 		 enableSelectionTimeOut(); // after rotation, turn on timer to provide interrupt after n seconds to bring
	xcall _enableSelectionTimeOut
	.dbline 371
; 								  // LCD display back to the current selection title menu
; 	 }
	xjmp L23
L22:
	.dbline 373
; 	 else
; 	 {
	.dbline 374
; 	  	 NOP(); // DO NOTHING - shoudl not be possible to get into here.
	nop
	.dbline 375
; 	 }
L23:
L17:
L15:
	.dbline 377
; 	 
; 	 rotEncRotationPhase1 = ROTENCNOROTATION; // reset rotEncRotationPhase1 flag so if this routine interrupts
	clr R2
	sts _rotEncRotationPhase1,R2
	.dbline 378
; 	 lastAction = LASTACTIONROTATE;	// moved here dec 21, 2012	  					  
	sts _lastAction,R2
	.dbline 380
;  
;   } // end if (downPinLevel != pinLevellOW)
	xjmp L13
L12:
	.dbline 383
; 	 
;   else // falling edge has occured jan 15, 2013
;   {
	.dbline 385
; 
; 	  tempUpPinLevel = upPinLevel;  // this temp variable needed to ensure that is a different edge on the Up phase
	lds R2,_upPinLevel
	sts _tempUpPinLevel,R2
	.dbline 389
; 	  				   				// if on falling, then rising edge of down phase, the up phase is the same value,
; 									// then this means a rotation did not happen and code should ignore the rotary
; 									// encoder input. 
;   }
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R10,y+
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.dbfunc s enableSelectionTimeOut _enableSelectionTimeOut fV
	.even
_enableSelectionTimeOut:
	.dbline -1
	.dbline 410
;    
; }
; 
; 
; 
; /******************************************************************************/
; /* Name: enableSelectionTimeout
; /* Desc: Resets and turns on the timer interrupt.  Timer used to time the current
; /*		 selection menue idle time to indicate to user its time to jump back to 
; /*		 the current settings Title menu.  
; /*
; /*
; /*		 ie. within Volume menu, when knob is rotated a value is displayed on 
; 		 	 character display indicating the current audio level ex 13 dB.  
; 			 After n seconds, instead of showing 13dB, the character display 
; 			 will indicate Volume instead.
; /*
; /*
; /******************************************************************************/
; static void enableSelectionTimeOut(void)
; {
	.dbline 411
;  	 timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 412
; 	 rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 413
; 	 timerReset(timerSelect);
	lds R16,_timerSelect
	xcall _timerReset
	.dbline 414
; 	 timerOn(timerSelect);
	lds R16,_timerSelect
	xcall _timerOn
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s serviceSelectionTimeOut _serviceSelectionTimeOut fV
	.even
_serviceSelectionTimeOut:
	.dbline -1
	.dbline 427
; 
; }
; 
; 
; /******************************************************************************/
; /* Name: serviceSelectionTimeOut
; /* Desc: Function used to service a rotation selection timeout.
; /*
; /*
; /*
; /******************************************************************************/
; static void serviceSelectionTimeOut(void)
; {
	.dbline 429
; 
;  	 lastAction = LASTACTIONROTATETIMEOUT;
	ldi R24,2
	sts _lastAction,R24
	.dbline 431
; 
;  	 if (rotaryEncoder_currentstate == ROTARYENCODER_GROUPSELECTOR_STATE || rotaryEncoder_currentstate == ROTARYENCODER_SAMPLERATESELECTOR_STATE)
	lds R2,_rotaryEncoder_currentstate
	lds R3,_rotaryEncoder_currentstate+1
	movw R24,R2
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	breq L32
X10:
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brne L30
X11:
L32:
	.dbline 432
; 	 {
	.dbline 434
; 	  	
; 		timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 435
; 	  	timerReset(timerSelect);
	lds R16,_timerSelect
	xcall _timerReset
	.dbline 436
; 		rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 437
; 		timerOn(timerSelect);
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 438
; 	 }
	xjmp L31
L30:
	.dbline 440
; 	 else
; 	 {
	.dbline 441
; 	  	 timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 442
; 		 rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 443
; 		 timerReset(timerSelect);
	lds R16,_timerSelect
	xcall _timerReset
	.dbline 444
; 	 }
L31:
	.dbline 446
; 	 
; 	 serviceReqFlag = SERVICEREQFLAGYES;
	ldi R24,1
	sts _serviceReqFlag,R24
	.dbline -2
L29:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 108
	jmp _rotEncTimerOverFlow_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e rotEncTimerOverFlow_isr _rotEncTimerOverFlow_isr fV
	.even
_rotEncTimerOverFlow_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 531
; 	 
; }
; 
; /******************************************************************************/
; /* Name: rotEncHalfRotationIgnoreTimerOverFlow_isr
; /* Desc: Timers sole purpose is to fix BUG by counting how long each low pulse is on both phases
; /* 		 of rotary encoder input.  If the low level pulse is longer than eg. 300ms
; /*		 then the next input from the rotary encoder should be ignored.  This is needed
; /*		 to fix BUG with rotary encoder hardware.
; 
; /*		 BUG: when knob is rotated a quarter pulse turn in the counter clockwise direction
; /*		 	  then rotated clock wise a quarter pulse turn in the clockwise direction,
; /*			  the unit will believe that there has been a full pulse rotation in the
; /*			  counter clockwise direction. (knob has x number of pulses per 360 degree rotation)
; /*
; /*
; /******************************************************************************/
; 
; /*#pragma interrupt_handler rotEncHalfRotationIgnoreTimerOverFlow_isr:iv_TIMER2_COMP 
; void rotEncHalfRotationIgnoreTimerOverFlow_isr(void)
; {
;  
;  	upPinLevel = *upPin & upBit;
; 	downPinLevel = *downPin & downBit;
; 	
; 	
; 	rotationIgnoreUpCounter++;
; 	rotationIgnoreDownCounter++;
; 	
; 	
; 	// One of the two phase inputs (phase1, phase2) from the rotary encodery
; 	// has a low pulse width exceeding the allowable maximimum time.  
; 	if ( (rotationIgnoreDownCounter >= HALFROTATIONIGNORETIME) && (upPinLevel | downPinLevel == 0) )
; 	{
; 	   
; 	   rotationIgnoreTimerOff();
; 	   rotationIgnoreDownFlag = ROTATIONIGNOREFLAGYES;
; 
; 	   
; // jan 15, 2013	   testingdebug = mainToggleBit(PORTA, BIT6); // for debugging.  used to toggle port to view delay on scope
; //	   PORTA = testingdebug; 
; //	   rotationIgnoreCounter = 0;
; 	}
; 	else if ( (rotationIgnoreDownCounter >= HALFROTATIONIGNORETIME) && (upPinLevel & downPinLevel == 1) )
; 	{
; 	 	 rotationIgnoreTimerOff();
;  		 rotationIgnoreDownFlag = ROTATIONIGNOREFLAGNO; // keep flag low because both phase1 and phase 2
; 		 					  							// rotary encoder input pins are high.
; 	}
; 	
; 	else
; 	{	
; 		// do nothign because time has not exceeded HALFROTATIONIGNORETIME
; 		NOP();
; 	}
; 	
; }*/
; 
; 
; /******************************************************************************/
; /* Name: rotEncTimerOverFlow_isr
; /* Desc: Timout used for rotary encoder idle in Sample Rate Select state.
;    	   
; 	   1. Timer used for some states ie Sample Rate State, when n (ie 30) seconds
; 	   	  of idle time has occured, the menu jumps back to the default menu state
; 		  (ie Volume state). 
; 		  
; 	   2. Timer used to enter Sample Rate Selector state when pushbutton knob is
; 	      held down for n seconds.
; 		 
; 	   3.Timeout used to indicate to user when the rotation selection has timed out
; 		 and it is now time for character display to jump back to the current
; 		 selections title menu:
; 		 
;    		 ie. within Volume menu, when knob is rotated a value is displayed on 
; 		 	 character display indicating the current audio level ex 13 dB.  
; 			 After n seconds, instead of showing 13dB, the character display 
; 			 will indicate Volume instead.
; /*
; /*
; /*
; /******************************************************************************/
; #pragma interrupt_handler rotEncTimerOverFlow_isr:iv_TIMER3_COMPB
; void rotEncTimerOverFlow_isr(void)
; {
	.dbline 533
; 	 // increment counter
; 	 rotEncCounter++;
	lds R24,_rotEncCounter
	subi R24,255    ; addi 1
	sts _rotEncCounter,R24
	.dbline 539
; 	 // When rotary encoder is left untouched for n seconds then unit will revert
; 	 // back to the default state.
; 	 
; 	 // first if statement used to detect a hold on the switch.  Once hold is detected, the unit enters into 
; 	 // Sample Rate select mode
; 	 if ((rotEncCounter == ROTENCHOLDTIME) && (rotEncSwitchPress == ROTENCSWITCHPRESSYES))
	cpi R24,2
	brne L34
X12:
	lds R24,_rotEncSwitchPress
	cpi R24,1
	brne L34
X13:
	.dbline 540
; 	 {
	.dbline 541
; 	  		holdServiceFlag = HOLDSERVICEFLAGYES; // This flag prevents switch isr from running state machine
	ldi R24,1
	sts _holdServiceFlag,R24
	.dbline 543
; 							  					  // a second time for a hold of switch.
; 			rotEncSwitchSetState(SWITCHHELDYES, SWITCHTIMEOUTNO);
	clr R18
	ldi R16,1
	xcall _rotEncSwitchSetState
	.dbline 545
; 			
; 	 }
	xjmp L35
L34:
	.dbline 549
; 	 // Rotatoin timeout.  When a rotation is made, the unit displays the current value ie (-35dBFS) when the
; 	 // knob is left untouched after a rotation, once the n (ie 1 second) second timeout is reached, the unit
; 	 // displays the title menu for the current state.
; 	 else if (rotEncCounter == ROTENCROTATETIMEOUT && lastAction == LASTACTIONROTATE)
	lds R24,_rotEncCounter
	cpi R24,6
	brne L36
X14:
	lds R2,_lastAction
	tst R2
	brne L36
X15:
	.dbline 550
; 	 {
	.dbline 551
; 	  	  serviceSelectionTimeOut();
	xcall _serviceSelectionTimeOut
	.dbline 552
; 	 }
	xjmp L37
L36:
	.dbline 554
; 	 
; 	 else if (rotEncCounter == ROTENCTIMEOUTTIME)  //idle for n time causing timeout to default state
	lds R24,_rotEncCounter
	cpi R24,20
	brne L38
X16:
	.dbline 555
; 	 {
	.dbline 556
; 	  		rotEncSwitchSetState(SWITCHHELDNO, SWITCHTIMEOUTYES);
	ldi R18,1
	clr R16
	xcall _rotEncSwitchSetState
	.dbline 557
; 	 }
L38:
L37:
L35:
	.dbline -2
L33:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.area vector(rom, abs)
	.org 52
	jmp _rotEncDebounceOverFlow_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e rotEncDebounceOverFlow_isr _rotEncDebounceOverFlow_isr fV
	.even
_rotEncDebounceOverFlow_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 569
; }
; 
; 
; /******************************************************************************/
; /* Name: rotEncDebounceOverFlow_isr
; /* Desc: Timer used to debounce rotary encoder switch
; /* 
; /*
; /******************************************************************************/
; #pragma interrupt_handler rotEncDebounceOverFlow_isr:iv_TIMER1_COMPB
; void rotEncDebounceOverFlow_isr(void)
; {
	.dbline 572
; 
; 	
; 	 if (debounceDelay0) // needed to fix bug with timer.  When timer compare interrupt starts the first time
	lds R2,_debounceDelay0
	tst R2
	breq L41
X17:
	.dbline 574
; 	 					 // it hits this interrupt after 20us.  Need to find out why later.  temp fix.
; 	 {
	.dbline 579
; 	  	
; 		//testingdebug = mainToggleBit(PORTD, BIT4); // for debugging.  used to toggle port to view delay on scope
; 	 	//PORTD = testingdebug;
; 	    
; 		timerOff(debounceTimer);
	lds R16,_debounceTimer
	xcall _timerOff
	.dbline 580
; 	 	debounceFlag = DEBOUNCEFLAGOFF;
	clr R2
	sts _debounceFlag,R2
	.dbline 582
; 	 
; 	 }
L41:
	.dbline 586
; 	 
; 	 
; 	 
; 	 debounceDelay0 = mainToggleBit(debounceDelay0, BIT1);
	ldi R18,2
	ldi R19,0
	lds R16,_debounceDelay0
	clr R17
	xcall _mainToggleBit
	sts _debounceDelay0,R16
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.dbfunc s rotEncTimerReset _rotEncTimerReset fV
;   timerSelectx -> <dead>
	.even
_rotEncTimerReset:
	st -y,r17
	st -y,r16
	.dbline -1
	.dbline 591
; }
; 
; 
; static void rotEncTimerReset(unsigned char timerSelectx)
; {
	.dbline 592
;  	 rotEncCounter = 0;
	clr R2
	sts _rotEncCounter,R2
	.dbline -2
L43:
	.dbline 0 ; func end
	adiw R28,2
	ret
	.dbsym l timerSelectx 0 c
	.dbend
	.dbfunc s rotEncFunction _rotEncFunction fV
;  currentStatex -> R10
;  rotDirectionx -> R20
	.even
_rotEncFunction:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 609
; 	 //timerReset(timerSelectx);
; 
; }
; 
; 
; /******************************************************************************/
; /* Name: rotEncFunction
; /* Desc: Dictates which value to update depending on current state.  Specific to
;    		 32 ME.
; /* 		 i. volume
; /*		 ii. pair select
; /*		 iii. group select
; /*		 iv. audio sample rate
; /*
; /******************************************************************************/
; static void rotEncFunction (unsigned char rotDirectionx, unsigned char currentStatex)
; {
	.dbline 610
;  	  switch (currentStatex)
	mov R22,R10
	clr R23
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L48
X18:
	cpi R22,2
	ldi R30,0
	cpc R23,R30
	breq L57
X19:
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X34
	xjmp L66
X34:
X20:
	cpi R22,4
	ldi R30,0
	cpc R23,R30
	brne X35
	xjmp L67
X35:
X21:
	xjmp L45
L48:
	.dbline 615
; 	  {
; 	   		 case ROTARYENCODER_VOLUME_STATE:
; 			 	  
; 				  // decrement current level control
; 				  if (rotDirectionx == ROTENCDOWN)
	cpi R20,2
	brne L49
X22:
	.dbline 616
; 				  {
	.dbline 617
; 				   	 	if (currentLevel <= levelMin)
	lds R2,_levelMin
	clr R3
	lds R4,_currentLevel
	clr R5
	cp R2,R4
	cpc R3,R5
	brlt L51
X23:
	.dbline 618
; 				  		{
	.dbline 619
; 		   	   	   	  	   currentLevel = levelMin; 
	sts _currentLevel,R2
	.dbline 620
; 				  		}
	xjmp L46
L51:
	.dbline 622
; 				  		else
; 				  		{
	.dbline 623
; 		   	   	   	  	 	currentLevel--; 
	lds R24,_currentLevel
	subi R24,1
	sts _currentLevel,R24
	.dbline 624
; 				  	    }
	.dbline 625
; 				  }
	xjmp L46
L49:
	.dbline 627
; 				  
; 				  else if (rotDirectionx == ROTENCUP)
	cpi R20,1
	breq X36
	xjmp L46
X36:
X24:
	.dbline 628
; 				  {
	.dbline 630
; 				   	   // increment level control
; 		 			   if (currentLevel >= levelMax)
	lds R2,_levelMax
	lds R3,_currentLevel
	cp R3,R2
	brlo L55
X25:
	.dbline 631
; 		 			   {
	.dbline 632
; 	   	   	   		   	  currentLevel = Volume_Max;	// reset
	ldi R24,76
	sts _currentLevel,R24
	.dbline 633
; 	   	 			   } 
	xjmp L46
L55:
	.dbline 635
; 		 			   else
; 		 			   {
	.dbline 636
; 	   	   	   		   	   currentLevel++;	//
	lds R24,_currentLevel
	subi R24,255    ; addi 1
	sts _currentLevel,R24
	.dbline 637
; 		 	   		   }
	.dbline 639
; 				  
; 				  }
	.dbline 641
; 			 
; 			 	  break;
	xjmp L46
L57:
	.dbline 645
; 				  
; 			 case ROTARYENCODER_PAIRSELECTOR_STATE:
; 				  
; 				  if (rotDirectionx == ROTENCUP)
	cpi R20,1
	brne L58
X26:
	.dbline 646
; 				  { 
	.dbline 647
; 			   	   	if ((0x7F & currentPair) >= CURRENTPAIRMAX)
	lds R24,_currentPair
	andi R24,127
	cpi R24,30
	brlo L60
X27:
	.dbline 648
; 			   	   	{
	.dbline 649
; 			       	   currentPair = CURRENTPAIRMIN;
	clr R2
	sts _currentPair,R2
	.dbline 650
; 			   	   	}
	xjmp L46
L60:
	.dbline 652
; 			   	   	else   
; 			   	   	{   
	.dbline 653
; 				   	   currentPair = currentPair + 2;
	lds R24,_currentPair
	subi R24,254    ; addi 2
	sts _currentPair,R24
	.dbline 654
; 				   	}
	.dbline 656
; 				   
; 				  }  
	xjmp L46
L58:
	.dbline 658
; 				 
; 				  else if (rotDirectionx == ROTENCDOWN)
	cpi R20,2
	breq X37
	xjmp L46
X37:
X28:
	.dbline 659
; 		 		  {
	.dbline 660
; 				  	 if ((0x7F & currentPair) <= CURRENTPAIRMIN)
	ldi R24,0
	lds R25,_currentPair
	andi R25,127
	cp R24,R25
	brlo L64
X29:
	.dbline 661
; 			   		 {
	.dbline 662
; 			      	  	currentPair = CURRENTPAIRMAX;
	ldi R24,30
	sts _currentPair,R24
	.dbline 664
; 				  
; 			   	  	 }
	xjmp L46
L64:
	.dbline 666
; 			   		 else
; 			   		 {   
	.dbline 667
; 			      	 	 currentPair = currentPair - 2;
	lds R24,_currentPair
	subi R24,2
	sts _currentPair,R24
	.dbline 668
;                	  	 }
	.dbline 669
; 				  }
	.dbline 670
; 				  break;
	xjmp L46
L66:
	.dbline 673
; 			
; 			 case ROTARYENCODER_GROUPSELECTOR_STATE:
; 			 	  currentGroup = rotEncToggleBit (currentGroup, BIT0);
	ldi R18,1
	lds R16,_currentGroup
	xcall _rotEncToggleBit
	sts _currentGroup,R16
	.dbline 675
; 				  
; 				  break;
	xjmp L46
L67:
	.dbline 679
; 			
; 			 case ROTARYENCODER_SAMPLERATESELECTOR_STATE:
; 			 	  
; 				  if (rotDirectionx == ROTENCUP)
	cpi R20,1
	brne L68
X30:
	.dbline 680
; 				  { 
	.dbline 681
; 			   	   	if ((0x7F & currentSampleRate) >= CURRENTSAMPLERATEMAX)
	lds R24,_currentSampleRate
	andi R24,127
	cpi R24,2
	brlo L70
X31:
	.dbline 682
; 			   	   	{
	.dbline 683
; 			       	   currentSampleRate = CURRENTSAMPLERATEMIN;
	clr R2
	sts _currentSampleRate,R2
	.dbline 684
; 			   	   	}
	xjmp L46
L70:
	.dbline 686
; 			   	   	else   
; 			   	   	{   
	.dbline 687
; 				   	   currentSampleRate = currentSampleRate + 1;
	lds R24,_currentSampleRate
	subi R24,255    ; addi 1
	sts _currentSampleRate,R24
	.dbline 688
; 				   	}
	.dbline 690
; 				   
; 				  }  
	xjmp L46
L68:
	.dbline 692
; 				 
; 				  else if (rotDirectionx == ROTENCDOWN)
	cpi R20,2
	brne L46
X32:
	.dbline 693
; 		 		  {
	.dbline 694
; 				  	 if ((currentSampleRate) <= CURRENTSAMPLERATEMIN)
	ldi R24,0
	lds R2,_currentSampleRate
	cp R24,R2
	brlo L74
X33:
	.dbline 695
; 			   		 {
	.dbline 696
; 			      	  	currentSampleRate = CURRENTSAMPLERATEMAX;
	ldi R24,2
	sts _currentSampleRate,R24
	.dbline 698
; 				  
; 			   	  	 }
	xjmp L46
L74:
	.dbline 700
; 			   		 else
; 			   		 {   
	.dbline 701
; 			      	 	 currentSampleRate = currentSampleRate - 1;
	lds R24,_currentSampleRate
	subi R24,1
	sts _currentSampleRate,R24
	.dbline 702
;                	  	 }
	.dbline 703
; 			      }
	.dbline 704
; 				  break;
	xjmp L46
L45:
	.dbline 707
; 			
; 			default:	  
; 	  		 	  NOP();
	nop
	.dbline 709
; 				  
; 	  	  } //switch
L46:
	.dbline 710
; 		  NOP();
	nop
	.dbline 711
; 		  serviceReqFlag = SERVICEREQFLAGYES;
	ldi R24,1
	sts _serviceReqFlag,R24
	.dbline -2
L44:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r currentStatex 10 c
	.dbsym r rotDirectionx 20 c
	.dbend
	.dbfunc s rotEncToggleBit _rotEncToggleBit fc
;       tempByte -> R10
;           bitx -> R18
;          bytex -> R16
	.even
_rotEncToggleBit:
	st -y,R10
	.dbline -1
	.dbline 715
; } // end of function
; 
; static unsigned char rotEncToggleBit(unsigned char bytex, unsigned char bitx)
; {
	.dbline 719
;  	unsigned char tempByte;
; 	
; 	// toggle neccessary bits
; 	tempByte = bytex;
	mov R10,R16
	.dbline 720
; 	tempByte = ~tempByte;
	com R10
	.dbline 721
; 	tempByte &= (tempByte & bitx);
	mov R2,R10
	and R2,R18
	and R10,R2
	.dbline 724
; 	
; 	// append to original byte
; 	bytex &= ~bitx;
	mov R2,R18
	com R2
	and R16,R2
	.dbline 725
; 	bytex |= tempByte;
	or R16,R10
	.dbline 727
; 	
; 	return bytex;
	.dbline -2
L76:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r tempByte 10 c
	.dbsym r bitx 18 c
	.dbsym r bytex 16 c
	.dbend
	.dbfunc e rotEncGetRotation _rotEncGetRotation fc
; rotationDirectionTemp -> R16
	.even
_rotEncGetRotation::
	.dbline -1
	.dbline 742
; }
; 
; /*========================  GETS =============================================*/
; 
; /******************************************************************************/
; /* Name: rotEncGetRotation
; /* Desc: gets the direction of rotation sensed by the rotary encoder and returns
; /* 		 it as a value.  This routine also clears the direction rotated once rotation
; 		 direction is returned.
; /*
; /*
; /*
; /******************************************************************************/
; unsigned char rotEncGetRotation(void)
; {
	.dbline 745
;  		 unsigned char rotationDirectionTemp;
; 		 
; 		 rotationDirectionTemp = rotEncRotationDirection;
	lds R16,_rotEncRotationDirection
	.dbline 746
; 		 rotEncRotationDirection = ROTENCNOROTATION;
	clr R2
	sts _rotEncRotationDirection,R2
	.dbline 748
; 		 
; 		 return rotationDirectionTemp;
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbsym r rotationDirectionTemp 16 c
	.dbend
	.dbfunc e rotEncGetPair _rotEncGetPair fc
	.even
_rotEncGetPair::
	.dbline -1
	.dbline 752
; }
; 
; unsigned char rotEncGetPair(void)
; {
	.dbline 753
;  		 return currentPair;
	lds R16,_currentPair
	.dbline -2
L78:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetLevel _rotEncGetLevel fc
	.even
_rotEncGetLevel::
	.dbline -1
	.dbline 759
; 
; }
; 
; 
; unsigned char rotEncGetLevel(void)
; {
	.dbline 760
;  		 return currentLevel;
	lds R16,_currentLevel
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetGroup _rotEncGetGroup fc
	.even
_rotEncGetGroup::
	.dbline -1
	.dbline 765
; 
; }
; 
; unsigned char rotEncGetGroup(void)
; {
	.dbline 766
;  		 return currentGroup;
	lds R16,_currentGroup
	.dbline -2
L80:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetSampleRate _rotEncGetSampleRate fc
	.even
_rotEncGetSampleRate::
	.dbline -1
	.dbline 771
; 
; }
; 
; unsigned char rotEncGetSampleRate(void)
; {
	.dbline 772
;  		 return currentSampleRate;
	lds R16,_currentSampleRate
	.dbline -2
L81:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetLastAction _rotEncGetLastAction fc
	.even
_rotEncGetLastAction::
	.dbline -1
	.dbline 777
; 
; }
; 
; unsigned char rotEncGetLastAction(void)
; {
	.dbline 778
;  		 return lastAction;
	lds R16,_lastAction
	.dbline -2
L82:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetServiceReqFlag _rotEncGetServiceReqFlag fc
; serviceReqFlagx -> R16
	.even
_rotEncGetServiceReqFlag::
	.dbline -1
	.dbline 783
; 
; }
; 
; unsigned char rotEncGetServiceReqFlag(void)
; {
	.dbline 784
;  		 unsigned char serviceReqFlagx = SERVICEREQFLAGNO;
	.dbline 786
; 		 
; 		 serviceReqFlagx = serviceReqFlag;
	lds R16,_serviceReqFlag
	.dbline 787
; 		 serviceReqFlag = SERVICEREQFLAGNO;
	clr R2
	sts _serviceReqFlag,R2
	.dbline 788
; 		 return serviceReqFlagx;
	.dbline -2
L83:
	.dbline 0 ; func end
	ret
	.dbsym r serviceReqFlagx 16 c
	.dbend
	.dbfunc e rotEncSetCurrentSampleRate _rotEncSetCurrentSampleRate fV
; currentSampleRatex -> R16
	.even
_rotEncSetCurrentSampleRate::
	.dbline -1
	.dbline 795
; 
; }
; 
; 
; /*=============================== SETS =======================================*/
; void rotEncSetCurrentSampleRate(unsigned char currentSampleRatex)
; {
	.dbline 796
;  	 currentSampleRate = (currentSampleRatex & 0x03);
	mov R24,R16
	andi R24,3
	sts _currentSampleRate,R24
	.dbline -2
L84:
	.dbline 0 ; func end
	ret
	.dbsym r currentSampleRatex 16 c
	.dbend
	.dbfunc e rotEncSetCurrentGroup _rotEncSetCurrentGroup fV
;  currentGroupx -> R16
	.even
_rotEncSetCurrentGroup::
	.dbline -1
	.dbline 801
; 
; }
; 
; void rotEncSetCurrentGroup(unsigned char currentGroupx)
; {
	.dbline 802
;  	 currentGroup = (currentGroupx & BIT0); // March 27, 2013 (& BIT0) added.
	mov R24,R16
	andi R24,1
	sts _currentGroup,R24
	.dbline -2
L85:
	.dbline 0 ; func end
	ret
	.dbsym r currentGroupx 16 c
	.dbend
	.area vector(rom, abs)
	.org 20
	jmp _switchExternalInterrupt_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
	.dbfunc e switchExternalInterrupt_isr _switchExternalInterrupt_isr fV
	.even
_switchExternalInterrupt_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 816
; 
; }
; 
; /******************************************************************************/
; /* Name: externalInterrupt_isr
; /* Desc: external interrupt service routing for rotary encoder switch when
; /* 		 depressed.
; 
; /******************************************************************************/
; 
; #pragma interrupt_handler switchExternalInterrupt_isr:iv_EXT_INT4
; 
; void switchExternalInterrupt_isr(void)
; {
	.dbline 828
;  	
; 	// The switch interrupt currently set to "Toggle" therefore, both falling and rising
; 	// edges will trigger this interrupt.  Turns on and resets timers to start counting 
; 	// counting will stop once switch is released.  If the count is larger than time n,
; 	// then system will go into sample rate select mode (smux1, smux2, smux4 select).  If
; 	// the switch was not held for n seconds, then this is just a normal push, therefore goto next
; 	// state on the list.
; 	 
; 	 // following "switchPinReading = *switchPin & switchBit;" statement is time critical when reading PINx.  
; 	 // This must be the very first line within the interrupt routine.
; 	 
; 	 switchPinReading = *switchPin & switchBit;
	lds R2,_switchBit
	lds R3,_switchBit+1
	lds R30,_switchPin
	lds R31,_switchPin+1
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	sts _switchPinReading,R4
	.dbline 831
; 	 
; 	 // interrupt occured due to the initial depress of pushbutton
; 	 if ((switchPinReading==0) && (debounceFlag==DEBOUNCEFLAGOFF)) // rotary encoder switch pushed
	tst R4
	brne L87
X38:
	lds R2,_debounceFlag
	tst R2
	brne L87
X39:
	.dbline 832
; 	 {	
	.dbline 834
; 		
; 		rotEncSwitchPress = ROTENCSWITCHPRESSYES;
	ldi R24,1
	sts _rotEncSwitchPress,R24
	.dbline 836
; 
; 		timerOn(timerSelect); // begin timer to count if pushbutton is being held down for a duration of n
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 839
; 							  // seconds.  used to get into sample rate state.
; 		
; 		rotEncTimerReset(timerSelect); // resets timer
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 841
; 	 
; 	 }
	xjmp L88
L87:
	.dbline 843
; 	 // interrupt occured due to release of pushbutton
; 	 else if (debounceFlag == DEBOUNCEFLAGOFF)// goto next state of rotary encoder // rotary encoder switch released
	lds R2,_debounceFlag
	tst R2
	brne L89
X40:
	.dbline 844
; 	 { 
	.dbline 846
; 	  	  //lastAction = LASTACTIONPUSH; commented out on March 21, 2013  to fix bug C
; 	  	  rotEncSwitchPress = ROTENCSWITCHPRESSNO;
	clr R2
	sts _rotEncSwitchPress,R2
	.dbline 847
; 		  rotEncBeginDebounce(); // initiate debounce to ignore switch input while debouncing
	xcall _rotEncBeginDebounce
	.dbline 850
; 		  
; 		  
; 		  if ((rotEncCounter <=  ROTENCHOLDTIME) && (holdServiceFlag == HOLDSERVICEFLAGNO))
	ldi R24,2
	lds R2,_rotEncCounter
	cp R24,R2
	brlo L91
X41:
	lds R2,_holdServiceFlag
	tst R2
	brne L91
X42:
	.dbline 851
; 		  { // Switch was not held down.  Just cycling through the menu's using the pushbutton.
	.dbline 852
; 		   	 rotEncSwitchSetState(SWITCHHELDNO, SWITCHTIMEOUTNO);
	clr R18
	clr R16
	xcall _rotEncSwitchSetState
	.dbline 853
; 		  }
	xjmp L92
L91:
	.dbline 855
; 		  else
; 		  { // Switch was held down!
	.dbline 857
; 		   	  //rotEncSwitchSetState(SWITCHHELDYES, SWITCHTIMEOUTNO);
; 			  holdServiceFlag = HOLDSERVICEFLAGNO;
	clr R2
	sts _holdServiceFlag,R2
	.dbline 858
; 			  NOP(); // do nothing.  debugging.
	nop
	.dbline 860
; 			  
; 			  timerOff(timerSelect); 		   // added jan 15, 2013 
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 861
; 			  rotEncTimerReset(timerSelect);   // added jan 15, 2103
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 862
; 			  timerOn(timerSelect);
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 863
; 		  }
L92:
	.dbline 864
; 		  lastAction = LASTACTIONPUSH; // moved here March 21, 2013 - bug c
	ldi R24,1
	sts _lastAction,R24
	.dbline 868
; 		  
; /* jan 15, 2013 timerOff(timerSelect); // jan 15, 2013fix for bug jumping into sr menu
; 		  rotEncTimerReset(timerSelect); // jan 15, 2013 fix for bug with firmware jumping into SR menu when cycling through menus*/
; 	 }
	xjmp L90
L89:
	.dbline 870
; 	 else
; 	 {
	.dbline 871
; 	  	 NOP(); //do nothing because in a debounce mode.
	nop
	.dbline 873
; 	 
; 	 }
L90:
L88:
	.dbline 875
; 	 
; 	 NOP(); // for debugging
	nop
	.dbline -2
L86:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.dbfunc s rotEncBeginDebounce _rotEncBeginDebounce fV
	.even
_rotEncBeginDebounce:
	.dbline -1
	.dbline 879
; }
; 
; static void rotEncBeginDebounce(void)
; {
	.dbline 880
;  	 timerOff(debounceTimer);
	lds R16,_debounceTimer
	xcall _timerOff
	.dbline 881
; 	 debounceFlag = DEBOUNCEFLAGON; // set flag to indicate switch is in a debounce state which will ignore
	ldi R24,1
	sts _debounceFlag,R24
	.dbline 886
; 	 			   	 				  // rotary encoder switch input during this time.
; 	 //timerReset(debounceTimer);
; 	 
; 	 //PORTD |= 0X10; // DEBUG REMOVE WHEN COMPLETE
; 	 timerOn(debounceTimer);
	lds R16,_debounceTimer
	xcall _timerOn
	.dbline -2
L93:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncSwitchSetState _rotEncSwitchSetState fV
; switchTimeOutx -> R20
; switchHoldTimex -> R22
	.even
_rotEncSwitchSetState::
	st -y,R20
	st -y,R22
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 901
; 	 
; 									  
; }
; 
; 
; 
; /*******************************************************************************
; /*  Name rotEncSwitchState
; /*  Desc: Function is called by the switch interrupt routine.  This function
; 		  used to set the current state of the switch pushbutton.  
; /*		  
; /*
; /******************************************************************************/
; void rotEncSwitchSetState (unsigned char switchHoldTimex, unsigned char switchTimeOutx )
; {
	.dbline 903
;  	  // set state to sample rate selector state when switch is held down
; 	  if (switchHoldTimex == SWITCHHELDYES)
	cpi R22,1
	brne L95
X43:
	.dbline 904
; 	  {
	.dbline 905
; 	   	   rotaryEncoder_currentstate = ROTARYENCODER_SAMPLERATESELECTOR_STATE;
	ldi R24,4
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 906
; 		   switchHoldTimex = SWITCHHELDNO;
	clr R22
	.dbline 907
; 		   timerOn(timerSelect);
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 908
; 		   rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 909
; 		   lastAction = LASTACTIONPUSH; // March 21, 2013 - added to show "SR Select" title screen when
	ldi R24,1
	sts _lastAction,R24
	.dbline 912
; 		   			  					// entering "SR Sel" state
; 		   
; 	  }
	xjmp L96
L95:
	.dbline 915
; 	  // set state to initial volume state when the user hasn't actuated the rotary encoder for the
; 	  // specified duration of time.  Timeout happens.
; 	  else if (switchTimeOutx == SWITCHTIMEOUTYES)
	cpi R20,1
	brne L97
X44:
	.dbline 916
; 	  {
	.dbline 917
; 	   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE; // volume screen is the default state.
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 918
; 	  	   switchTimeOutx = SWITCHTIMEOUTNO;
	clr R20
	.dbline 919
; 		   rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 920
; 		   timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 921
; 		   lastAction = LASTACTIONPUSH;
	ldi R24,1
	sts _lastAction,R24
	.dbline 922
; 	  }
	xjmp L98
L97:
	.dbline 924
; 	  else
; 	  {
	.dbline 928
; 	   	  
; 		  // increment state.  If current state is the last state, then reset the
; 		  // state to first state.
; 		  if (rotaryEncoder_currentstate == ROTARYENCODER_SAMPLERATESELECTOR_STATE)
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	brne L99
X45:
	.dbline 929
; 		  {
	.dbline 930
; 		   	 rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 931
; 		  }
	xjmp L100
L99:
	.dbline 932
; 		  else if (rotaryEncoder_currentstate == ROTARYENCODER_GROUPSELECTOR_STATE)
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	brne L101
X46:
	.dbline 933
; 		  {
	.dbline 934
; 		   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 935
; 		  }
	xjmp L102
L101:
	.dbline 939
; 		  
; 		  // added Feb. 14, 2013
; 		  // Removes group selector menu when sample rate set to anything above 50Khz
; 		  else if ((rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE) && (currentSampleRate !=CURRENTSAMPLERATE30TO50KHZ))
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	brne L103
X47:
	lds R2,_currentSampleRate
	tst R2
	breq L103
X48:
	.dbline 940
; 		  {
	.dbline 941
; 		   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 942
; 		  }
	xjmp L104
L103:
	.dbline 945
; 		  
; 		  else
; 		  {
	.dbline 946
; 		   	  rotaryEncoder_currentstate++;
	lds R24,_rotaryEncoder_currentstate
	lds R25,_rotaryEncoder_currentstate+1
	adiw R24,1
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 947
; 	   	  }
L104:
L102:
L100:
	.dbline 949
; 		  
; 		  switch (rotaryEncoder_currentstate)
	lds R2,_rotaryEncoder_currentstate
	lds R3,_rotaryEncoder_currentstate+1
	movw R24,R2
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	breq L107
X49:
	cpi R24,2
	ldi R30,0
	cpc R25,R30
	breq L108
X50:
	cpi R24,3
	ldi R30,0
	cpc R25,R30
	breq L109
X51:
	cpi R24,4
	ldi R30,0
	cpc R25,R30
	breq L110
X52:
	xjmp L105
L107:
	.dbline 952
; 	  	  {
; 	   		 case ROTARYENCODER_VOLUME_STATE:
; 			 	  timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 953
; 				  rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 955
; 			 
; 			 	  break;
	xjmp L106
L108:
	.dbline 963
; 				  
; 			 case ROTARYENCODER_PAIRSELECTOR_STATE:
; 				  
; 				  /* uncomment to have display default back to volume after x seconds of inactivity
; 				  timerOn(timerSelect); 
; 				  rotEncTimerReset(timerSelect);
; 				  */
; 				  timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 964
; 				  rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 966
; 				  
; 				  break;
	xjmp L106
L109:
	.dbline 972
; 			
; 			 case ROTARYENCODER_GROUPSELECTOR_STATE:
; 			 	  /* uncomment to have display default back to volume state after x seconds of inactivity
; 				  rotEncTimerReset(timerSelect);
; 				  */
; 				  timerOff(timerSelect);		// jan 15, 2013 - begin: added to allow group selector to timeout to 
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 973
; 				  rotEncTimerReset(timerSelect);// default Menu
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 974
; 				  timerOn(timerSelect);			// jand 15, 2013 end:
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 976
; 				  
; 				  break;
	xjmp L106
L110:
	.dbline 982
; 			
; 			 case ROTARYENCODER_SAMPLERATESELECTOR_STATE: // code may never get to this case statement could be redundant
; 			 	  
; 				  // In sample rate selection state / menu, menu will jump back to volume state once x
; 				  // seconds of inactivity (timout) happens.
; 				  timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 983
; 				  rotEncTimerReset(timerSelect);
	lds R16,_timerSelect
	xcall _rotEncTimerReset
	.dbline 984
; 				  timerOn(timerSelect);
	lds R16,_timerSelect
	xcall _timerOn
	.dbline 988
; 				  
; 				  
; 			
; 				  break;
	xjmp L106
L105:
	.dbline 991
; 			
; 			 default:	  
; 	  		 	  rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	ldi R24,1
	ldi R25,0
	sts _rotaryEncoder_currentstate+1,R25
	sts _rotaryEncoder_currentstate,R24
	.dbline 992
; 				  timerOff(timerSelect);
	lds R16,_timerSelect
	xcall _timerOff
	.dbline 994
; 				  //rotEncTimerReset(timerSelect);
; 	  	  }
L106:
	.dbline 995
; 	 }
L98:
L96:
	.dbline 997
; 	 // indicate to user that a change has been detected on rotary encoder through the serviceReqFlag!
; 	 serviceReqFlag = SERVICEREQFLAGYES;
	ldi R24,1
	sts _serviceReqFlag,R24
	.dbline 998
; 	 NOP(); // for debugging
	nop
	.dbline -2
L94:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r switchTimeOutx 20 c
	.dbsym r switchHoldTimex 22 c
	.dbend
	.dbfunc e rotEncGetCurrentState _rotEncGetCurrentState fc
	.even
_rotEncGetCurrentState::
	.dbline -1
	.dbline 1009
; }
; 
; /******************************************************************************/
; /* Name rotEncGetCurrentState
; /* Desc: returns the current state of the rotary encoder
; /*
; /*
; /*
; /******************************************************************************/
; unsigned char rotEncGetCurrentState (void)
; {
	.dbline 1010
;  		 return rotaryEncoder_currentstate;
	lds R16,_rotaryEncoder_currentstate
	.dbline -2
L111:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e rotEncGetRotationPosition _rotEncGetRotationPosition fc
;      direction -> R16
	.even
_rotEncGetRotationPosition::
	.dbline -1
	.dbline 1030
; }
; 
; 
; 
; 
; 
; 
; 
; 
; /******************************************************************************/
; /* Name: rotEncGetRotationPosition
; /* Desc: Keeps track of the position of the rotary encoder and provides a count
;    		 of how much deviation in the up or down position from the starting 
; 		 point time0.  Time0 is time after the init routine.  
; 		 
; 		 max rotation of 76, min of 0.  Tim0 
; 		 
; /******************************************************************************/
; unsigned char rotEncGetRotationPosition(unsigned char direction)
; {
	.dbline 1031
;  	if ((direction == ROTENCUP) && (rotEncRunningRotationalCounter <= levelMax))
	cpi R16,1
	brne L113
X53:
	lds R2,_levelMax
	clr R3
	lds R4,_rotEncRunningRotationalCounter
	clr R5
	cp R2,R4
	cpc R3,R5
	brlt L113
X54:
	.dbline 1032
; 	{
	.dbline 1033
; 	   	rotEncRunningRotationalCounter++;  
	mov R24,R4
	subi R24,255    ; addi 1
	sts _rotEncRunningRotationalCounter,R24
	.dbline 1034
; 	}
	xjmp L114
L113:
	.dbline 1035
; 	else if ((direction == ROTENCDOWN) && (rotEncRunningRotationalCounter >= levelMin) )
	cpi R16,2
	brne L115
X55:
	lds R2,_levelMin
	lds R3,_rotEncRunningRotationalCounter
	cp R3,R2
	brlo L115
X56:
	.dbline 1036
; 	{
	.dbline 1037
; 	 	rotEncRunningRotationalCounter--;
	mov R24,R3
	subi R24,1
	sts _rotEncRunningRotationalCounter,R24
	.dbline 1038
; 	}
L115:
	.dbline 1040
; 	else
; 	{
	.dbline 1042
; 	 	//do nothing because count has reached min or max
; 	}
L116:
L114:
	.dbline 1044
; 	
; 	return rotEncRunningRotationalCounter;
	lds R16,_rotEncRunningRotationalCounter
	.dbline -2
L112:
	.dbline 0 ; func end
	ret
	.dbsym r direction 16 c
	.dbend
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
	.dbline 1059
; 	
; }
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
	.dbline 1060
; 	 if (status == 0)
	tst R14
	brne L118
	tst R15
	brne L118
X57:
	.dbline 1061
; 	 {
	.dbline 1062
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
	.dbline 1063
; 	 }
	xjmp L119
L118:
	.dbline 1065
; 	 else
; 	 {
	.dbline 1066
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
	.dbline 1068
; 	 
; 	 }
L119:
	.dbline 1069
; 	 return data;
	mov R16,R10
	.dbline -2
L117:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r data 10 c
	.dbsym r status 14 i
	.dbsym r bitLocation 12 I
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\RotaryEncoder.c
_tempdebug:
	.blkb 1
	.dbsym s tempdebug _tempdebug c
_retemp2:
	.blkb 1
	.dbsym s retemp2 _retemp2 c
_retemp:
	.blkb 1
	.dbsym s retemp _retemp c
_debounceDelay1:
	.blkb 1
	.dbsym s debounceDelay1 _debounceDelay1 c
_debounceDelay0:
	.blkb 1
	.dbsym s debounceDelay0 _debounceDelay0 c
_rotEncSwitchPress:
	.blkb 1
	.dbsym s rotEncSwitchPress _rotEncSwitchPress c
_rotEncRunningRotationalCounter:
	.blkb 1
	.dbsym s rotEncRunningRotationalCounter _rotEncRunningRotationalCounter c
_rotEncoderAction:
	.blkb 1
	.dbsym s rotEncoderAction _rotEncoderAction c
_encoderState:
	.blkb 1
	.dbsym s encoderState _encoderState c
_tempDownPinLevel:
	.blkb 1
	.dbsym s tempDownPinLevel _tempDownPinLevel c
_tempUpPinLevel:
	.blkb 1
	.dbsym s tempUpPinLevel _tempUpPinLevel c
_downPinLevel:
	.blkb 1
	.dbsym s downPinLevel _downPinLevel c
_upPinLevel:
	.blkb 1
	.dbsym s upPinLevel _upPinLevel c
_switchBit:
	.blkb 2
	.dbsym s switchBit _switchBit I
_downBit:
	.blkb 2
	.dbsym s downBit _downBit I
_upBit:
	.blkb 2
	.dbsym s upBit _upBit I
_switchPin:
	.blkb 2
	.dbsym s switchPin _switchPin pc
_switchDDR:
	.blkb 2
	.dbsym s switchDDR _switchDDR pc
_downPin:
	.blkb 2
	.dbsym s downPin _downPin pc
_upPin:
	.blkb 2
	.dbsym s upPin _upPin pc
_downDDR:
	.blkb 2
	.dbsym s downDDR _downDDR pc
_upDDR:
	.blkb 2
	.dbsym s upDDR _upDDR pc
_switchPort:
	.blkb 2
	.dbsym s switchPort _switchPort pc
_downPort:
	.blkb 2
	.dbsym s downPort _downPort pc
_upPort:
	.blkb 2
	.dbsym s upPort _upPort pc
_levelStartUp:
	.blkb 1
	.dbsym s levelStartUp _levelStartUp c
_levelMin:
	.blkb 1
	.dbsym s levelMin _levelMin c
_levelMax:
	.blkb 1
	.dbsym s levelMax _levelMax c
_currentSampleRate:
	.blkb 1
	.dbsym s currentSampleRate _currentSampleRate c
_currentGroup:
	.blkb 1
	.dbsym s currentGroup _currentGroup c
_currentLevel:
	.blkb 1
	.dbsym s currentLevel _currentLevel c
_currentPair:
	.blkb 1
	.dbsym s currentPair _currentPair c
_time:
	.blkb 1
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; }
; 
