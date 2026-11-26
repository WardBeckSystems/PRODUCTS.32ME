#ifndef __ROTARYENCODER_H
#define __ROTARYENCODER_H

#include <iom128v.h>
#include "TimerLib.h"
#include "ExternalInterrupt.h"
#include "AMS8-5.h"



/******************************************************************************
  ROTARY ENCODER USER SETTABLE PARAMETERS
/******************************************************************************/
// interrupts
#define		SWITCHPULL	   							PULL_UP
#define		SWITCHTRIGGER							TOGGLE
#define		ROTATIONTRIGGER							FALLINGEDGE
#define		ROTATIONPULL							PULL_DOWN
//jan 16, 2013 #define		DOWNROTATIONTRIGGER						RISINGEDGE
#define	  DOWNROTATIONTRIGGER						TOGGLE

#define		DOWNROTATIONPULL						PULL_DOWN

// DEFAULT LEVEL SETTINGS
#define  LEVELMAXDEFAULT 			76
#define	 LEVELMINDEFAULT		  	0
#define  LEVELSTARTUPDEFAULT		30

// currentPair settings
#define CURRENTPAIRMAX 				30
#define CURRENTPAIRMIN				0

#define CURRENTSAMPLERATEMAX		2
#define CURRENTSAMPLERATEMIN		0

// HalfRotationIgnore Time

#define HALFROTATIONIGNORETIME		TIMER2THREEHUNDREMILISECONDS

/******************************************************************************
  NON USER CHANGEABLE PARAMETERS USED ONLY BY ROTARYENCODER LIBRARY
 																			  
/******************************************************************************/

// rotationIgnoreFlag constants
#define ROTATIONIGNOREFLAGYES 						1
#define ROTATIONIGNOREFLAGNO						0

// state parameters
#define ROTARYENCODER_VOLUME_STATE					1
#define ROTARYENCODER_PAIRSELECTOR_STATE			2
#define ROTARYENCODER_GROUPSELECTOR_STATE			3
#define ROTARYENCODER_SAMPLERATESELECTOR_STATE		4

#define		ROTENCUP 								1
#define		ROTENCDOWN								2
#define		ROTENCNOROTATION						0

//switchHoldTime options
#define		SWITCHHELDYES							1
#define		SWITCHHELDNO							0

// switchTimeOut options
#define			 SWITCHTIMEOUTYES					1
#define			 SWITCHTIMEOUTNO					0
#define			 ROTENCHOLDTIME					ONESECOND
#define			 ROTENCTIMEOUTTIME				TENSECONDS
#define			 ROTENCROTATETIMEOUT			THREESECONDS

// rotEncSwitchPress options
#define				 ROTENCSWITCHPRESSYES			1
#define				 ROTENCSWITCHPRESSNO			0

// holdServiceFlag options
#define 		   HOLDSERVICEFLAGYES				1
#define			   HOLDSERVICEFLAGNO				0

#define			   NEWUPDATEFLAGYES					1
#define			   NEWUPDATEFLAGNO					0

#define			   LASTACTIONPUSH					1
#define			   LASTACTIONROTATE					0
#define 		   LASTACTIONROTATETIMEOUT			2

// beginDebounce options
#define DEBOUNCEFLAGON								1
#define DEBOUNCEFLAGOFF								0

#define DEBOUNCETIME								FIVEMILISECONDS					

// serviceReqFlag options
#define SERVICEREQFLAGNO 						 	0
#define	SERVICEREQFLAGYES							1		 

// upPinLevel, downPinLevel constants
#define PINLEVELHIGH 		  1
#define PINLEVELLOW			  0

//currentSampleRate constants
#define CURRENTSAMPLERATE30TO50KHZ			 0

/*======================== GLOBAL VARIABLES ===================================*/
extern unsigned int rotaryEncoder_currentstate; // global variable used to keep track of current state 




/*======================= function prototypes ================================*/
unsigned char RENCAppendStatusBit(int bit_position, unsigned int status, unsigned char data);
void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);
void SWITCH_ENCODER1(void);
void SHAFT_ENCODER1(void);

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
unsigned char READ_SHAFT_ENCODER1(void);
unsigned char READ_SHAFT_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
void SWITCH_ENCODER2(void);
void SHAFT_ENCODER2(void);
void DEBOUNCE_ENCODER1(void);
void DEBOUNCE_ENCODER2(void);

//void rotaryEncoderStateMachine(unsigned int pushbuttonCounter);

// NEW function prototypes

void switchExternalInterrupt_isr(void); 
void pushbuttonOverflow_isr(void);
void rotEncInit(volatile unsigned char *upPortx, int upPinx, volatile unsigned char *downPortx, int downPinx, volatile unsigned char *switchPortx, int switchPinx);
//unsigned char rotEncReadAndTranslate(void);
void rotEncUsingInterruptsInit(unsigned char timerSelectx, unsigned char debounceTimerx, volatile unsigned char *upPortx, int upBitx, volatile unsigned char *upPinx, volatile unsigned char *upDDRx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *downPinx, volatile unsigned char *downDDRx, volatile unsigned char *switchPortx, int switchBitx, volatile unsigned char *switchPinx, volatile unsigned char *switchDDRx);
void rotEncDebug (void);
void rotaryEncoderStateMachine(unsigned int pushbuttonCounterx);
void rotEncSwitchSetState (unsigned char switchHoldTimex, unsigned char switchTimeOutx );
unsigned char rotEncGetCurrentState (void);
unsigned char rotEncGetRotation(void);
unsigned char rotEncGetLevel(void);
unsigned char rotEncGetPair(void);
unsigned char rotEncGetGroup(void);
unsigned char rotEncGetSampleRate(void);
void rotEncLevelInit (unsigned char levelMaxx, unsigned char levelMinx, unsigned char levelStartUpx);
unsigned char rotEncGetLastAction(void);
void rotEncSetCurrentSampleRate(unsigned char currentSampleRatex);
unsigned char rotEncGetServiceReqFlag(void);
void rotEncSetCurrentGroup(unsigned char currentGroupx);


#endif