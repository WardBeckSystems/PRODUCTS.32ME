#ifndef __SIEMENS83_H
#define __SIEMENS83_H

#define DISPLAY_MASK		 0xF8

#define SIEMENS_FLASH				PORTD |= 0x80
#define SIEMENS_RESET				PORTD |= 0x40
#define SIEMENS_WRITE				PORTE |= 0x40
#define SIEMENS_CHIPENABLE			PORTE |= 0x20
#define SIEMENS_READ				PORTE |= 0x80
#define NOT_SIEMENS_WRITE			PORTE &= ~0x40
#define NOT_SIEMENS_RESET			PORTD &= ~0x40
#define NOT_SIEMENS_FLASH			PORTD &= ~0x80
#define NOT_SIEMENS_CHIPENABLE		PORTE &= ~0x20

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

void SIEMENS8_lcd_initialization(void);
void SIEMENS8_lcd_display(char *data1);
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);

#endif
