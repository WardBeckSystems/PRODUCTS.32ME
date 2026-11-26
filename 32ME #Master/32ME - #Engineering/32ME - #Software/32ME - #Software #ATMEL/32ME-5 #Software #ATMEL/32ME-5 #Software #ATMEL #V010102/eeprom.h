#ifndef __EEPROM_H
#define __EEPROM_H

#include "Main.h"
//#include <eeprom.h>		//The EEPROM read and write functions

//from eeprom.c

extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
void SAVE_MODE_IN_EEPROM(void);
//extern unsigned char READ_BOARD_ISSUE(unsigned char address);

#endif

