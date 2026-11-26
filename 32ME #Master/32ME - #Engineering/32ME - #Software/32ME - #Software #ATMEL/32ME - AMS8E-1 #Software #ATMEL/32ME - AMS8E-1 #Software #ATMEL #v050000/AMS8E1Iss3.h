#ifndef __AMS8E1Iss3_h
#define __AMS8E1Iss3_h

#include <iom128v.h>
#include <iom128v.h>
#include <macros.h>
#include <eeprom.h>		
#include "SPIAt128.h"
#include "UARTAt128.h"
#include "Atmega128Driver.h"


void initialization(void);
void port_init(void);
void watchdog_init(void);
void AMS8Init32Or64SelectIO (void);
void AMS8Check32Or64Select (unsigned int thirtyTwoGroupSelect);


#define AMS832OR64SELPORT 	PORTC
#define AMS832OR64SELPIN	0
#define AMS832OR64SELDDR	DDRC

#endif

