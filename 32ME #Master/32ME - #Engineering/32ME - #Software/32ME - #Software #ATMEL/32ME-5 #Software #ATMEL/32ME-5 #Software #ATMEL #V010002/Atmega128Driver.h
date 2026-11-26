#ifndef __ATMEGA128DRIVER_H
#define __ATMEGA128DRIVER_H

#include <iom128v.h>
#include <macros.h>
//#include "common.h"



/*******************************************************************************
** Definitions for AT90CAN128 driver package	 							  **
*******************************************************************************/
#define PULLDOWN		0
#define PULLUP			1
#define FLOAT			1

#define IOPORTIN		0
#define IOPORTOUT		1

#define ZERO			0
#define ONE     		1

// ATMEGA128Driver package

void atmelWrite(volatile unsigned char *port, int pin, int data );
int atmelReadPin(volatile unsigned char *port, int pin);
void atmelIOPortInit(volatile unsigned char *setPort, int setPin, volatile unsigned char *setDDR, int setDirection, int setPullDirection);
unsigned char atmelReadPinUC(volatile unsigned char *port, int pin);
#endif
