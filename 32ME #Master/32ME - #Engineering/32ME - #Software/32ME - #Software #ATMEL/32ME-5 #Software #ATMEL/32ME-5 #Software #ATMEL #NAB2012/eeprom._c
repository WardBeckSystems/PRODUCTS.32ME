#include <ioCAN128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions

void EEPROM_initialization(void);
void SAVE_DATA(unsigned char address1, unsigned char data1);
unsigned char READ_BOARD_ISSUE(unsigned char address);

/***************************************************************/
/*	This is the section for the EEPROM subroutines			   */
/***************************************************************/
void EEPROM_initialization(void)
{
 // Reset the EEPROM control and data registers
 EEDR = 0;
 EECR = 0;
}
/*************************************************************/
void SAVE_DATA(unsigned char address1, unsigned char data1)
{
 while (EEPROMwrite(address1, data1))
	WDR();
}
/*************************************************************/
unsigned char READ_BOARD_ISSUE(unsigned char address)
{
 unsigned char result = 0;
 
 if (EEPROMread(0x01) == 0xAA){
 	result = EEPROMread(address);		// check if valid data has been stored in EEPROM
    }
 
 return result;
}
 