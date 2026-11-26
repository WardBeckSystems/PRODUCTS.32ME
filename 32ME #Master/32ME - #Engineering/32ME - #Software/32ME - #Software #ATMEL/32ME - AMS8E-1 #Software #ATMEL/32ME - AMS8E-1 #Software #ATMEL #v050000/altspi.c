/*******************************************************************************
 * FILENAME:
 *    altspi.c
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

#include "altspi.h"

/**
 *  single byte read/write to the fpga.
 */
static uint8 alteraRWByte(uint8 odata)
{
   uint8 ix;
   uint8 idata = 0;

   for (ix = 0; ix < 8; ix++)
   {
      // clock out data on leading edge, MSB first
      if ((odata & BIT7) != 0)
         ALTERA_MOSI_HIGH;
      else
         ALTERA_MOSI_LOW;

      odata <<= 1;

      ALTERA_SCLK_HIGH;
      ALTERA_SCLK_LOW;

      // clock in data following trailing edge, MSB first
      idata <<= 1;
      if ((ALTERA_MISO_READ) != 0)
         idata |= 0x01;
      else
         idata |= 0x00;
   }
   return idata;
}

/**
 *  single register read/write operation to the fpga.
 */
static uint8 alteraReadWrite(uint8 addr, uint8 data)
{
   // value stored in the register
   uint8 regval;

   ALTERA_CS_HIGH;                     // chip select
   ALTERA_SCLK_LOW ;                   // clock to idle

   alteraRWByte(addr);                 // write the address
   regval = alteraRWByte(data);        // write the data

   // leave output pin in consistent state
   ALTERA_MOSI_LOW;
   ALTERA_CS_LOW;                      // deselect

   return regval;
}

/**
 *  read an 8-bit register value from the specified address
 */
uint8 alteraRead(uint8 address)
{
   return alteraReadWrite(address | ALTERA_READ_FLAG, 0);
}

/**
 *  write an 8-bit regval to the specified address
 */
void alteraWrite(uint8 address, uint8 regval)
{
   alteraReadWrite(address & ~ALTERA_READ_FLAG, regval);
}

/**
 *  initialize the io pins to talk to the altera
 */
void  alteraInitSpi(void)
{
   // serial data out on PD0
   PORTE &= ~BIT6;
   DDRE |= BIT6;
   // SCLK on PE5
   PORTE &= ~BIT5;
   DDRE |= BIT5;
   // CS on PE7, active high 
   PORTE &= ~BIT7;
   DDRE |= BIT7;
}


