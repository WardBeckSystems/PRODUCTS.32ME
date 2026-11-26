#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions


/*************************************************************/
void ANALOG_CHECK(void)
{
// if (analog_available == YES)
 	audio_source_max = ANALOG;
//	NOP();
}
