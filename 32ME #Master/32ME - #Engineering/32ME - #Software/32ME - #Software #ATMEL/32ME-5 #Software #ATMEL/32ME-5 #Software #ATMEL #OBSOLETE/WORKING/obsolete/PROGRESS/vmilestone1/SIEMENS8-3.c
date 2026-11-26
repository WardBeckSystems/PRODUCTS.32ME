#include "common.h"
#include "SIEMENS83.h"


void SIEMENS8_lcd_initialization(void);
void SIEMENS8_lcd_display(char *data1);
void SIEMENS8_lcd_display2(char *data1);
//void SIEMENS8_lcd_display3(char *data1);
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);

unsigned char DataSort(unsigned char jumbled_data);

/****************************************************************/
void SIEMENS8_lcd_initialization(void)
{
	 SIEMENS_RESET;		// RESET is high					  
	 
	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 //NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 //NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	 
	 NOT_SIEMENS_RESET;	// RESET is high					  
	 
	 wait(100);
	 
	 SIEMENS_RESET;		// RESET is high					  
	 
	 SIEMENS_CHIPENABLE1;		// CE is low
	 //SIEMENS_CHIPENABLE2;		// CE is low
	 //SIEMENS_CHIPENABLE3;		// CE is low
	 
	 SIEMENS_FLASH;		// FL is high					  
	 
 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 //NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 //NOT_SIEMENS_CHIPENABLE3;	// CE is high
	 					  
	 PORTG |= 0x10;		// A4 is high					  
	 PORTG &= ~0x08;	// A3 is low					  
	 
	 PORTC = 0x00;			// Control word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 SIEMENS_CHIPENABLE1;		// CE is low
	 //SIEMENS_CHIPENABLE2;		// CE is low
//	 SIEMENS_CHIPENABLE3;		// CE is low
	 
}

/****************************************************************/
/*	This is the section for the SIEMENS display subroutines  */
/****************************************************************/
void SIEMENS8_lcd_display(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE1;		// CE is low					  

}
/*********************************************************/
void SIEMENS8_lcd_display2(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE2;		// CE is low					  

}
/*********************************************************
void SIEMENS8_lcd_display3(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE3;		// CE is low					  

}	 
/***************************************************************/
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
{
 	 data = DataSort(data);
	 //PORTG = address_counter | DISPLAY_MASK; //RAM address
	 RAM_ADDRESS_PORT = address_counter | DISPLAY_MASK; // RAM ADDRESS
	 	 
	 DATA_PORT = data;		// DATA word
	 //DATA_PORT_LSB = DATA_PORT_LSB | (data & 0x1F);		// DATA word
	 //DATA_PORT_MSB = DATA_PORT_MSB | (data & 0xE0);
	 
 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  
	 
}
/***************************************************************/
unsigned char DataSort(unsigned char jumbled_data)
{
 unsigned char sorted_data = 0;
 
 sorted_data = jumbled_data & 0x5F;
 
 if ((jumbled_data & BIT7) != 0)
 	sorted_data |= BIT5;
 if ((jumbled_data & BIT5) != 0)
 	sorted_data |= BIT7;

 return sorted_data;
}
/***************************************************************
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
{
 SIEMENS_RESET;			// RESET HIGH
 SIEMENS_FLASH;			// FLASH HIGH
 NOT_SIEMENS_CHIPENABLE; // CE is low
 
 PORTG = 0x00;		    // A4=0, A3=0					  
 
 PORTC = udc_number;	// SELECT UDC-X
 
 NOT_SIEMENS_WRITE;		// WR is low					  
 NOP();
 SIEMENS_WRITE;			// WR is high					  

 SIEMENS_CHIPENABLE;	// CE is high
 
 SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
}
/*****************************************************************
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
{
 unsigned char i = 0;
 
 while (i < 7){
 	   SIEMENS_RESET;			// RESET HIGH
 	   SIEMENS_FLASH;			// FLASH HIGH
 	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
 
 	   PORTG = 0x08 + i;		   // A4=0, A3=1
	   
 	   PORTC = udc_row_data;	   // SELECT UDC-1
 
 	   NOT_SIEMENS_WRITE;		   // WR is low					  
 	   NOP();
 	   SIEMENS_WRITE;			   // WR is high					  

 	   SIEMENS_CHIPENABLE;		   // CE is high
	   i++;
	   }
}

/*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/

