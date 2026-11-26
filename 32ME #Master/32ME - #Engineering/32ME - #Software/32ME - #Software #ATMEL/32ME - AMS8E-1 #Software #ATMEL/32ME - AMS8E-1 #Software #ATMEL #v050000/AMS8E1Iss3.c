/******************************************************************************/
/**  Desc:  Atmega 128 I/O initialization for AMS8E-1 Iss3 board			 **/
/**   Rev:	Created June 25, 2012 - Peter Lo	  	  	   					 **/
/**
/******************************************************************************/

#include "AMS8E1Iss3.h"

static void AMS832Or64SelectHigh(void);
static void AMS832Or64SelectLow(void);

static unsigned int pthirtyTwoGroupSelect;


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
 AMS8Init32Or64SelectIO(); // initialize group select I/O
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
 //PORTA = 0xFF;
 DDRA  = 0xE0;
 PORTA = 0xEF;
 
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

void AMS8Init32Or64SelectIO (void)
{
 	 atmelIOPortInit (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), &AMS832OR64SELDDR, IOPORTOUT, PULLDOWN);
	 AMS832Or64SelectLow();
	 
}
//=======================================================//
//  Name: AMS8Check32Or64Select							 //
//  Desc: Function checks to see if 32/64 group selector //
//		  has been toggled.  If so, change of state is	 //
//		  indicated to fpga. 			   	  		  	 //
//		  			   									 //
//=======================================================//
void AMS8Check32Or64Select (unsigned int thirtyTwoGroupSelect)
{
 	 if (pthirtyTwoGroupSelect != thirtyTwoGroupSelect)
	 {
	 	 
	 	 if (thirtyTwoGroupSelect == 0)
	 	 {
	  	  	AMS832Or64SelectLow();
			NOP();
	 	 }
	 	 else
	 	 {
	  	  	AMS832Or64SelectHigh();
			NOP();
	 	 }
	 }
	 
	 pthirtyTwoGroupSelect = thirtyTwoGroupSelect;
}

static void AMS832Or64SelectHigh(void)
{
 	  atmelWrite (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), 1);
}

static void AMS832Or64SelectLow(void)
{
 	  atmelWrite (&AMS832OR64SELPORT, BIT(AMS832OR64SELPIN), 0);
}


