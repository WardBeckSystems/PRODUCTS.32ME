#ifndef __EEPROM_H
#define __EEPROM_H

//#include <eeprom.h>		//The EEPROM read and write functions

//from eeprom.c

extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
//extern unsigned char READ_BOARD_ISSUE(unsigned char address);

#endif

