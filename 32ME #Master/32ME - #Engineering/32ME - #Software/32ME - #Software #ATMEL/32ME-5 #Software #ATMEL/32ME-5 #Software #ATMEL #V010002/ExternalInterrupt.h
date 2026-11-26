#ifndef __EXTERNALINTERRUPT_H
#define __EXTERNALINTERRUPT_H

#include "PinAssignment.h"
#include "common.h"

/*
#define ACTIVELOW			0
#define TOGGLE				1
#define FALLINGEDGE			2
#define RISINGEDGE			3

#define PULL_DOWN			0
#define PULL_UP				1

//Select desired interrupt port
//Options: PORTD or PORTE
#define INTPORT	 		   PORTE

//Select desired interrupt pin
//PORTD options: BIT3..0
//PORTE options: BIT7..4
#define INTPIN	 		   BIT4

//Select port data direction register
//PORTD options: DDRD
//PORTE options: DDRE
#define INTDDR	 	 	   DDRE 

//Select pull direction
//Options: PULL_UP or PULL_DOWN
#define INTPULL	   	  	   PULL_UP

//Select desired trigger method
//PORTD options: ACTIVELOW, FALLINGEDGE, RISINGEDGE
//PORTE options: ACTIVELOW, TOGGLE, FALLINGEDGE, RISINGEDGE
#define INTTRIG	 		   FALLINGEDGE	
*/

// Trigger Methods
#define ACTIVELOW			0
#define TOGGLE				1
#define FALLINGEDGE			2
#define RISINGEDGE			3

// Pull methods
#define PULL_DOWN			0
#define PULL_UP				1


/******externalInterruptInit function prototypes************/
void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger);
void interruptTriggerSetup(int intPin, int intTrigger);
void interruptEnable(int intPin);


#endif