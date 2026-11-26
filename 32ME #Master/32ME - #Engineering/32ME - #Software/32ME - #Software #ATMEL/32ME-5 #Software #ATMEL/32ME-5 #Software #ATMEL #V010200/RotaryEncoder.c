/******************************************************************************/
/*
/*
/*
/*Dependants: timerLib.c, TimerLib.h
/*
/*
/* Rev: Feb. 14, 2013 - Modifications to allow firmware version display.  
/* 		Peter Lo 	  	Also remove group select menu function when in a sample
/*			  		    rate beyond 50khz.
/*		March 21, 2013 a) Modified startup default audio level to -30dBFS
/*		Peter Lo  	   b) Modified code to display "SR Select" title menu when
/*					     SR Select state is entered from ie. Volume state, before
/*						 Volume title menu is displayed after a knob rotation.
/*					   c) When in ie. Volume menu and knob is rotated to display
/*					      current volume level.  If knob is pressed before the
/*						  volume level times out, I see the screen flicker 
/*						  "Volume" before changing to the "Mon Sel" menu.
/*
/*		March 27, 2013 - When i programmed a new board fresh from production, I
/*			  	  	     discovered that the group select value was not changing
/*						 on the display when I select between ch 1-32 or ch 33 - 64.
/*						 This problem was due to incorrect data in the eeprom for
/*						 this information.  From now on, I have to bit mask the unused
/*						 bits when saving and restoring from eeprom.
/*
/******************************************************************************/


#include "RotaryEncoder.h"


unsigned int overflowCounter = 0;

/*
char Volume[] = {chV, chO, chL, chU, chM, chE, SPACE, SPACE, NULL};
char PairSel[] = {chP, cha, chi, chr, SPACE, chS, che, chl, NULL};
char Sel3264[] = {NO3, NO2, SPACE, chO, chR, SPACE, NO6, NO4, NULL};
extern char line5[];
extern char line6[];
extern char line7[];
*/

/*======================= global variables ====================================*/
unsigned int rotaryEncoder_currentstate=1;


/*================ static local variables used in RotaryEncoder.c ============*/
static unsigned char currentPair, currentLevel, currentGroup, currentSampleRate;
static unsigned char levelMax, levelMin, levelStartUp;

static volatile unsigned char *upPort, *downPort, *switchPort, *upDDR, *downDDR, *upPin, *downPin, *switchDDR, *switchPin;
static int upBit, downBit, switchBit;
static unsigned char upPinLevel, downPinLevel;  // variables to store the input level on the rotary encoder
	   				 			 				// phase1, phase2 inputs for rotation detection.  Used to count
												// ?? not sure how to use this yet.
static unsigned char tempUpPinLevel, tempDownPinLevel;
												
static unsigned int pushbuttonCounter=0;

static unsigned char encoderState;
static unsigned char rotEncoderAction;
static unsigned char rotEncRunningRotationalCounter; // keeps count of how far the 
	   				 								 // rotary encoder has deviated from position 0
static unsigned char switchHoldTime = 0; switchHoldTimer = 0;
static unsigned char timerSelect = 0, debounceTimer = 0, rotationIgnoreTimer = 0;
static unsigned char rotEncCounter = 0, rotationIgnoreUpCounter = 0, rotationIgnoreDownCounter = 0;
static unsigned char rotationIgnoreUpFlag = 0, rotationIgnoreDownFlag = 0;  // flag indicating that the rotary encoder phase 1 or 2 input pins
	   				 					  	   						  		// have been low too long
static unsigned char rotEncSwitchPress;
static unsigned char holdServiceFlag = 0;			 // prevents switch press isr from running a second time
	   				 				   				 // when switch is held down.
static unsigned char rotEncRotationDirection = 0, rotEncRotationPhase1 = ROTENCNOROTATION;
static unsigned char newUpdateFlag = 0;
static unsigned char lastAction = LASTACTIONPUSH; // variable used as a flag indicating to the main software
	   				 			  				  // when switch push action has been serviced or not.  
												  // Flag set to LASTACTIONROTATE after push has been serviced.
												  
static unsigned char switchPinReading = 0;	 // variable used in switch interrupt service routine to store 
	   				 			   	 	 // reading of switch input pin.				

static unsigned char debounceFlag = DEBOUNCEFLAGOFF; // status flag used to indicate that switch is in
	   				 			   	 				   // debouncing state which ignores switch input during
													   // this duration of time.
static unsigned char debounceDelay0, debounceDelay1;
static unsigned char testingdebug = 0;

static unsigned char serviceReqFlag = SERVICEREQFLAGNO;
													 
/*======================= static function prototyping =========================*/
static unsigned char rotEncRead(void);
static unsigned char rotEncTranslate(unsigned char encoder2);
static unsigned char rotEncProcess(unsigned char shaft);
static unsigned char retemp, retemp2, tempdebug;
static void rotEncTimerReset(unsigned char timerSelectx);
static void rotEncFunction (unsigned char rotDirectionx, unsigned char currentStatex);
static unsigned char rotEncToggleBit(unsigned char bytex, unsigned char bitx);
void rotEncDebounceOverFlow_isr(void);
static void rotEncBeginDebounce(void);
static void serviceSelectionTimeOut(void);
static void enableSelectionTimeOut(void);
void rotEncHalfRotationIgnoreTimerOverFlow_isr(void);
static void rotationIgnoreTimerReset(void);
static void rotationIgnoreTimerOn(void);
static void rotationIgnoreTimerOff(void);

void rotEncDebug (void)
{
 	 DDRC = 0X03;
	 PORTC = 0X03;
}

/*
void rotEncInit(volatile unsigned char *upPortx, int upBitx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *switchPortx, int switchPinx)
{
 	 upPort = upPortx;
	 downPort = downPortx;
	 switchPort = switchPortx;
	 
	 upPin = upPinx;
	 downPin = downPinx;
	 switchPin = switchPinx; 
	 
	 encoderState = 0;
	 rotEncoderAction = 0;
	 
	 
}*/

/******************************************************************************/
/* Name: rotEncUsingInterruptsInit
/* Desc: initializes rotary encoder with interrupt driven switch, and rotation
/*
/*
/*
/******************************************************************************/
void rotEncUsingInterruptsInit(unsigned char timerSelectx, unsigned char debounceTimerx, volatile unsigned char *upPortx, int upBitx, volatile unsigned char *upPinx, volatile unsigned char *upDDRx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *downPinx, volatile unsigned char *downDDRx, volatile unsigned char *switchPortx, int switchBitx, volatile unsigned char *switchPinx, volatile unsigned char *switchDDRx)
{
 	 upPort = upPortx;					// rotary encoder phase 1, and phase 2 pin assignments
	 downPort = downPortx;
	 switchPort = switchPortx;
	 
	 upBit = upBitx;		  			
	 downBit = downBitx;
	 switchBit = switchBitx; 
	 
	 downPin = downPinx;
	 upPin = upPinx;
	 switchPin = switchPinx;
	 
	 upDDR = upDDRx;
	 downDDR = downDDRx;
	 switchDDR = switchDDRx;
	 
	 debounceTimer = debounceTimerx;
	 
	 encoderState = 0;
	 rotEncoderAction = 0;
	 
	 rotEncRunningRotationalCounter = 0;
	 timerSelect = timerSelectx;
	 
	 rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
	 
	 timerInit (timerSelect, 0); // intitialize idle timeout timer for menus.  When sample rate menu is idle for n
	 		   				 	 // seconds it, the system jumps back to default menu "Volume"
	 		   				 	 
	 timerInit(debounceTimer, DEBOUNCETIME); // Initialize debounce timer used to debounce the push button switch
	 						  	  			  				   // on rotary encoder
	 
	 externalInterruptInit(switchPort, switchBit, switchDDR, SWITCHPULL, SWITCHTRIGGER);
	 
	 externalInterruptInit(upPort, upBit, upDDR, ROTATIONPULL, ROTATIONTRIGGER); // rotary phase1 interrupt. up Interrupt
	 externalInterruptInit(downPort, downBit, downDDR, DOWNROTATIONPULL, DOWNROTATIONTRIGGER); // // added to fix rot enc bug 1.  rotary encoder phase 2 interrupt
	 
	 rotEncLevelInit (LEVELMAXDEFAULT, LEVELMINDEFAULT, LEVELSTARTUPDEFAULT);
	 
	 lastAction = LASTACTIONROTATE; //LASTACTIONPUSH; //Feb. 14, 2013 modification used to allow firmware version display
	 rotEncRotationPhase1 = ROTENCNOROTATION;
	 
	 currentLevel = LEVELSTARTUPDEFAULT; // March 21, 2013 - added
	 currentPair = 0;
	 currentGroup = 0;
	 currentSampleRate = 0;
	 switchPinReading  = 0;
	 debounceFlag = DEBOUNCEFLAGOFF; // debounce flag
	 debounceDelay0 = 0;
	 debounceDelay1 = 0;
	 serviceReqFlag = SERVICEREQFLAGNO;
	 
//	 rotationIgnoreTimer = TIMER2;
	 // jan 14, 2013 testing of timer2
//	 timerInit(rotationIgnoreTimer, 255);  // TIMER2 is an 8 bit timer therefore 255 is max comparator value
//	 rotationIgnoreUpCounter = 0;
//	 rotationIgnoreDownCounter = 0;
//	 rotationIgnoreUpFlag = ROTATIONIGNOREFLAGNO;
//	 rotationIgnoreDownFlag = ROTATIONIGNOREFLAGNO;
	 
}

/******************************************************************************/
/* Name: rotEncLevelInit
/* Desc: Intializes the conditions for the level when rotary encoder is rotated
/*
/*
/*
/******************************************************************************/
void rotEncLevelInit (unsigned char levelMaxx, unsigned char levelMinx, unsigned char levelStartUpx)
{
 	 levelMax = levelMaxx;
	 levelMin = levelMinx;
	 levelStartUp = levelStartUpx;
	 
}



/******************************************************************************/
/* Name: rotEncUpExternalInterrupt_isr
/* Desc: Using external interrupts, this interrupt service routine translate
/* 		 the rotation into information indicating an up or down rotation. Currently
/*		 interrupt occurs on a falling edge.
/*
/*		 ALSO updates the pair select, volume level, group select and smux values
/*		 after a rotation is detected.
/*
/******************************************************************************/
#pragma interrupt_handler rotEncUpExternalInterrupt_isr:iv_EXT_INT6
void rotEncUpExternalInterrupt_isr(void)
{
 	 
	 //retemp = (*downPin & downBit);
	 
	 //retemp = PINE & BIT6;
	 //upPinLevel = *downPin & downBit;
	 
	 if ((*downPin & downBit) == 0) // counter clock wise
	 {
	  	// ROT ENC BUG 1: when knob is rotated slightly in the up direction, software is fooled
		// into believing there was a full turn in the right direction.  added bug fix to look at
		// phase 2 input from rotary encoder to ensure there was also a pulse there before assuming
		// that the rotation is in the up direction.
		rotEncRotationPhase1 = ROTENCDOWN; // added to fix rot enc bug 1
	  	
// jan 16, 2013 rotationIgnoreTimerOn(); // NOT NEEDEd SOLVED ANOTHER WAY turn timer on to count how long the low pulse width is.  If low pulse width
								 // is greater than n seconds ie. 300ms then the knob is stuck on a partial pulse 
								 // turn.  This can cause problems!  Need to handle this situtation a little
								 // differently.
		
		
		
	 }
	 else // clock wise
	 {
	  	 rotEncRotationPhase1 = ROTENCUP; // added to fix rot enc bug 1
		 //rotEncRotationDirection = ROTENCUP;
		 
	 }
	 
	 // update variables depending on the current state.  Specific to 32ME
	 //rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
	 
//dec 21, 2012	 lastAction = LASTACTIONROTATE;
	 NOP();
	 //RIGHT_ENCODER_UPDATE();
	 
}

static void rotationIgnoreTimerOn(void)
{
 	 timerOff(rotationIgnoreTimer);
	// rotationIgnoreTimerReset();
 	 timerOn(rotationIgnoreTimer);
}

static void rotationIgnoreTimerOff(void)
{
 	   timerOff(rotationIgnoreTimer);
}

static void rotationIgnoreUpCounterReset(void)
{
 	 rotationIgnoreUpCounter = 0;
}

static void rotationIgnoreDownCounterReset(void)
{
	 rotationIgnoreDownCounter = 0;
}


/*******************************************************************************
/* Name: rotEncDownExternalInterrupt_isr
/* Desc: function needed to fix "ROT ENC BUG 1"
/******************************************************************************/
#pragma interrupt_handler rotEncDownExternalInterrupt_isr:iv_EXT_INT5
// added to fix rot enc bug 1
void rotEncDownExternalInterrupt_isr(void)
{
 	 upPinLevel = *upPin & upBit;
	 downPinLevel = *downPin & downBit;
	 
	 NOP();
	 
// jan 16, reference	 rotationIgnoreFlag = ROTATIONIGNOREFLAGYES
	
  // If statement executes code on a rising edge of this dual edge interrupt.  Added this if statement to improve performance of
  // knob.  Previously, this function was created for a rising edge trigger.	 
  if (downPinLevel != PINLEVELLOW)
  {
	 // The following if statement required to solve problem with rotary encoder rotation input.
	 // description of problem: when knob rotated a 1/4 turn, then back to its original position, this should
	 // not be detected by the software as a rotation.  This if statement used to help ignore this false rotation.
	 // False rotation occurs if on the falling edge and rising edge of the rotary encoder input phase 1, the value
	 // of phase 2 is the same.  ie. on falling and rising edge of phase 1, phase 2 = high both times.
	 if (tempUpPinLevel == upPinLevel)
	 {
	  	NOP();
	  	// Do nothing because rotary encoder has encountered an error state.
	 }
	 
	 else if (rotEncRotationPhase1 == ROTENCUP) // rotary encoder rotated in up directoin
	 {
	  	rotEncRotationDirection = ROTENCUP;
		
		// Do not update selection (ie. current sample rate setting 30-50, or 60-100 etc.) the first time the knob
		// is rotated when display is displaying the title menu (ie. Volume, SR Sel).
		if (lastAction == LASTACTIONROTATE)
		{
		   // update variables depending on the current state.  Specific to 32ME
	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
		}
		
		
		else if (rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE)
		{ // This else if needed due to bug.  unit was ignoring rotation on monitor select after 1 second timeout.
		   // update variables depending on the current state.  Specific to 32ME
	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
		}
		// Update display with current setting without changes
		else
		{
		 	serviceReqFlag = SERVICEREQFLAGYES;
		}
		enableSelectionTimeOut(); // after rotation, turn on timer to provide interrupt after n seconds to bring
								  // LCD display back to the current selection title menu
	 }
	 else if (rotEncRotationPhase1 == ROTENCDOWN) // rotary encoder rotated in down direction
	 {
		 rotEncRotationDirection = ROTENCDOWN;
		 
		 // Do not update selection the first time the knob is rotated within the current Title Menu.
		 if (lastAction == LASTACTIONROTATE)
		 {
		  	// update variables depending on the current state.  Specific to 32ME
	     	rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
		 }
		 else if (rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE)
		{ // This else if needed due to bug.  unit was ignoring rotation on monitor select after 1 second timeout.
		   // update variables depending on the current state.  Specific to 32ME
	       rotEncFunction(rotEncRotationDirection, rotEncGetCurrentState());
		}
		 // update display without changing the setting.
		 else
		{
		 	serviceReqFlag = SERVICEREQFLAGYES;
		}
		 
		 enableSelectionTimeOut(); // after rotation, turn on timer to provide interrupt after n seconds to bring
								  // LCD display back to the current selection title menu
	 }
	 else
	 {
	  	 NOP(); // DO NOTHING - shoudl not be possible to get into here.
	 }
	 
	 rotEncRotationPhase1 = ROTENCNOROTATION; // reset rotEncRotationPhase1 flag so if this routine interrupts
	 lastAction = LASTACTIONROTATE;	// moved here dec 21, 2012	  					  
 
  } // end if (downPinLevel != pinLevellOW)
	 
  else // falling edge has occured jan 15, 2013
  {

	  tempUpPinLevel = upPinLevel;  // this temp variable needed to ensure that is a different edge on the Up phase
	  				   				// if on falling, then rising edge of down phase, the up phase is the same value,
									// then this means a rotation did not happen and code should ignore the rotary
									// encoder input. 
  }
   
}



/******************************************************************************/
/* Name: enableSelectionTimeout
/* Desc: Resets and turns on the timer interrupt.  Timer used to time the current
/*		 selection menue idle time to indicate to user its time to jump back to 
/*		 the current settings Title menu.  
/*
/*
/*		 ie. within Volume menu, when knob is rotated a value is displayed on 
		 	 character display indicating the current audio level ex 13 dB.  
			 After n seconds, instead of showing 13dB, the character display 
			 will indicate Volume instead.
/*
/*
/******************************************************************************/
static void enableSelectionTimeOut(void)
{
 	 timerOff(timerSelect);
	 rotEncTimerReset(timerSelect);
	 timerReset(timerSelect);
	 timerOn(timerSelect);

}


/******************************************************************************/
/* Name: serviceSelectionTimeOut
/* Desc: Function used to service a rotation selection timeout.
/*
/*
/*
/******************************************************************************/
static void serviceSelectionTimeOut(void)
{

 	 lastAction = LASTACTIONROTATETIMEOUT;

 	 if (rotaryEncoder_currentstate == ROTARYENCODER_GROUPSELECTOR_STATE || rotaryEncoder_currentstate == ROTARYENCODER_SAMPLERATESELECTOR_STATE)
	 {
	  	
		timerOff(timerSelect);
	  	timerReset(timerSelect);
		rotEncTimerReset(timerSelect);
		timerOn(timerSelect);
	 }
	 else
	 {
	  	 timerOff(timerSelect);
		 rotEncTimerReset(timerSelect);
		 timerReset(timerSelect);
	 }
	 
	 serviceReqFlag = SERVICEREQFLAGYES;
	 
}

/******************************************************************************/
/* Name: rotEncHalfRotationIgnoreTimerOverFlow_isr
/* Desc: Timers sole purpose is to fix BUG by counting how long each low pulse is on both phases
/* 		 of rotary encoder input.  If the low level pulse is longer than eg. 300ms
/*		 then the next input from the rotary encoder should be ignored.  This is needed
/*		 to fix BUG with rotary encoder hardware.

/*		 BUG: when knob is rotated a quarter pulse turn in the counter clockwise direction
/*		 	  then rotated clock wise a quarter pulse turn in the clockwise direction,
/*			  the unit will believe that there has been a full pulse rotation in the
/*			  counter clockwise direction. (knob has x number of pulses per 360 degree rotation)
/*
/*
/******************************************************************************/

/*#pragma interrupt_handler rotEncHalfRotationIgnoreTimerOverFlow_isr:iv_TIMER2_COMP 
void rotEncHalfRotationIgnoreTimerOverFlow_isr(void)
{
 
 	upPinLevel = *upPin & upBit;
	downPinLevel = *downPin & downBit;
	
	
	rotationIgnoreUpCounter++;
	rotationIgnoreDownCounter++;
	
	
	// One of the two phase inputs (phase1, phase2) from the rotary encodery
	// has a low pulse width exceeding the allowable maximimum time.  
	if ( (rotationIgnoreDownCounter >= HALFROTATIONIGNORETIME) && (upPinLevel | downPinLevel == 0) )
	{
	   
	   rotationIgnoreTimerOff();
	   rotationIgnoreDownFlag = ROTATIONIGNOREFLAGYES;

	   
// jan 15, 2013	   testingdebug = mainToggleBit(PORTA, BIT6); // for debugging.  used to toggle port to view delay on scope
//	   PORTA = testingdebug; 
//	   rotationIgnoreCounter = 0;
	}
	else if ( (rotationIgnoreDownCounter >= HALFROTATIONIGNORETIME) && (upPinLevel & downPinLevel == 1) )
	{
	 	 rotationIgnoreTimerOff();
 		 rotationIgnoreDownFlag = ROTATIONIGNOREFLAGNO; // keep flag low because both phase1 and phase 2
		 					  							// rotary encoder input pins are high.
	}
	
	else
	{	
		// do nothign because time has not exceeded HALFROTATIONIGNORETIME
		NOP();
	}
	
}*/


/******************************************************************************/
/* Name: rotEncTimerOverFlow_isr
/* Desc: Timout used for rotary encoder idle in Sample Rate Select state.
   	   
	   1. Timer used for some states ie Sample Rate State, when n (ie 30) seconds
	   	  of idle time has occured, the menu jumps back to the default menu state
		  (ie Volume state). 
		  
	   2. Timer used to enter Sample Rate Selector state when pushbutton knob is
	      held down for n seconds.
		 
	   3.Timeout used to indicate to user when the rotation selection has timed out
		 and it is now time for character display to jump back to the current
		 selections title menu:
		 
   		 ie. within Volume menu, when knob is rotated a value is displayed on 
		 	 character display indicating the current audio level ex 13 dB.  
			 After n seconds, instead of showing 13dB, the character display 
			 will indicate Volume instead.
/*
/*
/*
/******************************************************************************/
#pragma interrupt_handler rotEncTimerOverFlow_isr:iv_TIMER3_COMPB
void rotEncTimerOverFlow_isr(void)
{
	 // increment counter
	 rotEncCounter++;
	 // When rotary encoder is left untouched for n seconds then unit will revert
	 // back to the default state.
	 
	 // first if statement used to detect a hold on the switch.  Once hold is detected, the unit enters into 
	 // Sample Rate select mode
	 if ((rotEncCounter == ROTENCHOLDTIME) && (rotEncSwitchPress == ROTENCSWITCHPRESSYES))
	 {
	  		holdServiceFlag = HOLDSERVICEFLAGYES; // This flag prevents switch isr from running state machine
							  					  // a second time for a hold of switch.
			rotEncSwitchSetState(SWITCHHELDYES, SWITCHTIMEOUTNO);
			
	 }
	 // Rotatoin timeout.  When a rotation is made, the unit displays the current value ie (-35dBFS) when the
	 // knob is left untouched after a rotation, once the n (ie 1 second) second timeout is reached, the unit
	 // displays the title menu for the current state.
	 else if (rotEncCounter == ROTENCROTATETIMEOUT && lastAction == LASTACTIONROTATE)
	 {
	  	  serviceSelectionTimeOut();
	 }
	 
	 else if (rotEncCounter == ROTENCTIMEOUTTIME)  //idle for n time causing timeout to default state
	 {
	  		rotEncSwitchSetState(SWITCHHELDNO, SWITCHTIMEOUTYES);
	 }
}


/******************************************************************************/
/* Name: rotEncDebounceOverFlow_isr
/* Desc: Timer used to debounce rotary encoder switch
/* 
/*
/******************************************************************************/
#pragma interrupt_handler rotEncDebounceOverFlow_isr:iv_TIMER1_COMPB
void rotEncDebounceOverFlow_isr(void)
{

	
	 if (debounceDelay0) // needed to fix bug with timer.  When timer compare interrupt starts the first time
	 					 // it hits this interrupt after 20us.  Need to find out why later.  temp fix.
	 {
	  	
		//testingdebug = mainToggleBit(PORTD, BIT4); // for debugging.  used to toggle port to view delay on scope
	 	//PORTD = testingdebug;
	    
		timerOff(debounceTimer);
	 	debounceFlag = DEBOUNCEFLAGOFF;
	 
	 }
	 
	 
	 
	 debounceDelay0 = mainToggleBit(debounceDelay0, BIT1);
}


static void rotEncTimerReset(unsigned char timerSelectx)
{
 	 rotEncCounter = 0;
	 //timerReset(timerSelectx);

}


/******************************************************************************/
/* Name: rotEncFunction
/* Desc: Dictates which value to update depending on current state.  Specific to
   		 32 ME.
/* 		 i. volume
/*		 ii. pair select
/*		 iii. group select
/*		 iv. audio sample rate
/*
/******************************************************************************/
static void rotEncFunction (unsigned char rotDirectionx, unsigned char currentStatex)
{
 	  switch (currentStatex)
	  {
	   		 case ROTARYENCODER_VOLUME_STATE:
			 	  
				  // decrement current level control
				  if (rotDirectionx == ROTENCDOWN)
				  {
				   	 	if (currentLevel <= levelMin)
				  		{
		   	   	   	  	   currentLevel = levelMin; 
				  		}
				  		else
				  		{
		   	   	   	  	 	currentLevel--; 
				  	    }
				  }
				  
				  else if (rotDirectionx == ROTENCUP)
				  {
				   	   // increment level control
		 			   if (currentLevel >= levelMax)
		 			   {
	   	   	   		   	  currentLevel = Volume_Max;	// reset
	   	 			   } 
		 			   else
		 			   {
	   	   	   		   	   currentLevel++;	//
		 	   		   }
				  
				  }
			 
			 	  break;
				  
			 case ROTARYENCODER_PAIRSELECTOR_STATE:
				  
				  if (rotDirectionx == ROTENCUP)
				  { 
			   	   	if ((0x7F & currentPair) >= CURRENTPAIRMAX)
			   	   	{
			       	   currentPair = CURRENTPAIRMIN;
			   	   	}
			   	   	else   
			   	   	{   
				   	   currentPair = currentPair + 2;
				   	}
				   
				  }  
				 
				  else if (rotDirectionx == ROTENCDOWN)
		 		  {
				  	 if ((0x7F & currentPair) <= CURRENTPAIRMIN)
			   		 {
			      	  	currentPair = CURRENTPAIRMAX;
				  
			   	  	 }
			   		 else
			   		 {   
			      	 	 currentPair = currentPair - 2;
               	  	 }
				  }
				  break;
			
			 case ROTARYENCODER_GROUPSELECTOR_STATE:
			 	  currentGroup = rotEncToggleBit (currentGroup, BIT0);
				  
				  break;
			
			 case ROTARYENCODER_SAMPLERATESELECTOR_STATE:
			 	  
				  if (rotDirectionx == ROTENCUP)
				  { 
			   	   	if ((0x7F & currentSampleRate) >= CURRENTSAMPLERATEMAX)
			   	   	{
			       	   currentSampleRate = CURRENTSAMPLERATEMIN;
			   	   	}
			   	   	else   
			   	   	{   
				   	   currentSampleRate = currentSampleRate + 1;
				   	}
				   
				  }  
				 
				  else if (rotDirectionx == ROTENCDOWN)
		 		  {
				  	 if ((currentSampleRate) <= CURRENTSAMPLERATEMIN)
			   		 {
			      	  	currentSampleRate = CURRENTSAMPLERATEMAX;
				  
			   	  	 }
			   		 else
			   		 {   
			      	 	 currentSampleRate = currentSampleRate - 1;
               	  	 }
			      }
				  break;
			
			default:	  
	  		 	  NOP();
				  
	  	  } //switch
		  NOP();
		  serviceReqFlag = SERVICEREQFLAGYES;
} // end of function

static unsigned char rotEncToggleBit(unsigned char bytex, unsigned char bitx)
{
 	unsigned char tempByte;
	
	// toggle neccessary bits
	tempByte = bytex;
	tempByte = ~tempByte;
	tempByte &= (tempByte & bitx);
	
	// append to original byte
	bytex &= ~bitx;
	bytex |= tempByte;
	
	return bytex;
}

/*========================  GETS =============================================*/

/******************************************************************************/
/* Name: rotEncGetRotation
/* Desc: gets the direction of rotation sensed by the rotary encoder and returns
/* 		 it as a value.  This routine also clears the direction rotated once rotation
		 direction is returned.
/*
/*
/*
/******************************************************************************/
unsigned char rotEncGetRotation(void)
{
 		 unsigned char rotationDirectionTemp;
		 
		 rotationDirectionTemp = rotEncRotationDirection;
		 rotEncRotationDirection = ROTENCNOROTATION;
		 
		 return rotationDirectionTemp;
}

unsigned char rotEncGetPair(void)
{
 		 return currentPair;

}


unsigned char rotEncGetLevel(void)
{
 		 return currentLevel;

}

unsigned char rotEncGetGroup(void)
{
 		 return currentGroup;

}

unsigned char rotEncGetSampleRate(void)
{
 		 return currentSampleRate;

}

unsigned char rotEncGetLastAction(void)
{
 		 return lastAction;

}

unsigned char rotEncGetServiceReqFlag(void)
{
 		 unsigned char serviceReqFlagx = SERVICEREQFLAGNO;
		 
		 serviceReqFlagx = serviceReqFlag;
		 serviceReqFlag = SERVICEREQFLAGNO;
		 return serviceReqFlagx;

}


/*=============================== SETS =======================================*/
void rotEncSetCurrentSampleRate(unsigned char currentSampleRatex)
{
 	 currentSampleRate = (currentSampleRatex & 0x03);

}

void rotEncSetCurrentGroup(unsigned char currentGroupx)
{
 	 currentGroup = (currentGroupx & BIT0); // March 27, 2013 (& BIT0) added.

}

/******************************************************************************/
/* Name: externalInterrupt_isr
/* Desc: external interrupt service routing for rotary encoder switch when
/* 		 depressed.

/******************************************************************************/

#pragma interrupt_handler switchExternalInterrupt_isr:iv_EXT_INT4

void switchExternalInterrupt_isr(void)
{
 	
	// The switch interrupt currently set to "Toggle" therefore, both falling and rising
	// edges will trigger this interrupt.  Turns on and resets timers to start counting 
	// counting will stop once switch is released.  If the count is larger than time n,
	// then system will go into sample rate select mode (smux1, smux2, smux4 select).  If
	// the switch was not held for n seconds, then this is just a normal push, therefore goto next
	// state on the list.
	 
	 // following "switchPinReading = *switchPin & switchBit;" statement is time critical when reading PINx.  
	 // This must be the very first line within the interrupt routine.
	 
	 switchPinReading = *switchPin & switchBit;
	 
	 // interrupt occured due to the initial depress of pushbutton
	 if ((switchPinReading==0) && (debounceFlag==DEBOUNCEFLAGOFF)) // rotary encoder switch pushed
	 {	
		
		rotEncSwitchPress = ROTENCSWITCHPRESSYES;

		timerOn(timerSelect); // begin timer to count if pushbutton is being held down for a duration of n
							  // seconds.  used to get into sample rate state.
		
		rotEncTimerReset(timerSelect); // resets timer
	 
	 }
	 // interrupt occured due to release of pushbutton
	 else if (debounceFlag == DEBOUNCEFLAGOFF)// goto next state of rotary encoder // rotary encoder switch released
	 { 
	  	  //lastAction = LASTACTIONPUSH; commented out on March 21, 2013  to fix bug C
	  	  rotEncSwitchPress = ROTENCSWITCHPRESSNO;
		  rotEncBeginDebounce(); // initiate debounce to ignore switch input while debouncing
		  
		  
		  if ((rotEncCounter <=  ROTENCHOLDTIME) && (holdServiceFlag == HOLDSERVICEFLAGNO))
		  { // Switch was not held down.  Just cycling through the menu's using the pushbutton.
		   	 rotEncSwitchSetState(SWITCHHELDNO, SWITCHTIMEOUTNO);
		  }
		  else
		  { // Switch was held down!
		   	  //rotEncSwitchSetState(SWITCHHELDYES, SWITCHTIMEOUTNO);
			  holdServiceFlag = HOLDSERVICEFLAGNO;
			  NOP(); // do nothing.  debugging.
			  
			  timerOff(timerSelect); 		   // added jan 15, 2013 
			  rotEncTimerReset(timerSelect);   // added jan 15, 2103
			  timerOn(timerSelect);
		  }
		  lastAction = LASTACTIONPUSH; // moved here March 21, 2013 - bug c
		  
/* jan 15, 2013 timerOff(timerSelect); // jan 15, 2013fix for bug jumping into sr menu
		  rotEncTimerReset(timerSelect); // jan 15, 2013 fix for bug with firmware jumping into SR menu when cycling through menus*/
	 }
	 else
	 {
	  	 NOP(); //do nothing because in a debounce mode.
	 
	 }
	 
	 NOP(); // for debugging
}

static void rotEncBeginDebounce(void)
{
 	 timerOff(debounceTimer);
	 debounceFlag = DEBOUNCEFLAGON; // set flag to indicate switch is in a debounce state which will ignore
	 			   	 				  // rotary encoder switch input during this time.
	 //timerReset(debounceTimer);
	 
	 //PORTD |= 0X10; // DEBUG REMOVE WHEN COMPLETE
	 timerOn(debounceTimer);
	 
									  
}



/*******************************************************************************
/*  Name rotEncSwitchState
/*  Desc: Function is called by the switch interrupt routine.  This function
		  used to set the current state of the switch pushbutton.  
/*		  
/*
/******************************************************************************/
void rotEncSwitchSetState (unsigned char switchHoldTimex, unsigned char switchTimeOutx )
{
 	  // set state to sample rate selector state when switch is held down
	  if (switchHoldTimex == SWITCHHELDYES)
	  {
/*Ali-Rem Start
	   	   rotaryEncoder_currentstate = ROTARYENCODER_SAMPLERATESELECTOR_STATE;
		   switchHoldTimex = SWITCHHELDNO;
		   timerOn(timerSelect);
		   rotEncTimerReset(timerSelect);
		   lastAction = LASTACTIONPUSH; // March 21, 2013 - added to show "SR Select" title screen when
		   			  					// entering "SR Sel" state
//Ali-Rem End */		   
	  }
	  // set state to initial volume state when the user hasn't actuated the rotary encoder for the
	  // specified duration of time.  Timeout happens.
	  else if (switchTimeOutx == SWITCHTIMEOUTYES)
	  {
	   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE; // volume screen is the default state.
	  	   switchTimeOutx = SWITCHTIMEOUTNO;
		   rotEncTimerReset(timerSelect);
		   timerOff(timerSelect);
		   lastAction = LASTACTIONPUSH;
	  }
	  else
	  {
	   	  
		  // increment state.  If current state is the last state, then reset the
		  // state to first state.
//Ali-Add Start
		  if (rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE)
		  {
		   	 rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
		  }
		  else
		  {
		   	 rotaryEncoder_currentstate = ROTARYENCODER_PAIRSELECTOR_STATE;
		  }
//Ali-Add End 
/*Ali-Rem Start
		  if (rotaryEncoder_currentstate == ROTARYENCODER_SAMPLERATESELECTOR_STATE)
		  {
		   	 rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
		  }
		  else if (rotaryEncoder_currentstate == ROTARYENCODER_GROUPSELECTOR_STATE)
		  {
		   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
		  }
		  
		  // added Feb. 14, 2013
		  // Removes group selector menu when sample rate set to anything above 50Khz
		  else if ((rotaryEncoder_currentstate == ROTARYENCODER_PAIRSELECTOR_STATE) && (currentSampleRate !=CURRENTSAMPLERATE30TO50KHZ))
		  {
		   	   rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
		  }
		  
		  else
		  {
		   	  rotaryEncoder_currentstate++;
	   	  }
//Ali-Rem End */		  
		  switch (rotaryEncoder_currentstate)
	  	  {
	   		 case ROTARYENCODER_VOLUME_STATE:
			 	  timerOff(timerSelect);
				  rotEncTimerReset(timerSelect);
			 
			 	  break;
				  
			 case ROTARYENCODER_PAIRSELECTOR_STATE:
				  
				  /* uncomment to have display default back to volume after x seconds of inactivity
				  timerOn(timerSelect); 
				  rotEncTimerReset(timerSelect);
				  */
				  timerOff(timerSelect);
				  rotEncTimerReset(timerSelect);
				  
				  break;
			
			 case ROTARYENCODER_GROUPSELECTOR_STATE:
			 	  /* uncomment to have display default back to volume state after x seconds of inactivity
				  rotEncTimerReset(timerSelect);
				  */
				  timerOff(timerSelect);		// jan 15, 2013 - begin: added to allow group selector to timeout to 
				  rotEncTimerReset(timerSelect);// default Menu
				  timerOn(timerSelect);			// jand 15, 2013 end:
				  
				  break;
			
			 case ROTARYENCODER_SAMPLERATESELECTOR_STATE: // code may never get to this case statement could be redundant
			 	  
				  // In sample rate selection state / menu, menu will jump back to volume state once x
				  // seconds of inactivity (timout) happens.
				  timerOff(timerSelect);
				  rotEncTimerReset(timerSelect);
				  timerOn(timerSelect);
				  
				  
			
				  break;
			
			 default:	  
	  		 	  rotaryEncoder_currentstate = ROTARYENCODER_VOLUME_STATE;
				  timerOff(timerSelect);
				  //rotEncTimerReset(timerSelect);
	  	  }
	 }
	 // indicate to user that a change has been detected on rotary encoder through the serviceReqFlag!
	 serviceReqFlag = SERVICEREQFLAGYES;
	 NOP(); // for debugging
}

/******************************************************************************/
/* Name rotEncGetCurrentState
/* Desc: returns the current state of the rotary encoder
/*
/*
/*
/******************************************************************************/
unsigned char rotEncGetCurrentState (void)
{
 		 return rotaryEncoder_currentstate;
}








/******************************************************************************/
/* Name: rotEncGetRotationPosition
/* Desc: Keeps track of the position of the rotary encoder and provides a count
   		 of how much deviation in the up or down position from the starting 
		 point time0.  Time0 is time after the init routine.  
		 
		 max rotation of 76, min of 0.  Tim0 
		 
/******************************************************************************/
unsigned char rotEncGetRotationPosition(unsigned char direction)
{
 	if ((direction == ROTENCUP) && (rotEncRunningRotationalCounter <= levelMax))
	{
	   	rotEncRunningRotationalCounter++;  
	}
	else if ((direction == ROTENCDOWN) && (rotEncRunningRotationalCounter >= levelMin) )
	{
	 	rotEncRunningRotationalCounter--;
	}
	else
	{
	 	//do nothing because count has reached min or max
	}
	
	return rotEncRunningRotationalCounter;
	
}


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

