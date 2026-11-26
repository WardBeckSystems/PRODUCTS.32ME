/******************************************************************************/
/**  Desc:  Atmega 128 I/O initialization for AMS8E-1 Iss3 board			 **/
/**   Rev:	Created June 25, 2012 - Peter Lo	  	  	   					 **/
/**
/******************************************************************************/

#include "AMS8E1Iss3.h"


/**************************************************************/
//call this routine to initialise all peripherals
void initialization(void)
{
 //stop errant interrupts until set up

 CLI(); 	   			  //disable all interrupts
 XDIV  = 0x00; 			  //xtal divider
 XMCRA = 0x00; 			  //external memory
 port_init();
 spi_init();
 watchdog_init();
 uart0_init();
 //uart1_init(); plo removed only used on mlc8
 
 MCUCR = 0x00;
 MCUCSR = 0x00;	 		  //JTAG enabled
 EICRA = 0x00; 	 		  //extended ext ints
 EICRB = 0x00; 			  //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x00; 			  //timer interrupt sources
 ETIMSK = 0x00; 		  //extended timer interrupt sources
 SEI();   				  //re-enable interrupts

 //all peripherals are now initialised
}
/*********************************************************************/
// in the data direction registers 1 = output, 0 = input

void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0xF0;
 
//Ali-Rem PORTB = 0xF4;
//Ali-Rem DDRB  = 0xFB;
 PORTB = 0xE4; //Ali-Add
 DDRB  = 0xE3; //Ali-Add
 
 PORTC = 0xBF; //m103 output only
 DDRC  = 0xEF;
 
 PORTD = 0xFF;
 DDRD  = 0xBF;
 
 PORTE = 0xAF;
 DDRE  = 0x47;
 
 PORTF = 0xFF;
 //DDRF  = 0xFC;
 DDRF  = 0xF4;
 
 PORTG = 0x1B;
 DDRG  = 0xFD;
 
}
/******************************************************************/
//Watchdog initialisation
// prescale: 16K cycles
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}