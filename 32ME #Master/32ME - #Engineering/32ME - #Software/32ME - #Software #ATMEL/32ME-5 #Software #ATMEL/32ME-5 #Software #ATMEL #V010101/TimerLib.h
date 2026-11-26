#ifndef __TIMERLIB_H
#define __TIMERLIB_H

#include <iom128v.h>
#include <macros.h>
//#include "common.h"
//#include "ExternalInterrupt.h"



//static unsigned int pushbuttonCounter = 0;
//static unsigned int overflowCounter = 0;
static unsigned char timerSel;
static unsigned char time;
/* TIMER LIBRARY FOR 8MHz CLOCK */


//timerSel: timer select
#define TIMER1										1
#define TIMER2										2
#define TIMER3										3

// timer1 and 3 timing (16 bit timers)
#define THREESECONDS								6
#define TENSECONDS									20
#define ONESECOND									2
#define TWOSECONDS									4
#define THREESECONDS								6

// timer 2 timing (8 bit timer)
#define TIMER2THREEHUNDREMILISECONDS				85

#define ONEMILISECOND								50
#define TWOMILISECONDS								100
#define FIVEMILISECONDS								250								


/*
//mode select
#define NORMALMODE									0
#define CTCMODE										1
#define FASTPWM										2
#define PCORRECTPWM									3
#define FPCORRECTPWM								4

//compare output select
#define NOCOMPAREOUT								0
#define COMPA										1
#define COMPB										2
#define COMPC										3
#define COMPAB										4
#define COMPAC										5
#define COMPBC										6
#define COMPABC										7

//prescaler select
#define NOCLOCK	  									0
#define DIVBY1										1
#define DIVBY8										2
#define DIVBY64										3
#define DIVBY256									4
#define DIVBY1024									5
#define EXTERNFALL									6
#define EXTERNRISE									7

//force compare select
#define FORCEA		  								0
#define FORCEB										1
#define FORCEC										2
#define FORCEAB										3
#define FORCEAC										4
#define FORCEBC										5
#define FORCEABC									6

//interrupt enable select
#define INCAPTUREINT								0
#define COMPAINT									1
#define COMPBINT									2
#define COMPCINT									3

// time: time interval to have timer on
#define ONESECOND	   	  	   		   				1
#define THIRTYSECOND								30 
*/

/*function prototypes*/
//void pushbuttonTimer(void);
void timerReset(char timerSelx);
void timerOn(unsigned char timerSelx);
void timerInit(unsigned char timerSelx, unsigned char durationx);
void timerOff(unsigned char timerSelx);

#endif