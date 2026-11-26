//AMS8-5 for AMS8-1B
#include "AMS8-5.h"
//void SHIFT_OUT(unsigned char data_out);

static unsigned int selectorToggle = 0;  // Global variable

/*******************************************************************/
void SHIFT_OUT(unsigned char data_out)
{
 unsigned char i;
 
 SHIFT_STROBE_LOW;
 SHIFT_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & BIT7) == 0)
  	 SHIFT_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 SHIFT_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  SHIFT_CLOCK_HIGH;
  SHIFT_CLOCK_LOW;
  }
  
  SHIFT_STROBE_HIGH;
}

/*==================== 33/ 64 SELECTOR RELATED FUNCTIONS ====================**/

/******************************************************************************/
/** Desc: Initializes Atega128 IO as output to selector LED's				 **/
/**		  	  	  	  	   	  		   		   								 **/
/**		  	  	  	  	   	  		   		   								 **/
/******************************************************************************/
void AMS8Init32SelectorIO(void)
{
 	 // initialize port, pins, data direction on atmel
	 // 33 - 64 LED indicator
	 atmelIOPortInit(&SEL64PORT, BIT(SEL64PIN), &SEL64DDR, IOPORTOUT, PULLDOWN);
 	 
	 // 1 - 32 LED indicator
	 atmelIOPortInit(&SEL32PORT, BIT(SEL32PIN), &SEL32DDR, IOPORTOUT, PULLDOWN);
	 
	 AMS832SelectorOn(); // turn on 1-32 Selector LED upon intialization
	 AMS864SelectorOff();
	 
}

/******************************************************************************/
/** Desc: Alternates turning on the 1-32 Selector LED or 33 - 64 LED on 	 **/
/**		  each time this function is called.  Both selector LED's will never **/
/**		  be illuminated simultaneously.	   								 **/
/**
/** Params: selectorToggle
/**			- a static global variable used to toggle between 1st selector and 
			  2nd selector LED.
/**
/**
/******************************************************************************/
unsigned int AMS8ToggleSelector(void)
{
 	  selectorToggle = ~selectorToggle;
	//  AMS864SelectorOff();
	//  AMS832SelectorOn();
	  
	   
	  if (selectorToggle == 0)
	  {
	   	 AMS864SelectorOff();
		 AMS832SelectorOn();
		 
		 return selectorToggle;
	  }
	  else
	  {
	   	  AMS832SelectorOff();
		  AMS864SelectorOn();
		  
		  return selectorToggle;
	  }	  
}

/******************************************************************************/
/** Desc: Turns on 1-32 Selector LED									 **/
/**		  	  	  	  	   	  		   		   								 **/
/**		  	  	  	  	   	  		   		   								 **/
/******************************************************************************/
static void AMS832SelectorOn(void)
{
 	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 1 );
}

/******************************************************************************/
/** Desc: Turns off 1-32 Selector LED									 	 **/
/**		  	  	  	  	   	  		   		   								 **/
/**		  	  	  	  	   	  		   		   								 **/
/******************************************************************************/
static void AMS832SelectorOff(void)
{
 	 atmelWrite( &SEL32PORT, BIT(SEL32PIN), 0 );
}

/******************************************************************************/
/** Desc: Turns on 33-64 Selector LED									 **/
/**		  	  	  	  	   	  		   		   								 **/
/**		  	  	  	  	   	  		   		   								 **/
/******************************************************************************/
static void AMS864SelectorOn(void)
{
 	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 1 );
}

static void AMS864SelectorOff(void)
{
 	 atmelWrite( &SEL32PORT, BIT(SEL64PIN), 0 );
}

/**======================END OF SELECTOR FUNCTIONS ===========================**/




