	.module TimerAt128.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\TimerAt128.c
	.dbfunc e TMR128Init _TMR128Init fV
	.even
_TMR128Init::
	.dbline 0 ; func end
	ret
	.dbend
; #include "TimerAt128.h"
; 
; 
; /******************************************************************************/
; /**	Desc: INitializes ATMega128 timer										 **/
; /**		  			  														 **/
; /******************************************************************************/
; 
; 
; void TMR128Init(void)
; {
;  	 // configure the timer mode
;    TCCR0A  = BIT(WGM01);
;    // set the counter rate to CLK/64 = 125 kHz
;    TCCR0A |= BIT(CS01) | BIT(CS00);
;    // interrupt when count == 125 (every 1 millisecond)
;    OCR0   = 124;
;    // clear the counter
;    TCNT0  = 0;
;    // enable the overflow interrupt
;    TIMSK0 = BIT(OCIE0A);
; 
; }
