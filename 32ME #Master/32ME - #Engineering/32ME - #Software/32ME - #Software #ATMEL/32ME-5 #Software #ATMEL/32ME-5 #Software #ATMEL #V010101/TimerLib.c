

#include "TimerLib.h"

static int prescaleTimer1;
static int prescaleTimer2;
static int prescaleTimer3;


/*
void timerSetup(char timerSel, char modeSel, char compareSel, char prescaleSel, char interruptSel)
{
 	 if (timerSel == TIMER1)
	 {	 
	 	 prescaleTimer1 = prescaleSel;
	 	 
	  	 if (modeSel == CTCMODE)
		 {
		  	 TCCR1B |= (1 << WGM12);
		 }
		 if (compareSel == NOCOMPAREOUT)
		 {
		 } 	 
		  	 
	 }	
}	   
*/


/*******************************************************************************
/* Name: timerInit
/* Desc: initializes the timer but does not enable the interrupt
/*
/*
/*
/******************************************************************************/
void timerInit(unsigned char timerSelx, unsigned char durationx)
{
 	 if (timerSelx == TIMER3)
	 {
	 
		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	 
	 	  //ETIMSK |= (1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
	 	  ETIFR |= (1 << OCF3B);
		  
 	 	  TCCR3B = 0;  							//DISABLE TIMER3

	 	  TCNT3H = 0;              		        //SET TIMER3 TO 0
	 	  TCNT3L = 0;

	 	  OCR3BH = (62499 >> 8);                 //SET COMPARE VALUE = .5 SECONDS
	 	  OCR3BL = (62499 & 0XFF);
	
	 	  TCCR3B |= (1 << CS31 | 1 << CS30);		//START TIMER3 W/ PRESCALER=64
	 
	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	 }
	 // initialize timer 2 over flow interrupts
	 else if (timerSelx == TIMER1)
	 {
	  	  CLI();
		  
		  //TIFR &= ~(1<<OCF1B); 
		  //TIMSK |= (1<<OCIE1B);
		  
		  TCCR1B = 0;	// 
		  
		  TCNT1H = 0;	   		  	 		   	 // set timer1 counter to zero
		  TCNT1L = 0;
		  
		  //OCR1BH = durationHx;	  		 		 // SET COMPARE VALUE TO 0.5 SECONDS
		  //OCR1BL = durationLx;
		  
		  OCR1BH = (durationx >> 8);	  		 		 // SET COMPARE VALUE TO 0.5 SECONDS
		  OCR1BL = (durationx & 0xff);
		  
		  //ICR1H = (62499 >> 8);
		  //ICR1L = (62499 & 0xFF);
		  
		  // clear ETIFR ocf1c?
		  
		   
		  TCCR1B |= ((1<<CS12) | (1<<CS10)); // START TIMER W/ PRESACALER = 64
		  
		  SEI();
		  
	 }
	 
	 else if (timerSelx == TIMER2)
	 {
	  	  CLI();
		  TCCR2 = 0;
		  TCNT2 = 0;
		  OCR2 = (durationx >>8);
		  
		  TCCR2 |= ((1<<CS21) | (1<< CS20)) // prescaler of 64
		  
		  SEI();
	 
	 
	 }
}

/*******************************************************************************
/* Name timerOn
/* Desc: Enables the timer interrup.  Warning this function does not initialize
/* 		 the timer.
/*
/*
/******************************************************************************/
void timerOn(unsigned char timerSelx)
{
 	 if (timerSelx == TIMER3)
	 {
	 
		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	 
	 	  ETIMSK |= (1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
		  
	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	 }
	 else if (timerSelx == TIMER1)
	 {
	  	  CLI();
		  TCCR1B = 0;
		  timerReset(TIMER1);
		  TCCR1B |= ((1<<CS12) | (1<<CS10)); // START TIMER W/ PRESACALER = 64
		  TIMSK |= (1<<OCIE1B);
		  
		  SEI();
	 
	 }
	 
	 else if (timerSelx == TIMER2)
	 {
	  	  CLI();
		  TCCR2 = 0;
		  timerReset(timerSelx);
		  TCCR2 |= ((1<<CS21) | (1<< CS20)); // prescaler of 64
	 	  TIMSK = (1<<OCIE2);
		  SEI();
		  
	 }
	 
}

/******************************************************************************
/* Name: timerOff
/* Desc: Turns the timer interrupts off
/*
/*
/*
/******************************************************************************/
void timerOff(unsigned char timerSelx)
{
 	 if (timerSelx == TIMER3)
	 {
	 
		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	 
	 	  ETIMSK &= ~(1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
	 	  timerReset(timerSelx);
	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	 }
	 else if (timerSelx == TIMER1)
	 {
	  	  CLI();
		  TIMSK &= ~(1<<OCIE1B);
	 	  timerReset(timerSelx);
		  SEI();
	 
	 }
	 else if (timerSelx == TIMER2)
	 {
	  	  CLI();
		  TIMSK &= ~(1<<OCIE2);
		  timerReset(timerSelx);
		  SEI();
	 }
	 

}

void timerReset(char timerSelx)
{ 
	 if (timerSelx == TIMER3)
	 {
	  	TCNT3H = 0;
		TCNT3L = 0;
	 }
	 else if (timerSelx == TIMER1)
	 {
	  	  TCNT1H = 0;	   		  	 		   	 // set timer1 counter to zero
		  TCNT1L = 0;
	 }
	 else if (timerSelx == TIMER2)
	 {
	  	  TCNT2 = 0;
	 }
	 

}	 


//unsigned char pushbuttonCounter = 0;
//unsigned int overflowCounter = 0;

/*#pragma interrupt_handler externalInterrupt_isr:6
void externalInterrupt_isr(unsigned char pushbuttonCounter, unsigned int overflowCounter)
{
 	 overflowCounter = 0;					//SET OVERFLOW COUNTER TO 0
	 pushbuttonCounter++;					//INCREMENT PUSHBUTTON COUNTER
	 pushbuttonTimer();						//START PUSHBUTTON TIMER

}*/
/*
#pragma interrupt_handler pushbuttonOverflow_isr:30

void pushbuttonOverflow_isr(void)
{
  	 overflowCounter++;
	 
	 if ((overflowCounter == 6) && (release1 == 0))  //button held for 3 seconds
	 {
	  		overflowCounter = 0;
			pushbuttonCounter = 4;
			//sample rate screen
	 }
	 if (overflowCounter == 20)	   			 		 //no activity for 10 seconds
	 {
	  		overflowCounter = 0;
			pushbuttonCounter = 0;
			PROCESS_VOLUME_SETUP_INFORMATION;
	 }
}*/




