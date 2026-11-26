#line 6 "H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\TimerAt128.h"
void TMR128Init(void);



#line 10 "H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\TimerAt128.c"
void TMR128Init(void)
{

 TCCR0A = BIT(3);

 TCCR0A |= BIT(1) | BIT(0);

 (*(volatile unsigned char *)0x51) = 124;

 (*(volatile unsigned char *)0x52) = 0;

 TIMSK0 = BIT(OCIE0A);

}
