#ifndef __AMS8E1Iss3_h
#define __AMS8E1Iss3_h

#include <iom128v.h>
#include <iom128v.h>
#include <macros.h>
#include <eeprom.h>		
#include "SPIAt128.h"
#include "UARTAt128.h"

void initialization(void);
void port_init(void);
void watchdog_init(void);

#endif

