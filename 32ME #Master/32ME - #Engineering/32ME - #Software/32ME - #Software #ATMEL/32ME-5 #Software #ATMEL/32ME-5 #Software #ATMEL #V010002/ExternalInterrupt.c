#include "ExternalInterrupt.h"

/**************************************************************************************************/
/*  Name: externalInterruptInit
/*  Parameters are set in ExternalInterrupt.h
/*  Refer to ExternalInterrupt.h for parameter options.
/*  Function should be placed in main program and only be called once
/*  Function should be called in the following format
/*  externalInterruptInit(&INTPORT, &INTPIN, &INTDDR, &INTPULL, &INTTRIG);
/**************************************************************************************************/

//interrupt handler definition must be defined based on which pin is used
//Ex.  If your external interrupt is on PORTE BIT4 use:
//#pragma interrupt_handler externalInterrupt_isr:iv_EXT_INT4
//This statement and its related code should be placed in a file related to your interrupt.

/***************function prototypes************/

//void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger);
//void interruptTriggerSetup(int intPin, int intTrigger);
//void interruptEnable(int intPin);
/**********************************************/

/**********************************************/
//This function sets the interrupt trigger bits ISCn1 and ISCn0
//where n corresponds to the external interrupt port
//Ex. PORT D BIT 0 will set ISC01 and ISC00
void interruptTriggerSetup(int intPin, int intTrigger)
{
 	 if (intPin == BIT0)
	 {
   	 	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRA &= ~((1 << ISC01) | (1 << ISC00));
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRA |= (1 << ISC01);
	  	   EICRA &= ~(1 << ISC00);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRA |= ((1 << ISC01) | (1 << ISC00));
   		}
	 }
	 if (intPin == BIT1)
	 {
   	  	if (intTrigger == ACTIVELOW)
   		{
   	 	   EICRA &= ~((1 << ISC11) | (1 << ISC10));
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRA |= (1 << ISC11);
	 	   EICRA &= ~(1 << ISC10);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRA |= ((1 << ISC11) | (1 << ISC10));
   		}
	 }
	 if (intPin == BIT2)
	 {
   	 	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRA &= ~((1 << ISC21) | (1 << ISC20));
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRA |= (1 << ISC21);
	  	   EICRA &= ~(1 << ISC20);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRA |= ((1 << ISC21) | (1 << ISC20));
   		}
	 }
	 if (intPin == BIT3)
	 {
   	 	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRA &= ~((1 << ISC31) | (1 << ISC30));
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRA |= (1 << ISC31);
	  	   EICRA &= ~(1 << ISC30);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRA |= ((1 << ISC31) | (1 << ISC30));
   		}
	 }
	 if (intPin == BIT4)
	 {
   	  	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRB &= ~((1 << ISC41) | (1 << ISC40));
   		}
		if (intTrigger == TOGGLE)
   		{
   	  	   EICRB &= ~(1 << ISC41);
	  	   EICRB |= (1 << ISC40);
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRB |= (1 << ISC41);
	  	   EICRB &= ~(1 << ISC40);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRB |= ((1 << ISC41) | (1 << ISC40));
   		}
	 }	
	 if (intPin == BIT5)
	 {
   	  	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRB &= ~((1 << ISC51) | (1 << ISC50));
   		}
   		if (intTrigger == TOGGLE)
   		{
   	  	   EICRB &= ~(1 << ISC51);
	  	   EICRB |= (1 << ISC50);
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRB |= (1 << ISC51);
	  	   EICRB &= ~(1 << ISC50);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRB |= ((1 << ISC51) | (1 << ISC50));
   		}
	 }
	 if (intPin == BIT6)
	 {   
   	 	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRB &= ~((1 << ISC61) | (1 << ISC60));
   		}
   		if (intTrigger == TOGGLE)
   		{
   	  	   EICRB &= ~(1 << ISC61);
	  	   EICRB |= (1 << ISC60);
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRB |= (1 << ISC61);
	  	   EICRB &= ~(1 << ISC60);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRB |= ((1 << ISC61) | (1 << ISC60));
   		}
	 }
	 if (intPin == BIT7)
	 {
   	  	if (intTrigger == ACTIVELOW)
   		{
   	  	   EICRB &= ~((1 << ISC71) | (1 << ISC70));
   		}
   		if (intTrigger == TOGGLE)
   		{
   	  	   EICRB &= ~(1 << ISC71);
	  	   EICRB |= (1 << ISC70);
   		}
   		if (intTrigger == FALLINGEDGE)
   		{
   	  	   EICRB |= (1 << ISC71);
	  	   EICRB &= ~(1 << ISC70);
   		}
   		if (intTrigger == RISINGEDGE)
   		{
   	  	   EICRB |= ((1 << ISC71) | (1 << ISC70));
   		}
	 }
}
//This function sets the interrupt enable bit INTn
//where n corresponds to the external interrupt port being used.
//Ex. PORT D BIT 0 will set the EIMSK INT0 bit.
void interruptEnable(int intPin)
{
 	 if (intPin == BIT0)
   	 {
   	  	EIMSK |= (1 << INT0);
   	 }
	 if (intPin == BIT1)
   	 {
   	  	EIMSK |= (1 << INT1);
   	 }
	 if (intPin == BIT2)
   	 {
      	EIMSK |= (1 << INT2);
	 }
	 if (intPin == BIT3)
   	 {
      	EIMSK |= (1 << INT3);
     }
	 if (intPin == BIT4)
   	 {
      	EIMSK |= (1 << INT4);
     }
	 if (intPin == BIT5)
   	 {
  	     EIMSK |= (1 << INT5);
     }
	 if (intPin == BIT6)
   	 {
      	EIMSK |= (1 << INT6);
     }
	 if (intPin == BIT7)
   	 {
      	EIMSK |= (1 << INT7);
     }
}       

//This function sets the Port and Pin assignments for the interrupt
//and calls the previous functions (interruptEnable and interruptTriggerSetup)
//to enable the interrupt and set the trigger type.
void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger)
{
 	 //if (intPort == &INTPORT)
   	 //{
		*intDDR &= ~intPin;
   
   		if (intPullUpDown == PULL_DOWN)
   		{
		   *intPort &= ~intPin;
		}
   		else if (intPullUpDown == PULL_UP)
   		{
	   	   *intPort |= intPin;
		}
     //}
	
	 interruptEnable(intPin);
	 interruptTriggerSetup(intPin, intTrigger);
	
}
