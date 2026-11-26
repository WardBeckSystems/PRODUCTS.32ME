#ifndef __SIEMENS83_H
#define __SIEMENS83_H

#define DISPLAY_MASK		 0xF8

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

#define SIEMENS_FLASH				PORTD |= BIT7
#define SIEMENS_RESET				PORTD |= BIT6
#define SIEMENS_WRITE				PORTE |= BIT6
#define SIEMENS_READ				PORTE |= BIT7
#define NOT_SIEMENS_WRITE			PORTE &= ~BIT6
#define NOT_SIEMENS_RESET			PORTD &= ~BIT6
#define NOT_SIEMENS_FLASH			PORTD &= ~BIT7

#define SIEMENS_CHIPENABLE1			PORTE |= BIT5
#define NOT_SIEMENS_CHIPENABLE1		PORTE &= ~BIT5

#define SIEMENS_CHIPENABLE2			PORTE |= BIT4
#define NOT_SIEMENS_CHIPENABLE2		PORTE &= ~BIT4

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

#endif

