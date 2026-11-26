#include "TimerAt128.h"


/******************************************************************************/
/**	Desc: INitializes ATMega128 timer										 **/
/**		  			  														 **/
/******************************************************************************/


void TMR128Init(void)
{
 	 // configure the timer mode
   TCCR0A  = BIT(WGM01);
   // set the counter rate to CLK/64 = 125 kHz
   TCCR0A |= BIT(CS01) | BIT(CS00);
   // interrupt when count == 125 (every 1 millisecond)
   OCR0   = 124;
   // clear the counter
   TCNT0  = 0;
   // enable the overflow interrupt
   TIMSK0 = BIT(OCIE0A);

}