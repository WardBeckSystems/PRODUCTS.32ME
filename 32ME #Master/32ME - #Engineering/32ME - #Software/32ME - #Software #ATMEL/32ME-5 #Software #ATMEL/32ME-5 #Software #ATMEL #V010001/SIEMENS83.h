#ifndef __SIEMENS83_H
#define __SIEMENS83_H

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
#include "common.h"

#define DISPLAY_MASK		 0xF8

//#define SIEMENS_FLASH				PORTD |= 0x80
//#define SIEMENS_RESET				PORTD |= 0x40
//#define SIEMENS_WRITE				PORTE |= 0x40

//#define SIEMENS_READ				PORTE |= 0x80
//#define NOT_SIEMENS_WRITE			PORTE &= ~0x40
//#define NOT_SIEMENS_RESET			PORTD &= ~0x40
//#define NOT_SIEMENS_FLASH			PORTD &= ~0x80

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

// END OF PASTE

#define DISPLAY_MASK		 0xF8

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

#define SIEMENS_FLASH				PORTD |= BIT7
#define NOT_SIEMENS_FLASH			PORTD &= ~BIT7

#define SIEMENS_RESET				PORTD |= BIT6
#define NOT_SIEMENS_RESET			PORTD &= ~BIT6

#define SIEMENS_WRITE				PORTF |= BIT1
#define NOT_SIEMENS_WRITE			PORTF &= ~BIT1

#define SIEMENS_READ				PORTE |= BIT7
#define NOT_SIEMENS_READ				PORTE &= ~BIT7

#define SIEMENS_CHIPENABLE			PORTF |= BIT0
#define NOT_SIEMENS_CHIPENABLE		PORTF &= ~BIT0

#define SIEMENS_CHIPENABLE1			PORTF |= BIT0
#define NOT_SIEMENS_CHIPENABLE1		PORTF &= ~BIT0

#define SIEMENS_CHIPENABLE2			PORTE |= BIT3
#define NOT_SIEMENS_CHIPENABLE2		PORTE &= ~BIT3

#define SIEMENS_CHIPENABLE3			PORTD |= BIT4
#define NOT_SIEMENS_CHIPENABLE3		PORTD &= ~BIT4

#define RAM_ADDRESS_PORT			PORTC
#define DATA_PORT_MSB				PORTC
#define DATA_PORT_LSB				PORTA
#define DATA_PORT					PORTC					

extern void SIEMENS8_lcd_initialization(void);
extern void SIEMENS8_lcd_display(char *data1);
extern void SIEMENS8_lcd_display2(char *data1);
//void SIEMENS8_lcd_display3(char *data1);
extern void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
extern void wait_ms(int time);
#endif

