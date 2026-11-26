#include "SPIAt128.h"

/*******************************************************************/
//SPI initialisation
// clock rate: 1228799hz
void spi_init(void)
{
 SPCR = 0xCC; //setup SPI
 SPSR = 0x00; //setup SPI
}
/*****************************************************************/
void SPI_control(void)
{
 if (buffer_count >= SPI_BUFFER_CONSTANT){
 	SPI_disable1();
	}
 else if (loop_counter == LOOP_CONSTANT){
	SPI_enable1();
	}
 else
  	loop_counter++;
	
}

	
void SPI_disable1(void)
{
 SPCR &= ~0x80;		  // disable the SPI interrupt
 buffer_full = NO;
 loop_counter = 0;
 buffer_count = 0;
}

void SPI_enable1(void)
{
 SPCR |= 0x80;		 // enable the SPI interrupt
 buffer_full = NO;
 loop_counter = 0;
}

	
void SPI_disable(void)
{
 SPCR &= ~0x80;		  // disable the SPI interrupt
 buffer_full = NO;
 //loop_counter = 0;
 //buffer_count = 0;
}

void SPI_enable(void)
{
 SPCR |= 0x80;		 // enable the SPI interrupt
 buffer_full = NO;
 //loop_counter = 0;
}
/*****************************************************************/
#pragma interrupt_handler spi_stc_isr:18
void spi_stc_isr(void)
{
 
 //byte in SPDR has been sent/received

 if (frame_sync == NO){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = SPDR;						//move the new byte to the LSByte
	
	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   receive_in = 0;					   //reset index
	   }
	 }   
 
 else if (frame_sync == YES){
 	if (receive_in < 134){
	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	   receive_in++;				  			//increment index
	   }
	else{
	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	   frame_sync = NO;		  					//look for next frame sync
	   buffer_full = YES;						//buffer is full, allow for translation
	   }
	}

}

