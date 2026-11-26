/********************************************************************************/
/*			Name:	Atmega128Driver.c        									*/
/*																				*/
/*	Descriptions:	Driver for ATmega128							            */ 	   																			
/*		 			 															*/
/*	    Revision:	June 2012  			Peter Lo					    		*/
/*					- Created													*/
/********************************************************************************/


#include "Atmega128Driver.h"






/********************************************************************************/
/*			Name:	atmelReadPin	        									*/
/*																				*/
/*	  Parameters:	*(volatile unsigned char *)port, int pin				    */
/*					- Port location of pin. Options: PORTA, PORTB, PORTC,       */
/*					  PORTD PORTE, PORTF, PORTG 		                		*/      
/*					- Pin location. Options: 00000001, 00000010, 00000100,      */
/*					  00001000, 00010000, 00100000, 01000000, 10000000          */ 	   																			
/*		 			 															*/
/*  Return Value:	int data
/*		   			- data read from specified input pin.  Data is returned
/*					  in bit position of specified pin.  All other bits masked	*/
/*					  to equal 0.
/*
/*	Descriptions:	Read data from [pin] of [port].							    */
/*																				*/
/********************************************************************************/


int atmelReadPin(volatile unsigned char *port, int pin)
{
	 int data;
	 
	 if (port == (volatile unsigned char *)0x22)
	 {
	  	data = PINA;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x25)
	 {
	  	data = PINB;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x28)
	 {
	  	data = PINC;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x2B)
	 {
	  	data = PIND;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x2E)
	 {
	  	data = PINE;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x31)
	 {
	  	data = PINF;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x34)
	 {
	  	data = PING;
		data &= pin;
	 }
	 return data;

}

// unsigned char returned.  Same as above version of function.

unsigned char atmelReadPinUC(volatile unsigned char *port, int pin)
{
	 unsigned char data;
	 
	 if (port == (volatile unsigned char *)0x22)
	 {
	  	data = PINA;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x25)
	 {
	  	data = PINB;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x28)
	 {
	  	data = PINC;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x2B)
	 {
	  	data = PIND;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x2E)
	 {
	  	data = PINE;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x31)
	 {
	  	data = PINF;
		data &= pin;
	 }
	 else if (port == (volatile unsigned char *)0x34)
	 {
	  	data = PING;
		data &= pin;
	 }
	 return data;

}

/********************************************************************************/
/*			Name:	atmelWrite	        										*/
/*																				*/
/*	  Parameters:	int port, int pin, int data								    */
/*					- Port location of pin. Options: PORTA, PORTB, PORTC,       */
/*					  PORTD PORTE, PORTF, PORTG 		                		*/      
/*					- Pin location. Options: 00000001, 00000010, 00000100,      */
/*					  00001000, 00010000, 00100000, 01000000, 10000000        	*/											
/*					- sets output pin high or low. Options: ONE, ZERO			*/	 
/* 	   																			*/
/*		 			 															*/
/*  Return Value:	None                   										*/
/*																				*/
/*	Descriptions:	Write [data] to [pin] of [port].							*/
/*																				*/
/********************************************************************************/
void atmelWrite(volatile unsigned char *setPort, int setPin, int data )
{
	int countShift=0, i=0, writeStatus=1;
	// locates the bit position of pin
	if (data == 1)
	{
	   // write data to port
	   *setPort |= setPin;
	}
	else
	{
	 	// write data to port
	 	*setPort &= ~setPin;
	}
}

/*******************************************************************************
/* Name: 		 atmelIOPortInit 
/* Parameters:			setPort: 	PORTA, PORTB, PORTC, PORTD, PORTE
/* 									PORTF, PORTG
/*									-Group to which the IO port belongs
/*						 setPin:	00000001, 00000010, 00000100, 00001000, 00010000
/*									00100000, 01000000, 10000000 						
/*									- Location of pin to intialize
/*				   setDirection: 	IOPORTIN, IOPORTOUT
/*								    - sets pin as an input or output
/*			   setPullDirection:	UP, DOWN
/*			   						- Only neccessary when initializing pin as
/*									  an input. Will set the input pin to a pull
/*									  up or pull down state. 	
/*
/* Return Value:					None
/*
/* Description:						Initializes specified ATmega pin.  
/******************************************************************************/
void atmelIOPortInit(volatile unsigned char *setPort, int setPin, volatile unsigned char *setDDR, int setDirection, int setPullDirection)
{
  	  int ddrtemp = 0, porttemp=0;
	  
	  ddrtemp = DDRA;
	  porttemp = PORTA;
	  
	   // PORTA pinx is an input
	   if (setDirection == IOPORTIN)
	   {
	   	  // set pinx as input 
		  *setDDR &= ~setPin;
		  ddrtemp = DDRA; 

		  // configure input pinx as pull down 
		  if (setPullDirection == PULLDOWN)
		  {
		   	 *setPort &= ~setPin;
			 porttemp = PORTA;
		  }
		  // configure input pinx as pull up
		  else if (setPullDirection == PULLUP)
		  {
		   	 *setPort |= setPin;
			 porttemp = PORTA;
		  }
	   }
	   // PORTA pinx is an output
	   else if (setDirection == IOPORTOUT)
	   {
	   	  // set pinx as output 
		  *setDDR |= setPin; 
		  ddrtemp = DDRA;
	   }
}
