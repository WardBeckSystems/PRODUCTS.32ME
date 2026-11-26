//AMS8-5 

#ifndef __AMS85_H
#define __AMS85_H

#include <macros.h>
#include "common.h"
#include "Atmega128Driver.h"

//shift leds
#define SHIFT_STROBE_LOW			PORTA &= ~BIT2
#define SHIFT_STROBE_HIGH			PORTA |= BIT2
#define SHIFT_CLOCK_LOW				PORTA &= ~BIT0
#define SHIFT_CLOCK_HIGH			PORTA |= BIT0
#define SHIFT_DATA_WRITE_LOW		PORTA &= ~BIT1
#define SHIFT_DATA_WRITE_HIGH		PORTA |= BIT1
#define BIT_COUNTER					8

// 32 Selector
#define SEL64PORT					PORTC
#define SEL64PIN					1
#define	SEL64DDR					DDRC

#define SEL32PORT   				PORTC
#define SEL32PIN					0
#define SEL32DDR					DDRC


void SHIFT_OUT(unsigned char data_out);

/*====== 1-32, 33-64 selector function prototype -=========*/
void AMS8Init32SelectorIO(void);
unsigned int AMS8ToggleSelector(void);
static void AMS832SelectorOn(void);
static void AMS832SelectorOff(void);
static void AMS864SelectorOn(void);
static void AMS864SelectorOff(void);

#endif
