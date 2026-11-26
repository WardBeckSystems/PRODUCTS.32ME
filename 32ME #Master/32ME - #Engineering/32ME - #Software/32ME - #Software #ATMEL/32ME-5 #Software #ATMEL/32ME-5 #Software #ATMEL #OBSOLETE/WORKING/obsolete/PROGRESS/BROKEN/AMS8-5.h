//AMS8-5 

#ifndef __AMS85_H
#define __AMS85_H

//shift leds
#define SHIFT_STROBE_LOW			PORTA &= ~BIT2
#define SHIFT_STROBE_HIGH			PORTA |= BIT2
#define SHIFT_CLOCK_LOW				PORTA &= ~BIT0
#define SHIFT_CLOCK_HIGH			PORTA |= BIT0
#define SHIFT_DATA_WRITE_LOW		PORTA &= ~BIT1
#define SHIFT_DATA_WRITE_HIGH		PORTA |= BIT1
#define BIT_COUNTER					8

extern void SHIFT_OUT(unsigned char data_out);

#endif
