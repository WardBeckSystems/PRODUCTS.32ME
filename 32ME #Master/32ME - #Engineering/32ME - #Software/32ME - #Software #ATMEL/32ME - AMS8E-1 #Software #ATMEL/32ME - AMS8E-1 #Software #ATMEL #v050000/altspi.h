/*******************************************************************************
 * FILENAME:
 *    altspi.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Altera Serial Peripheral Interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _ALTSPI_H
#define _ALTSPI_H

#include <ioCAN128v.h>
#include <macros.h>

#include "bits.h"
#include "common/types.h"

// definition of registers
#define ALTERA_REG_LED_1    0x0F          // controls the main LEDs
#define ALTERA_REG_LED_2    0x0E          // secondary LED register
#define ALTERA_REG_EXT_CS   0x11          // controls CS to Gennum devices

// definition of values
#define ALTERA_CS_GS2970    0x01          // selects the GS2970
#define ALTERA_CS_GS2962    0x02          // selects the GS2962
#define ALTERA_CS_NONE      0x00          // deselect all devices

#define ALTERA_READ_FLAG    0x80          // set MSB of address for read

// IO pins
#define ALTERA_CS_HIGH     (PORTE |= BIT7)   // CS on PE7, active high
#define ALTERA_CS_LOW      (PORTE &= ~BIT7)

#define ALTERA_SCLK_HIGH   (PORTE |= BIT5)   // SCLK on PE5
#define ALTERA_SCLK_LOW    (PORTE &= ~BIT5)

#define ALTERA_MOSI_HIGH   (PORTE |= BIT6)   // serial data out on PE6
#define ALTERA_MOSI_LOW    (PORTE &= ~BIT6)

#define ALTERA_MISO_READ   (PIND & BIT0)     // serial data in on PD0

// function prototypes

/** initialize the io pins to talk to the altera */
void  alteraInitSpi(void);

/** read an 8-bit value from the specified address */
uint8 alteraRead(uint8 address);

/** write an 8-bit value to the specified address */
void alteraWrite(uint8 address, uint8 value);

#endif
