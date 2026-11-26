//#include <ioCAN128v.h>
//#include <macros.h>
#include "common.h"
//#include "cs84xx.h"


unsigned char Aformat, Astatus, Adata, lock_status=0;
unsigned int lock_counter=0;

void init_CS8416(void);
void CS8416_write_ALL(unsigned char address, unsigned char data);
void CS8416_write1(unsigned char address, unsigned char data);
void CS8416_write2(unsigned char address, unsigned char data);
void CS8416_write3(unsigned char address, unsigned char data);
void CS8416_write4(unsigned char address, unsigned char data);
void CS8416_write5(unsigned char address, unsigned char data);
void CS8416_write_data(unsigned char data_out);
unsigned char CS8416_read_data(void);
unsigned char CS8416_read1(unsigned char address);
unsigned char CS8416_read2(unsigned char address);
unsigned char CS8416_read3(unsigned char address);
unsigned char CS8416_read4(unsigned char address);
unsigned char CS8416_read5(unsigned char address);
unsigned char CS8416_READ_LOCK_ALL(void);
void RESET_CS8416(void);

/****************************************************/
//  CS8416 SUBROUTINES
/****************************************************/
/*****************************************************************/
// call this routine to initialise the audio receiver
void init_CS8416(void)
{
 CS8416_RS1_LOW;		  // place the CS8416 into reset
#ifdef AES2_AVAILABLE
 CS8416_RS2_LOW;		  // place the CS8416 into reset
#endif
 
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 wait(3000);
 
 CS8416_RS1_HIGH;		  // take CS8416 out of reset
#ifdef AES2_AVAILABLE
 CS8416_RS2_HIGH;		  // take CS8416 out of reset
#endif
 
 CS8416_write_ALL(0x00,0x00); // send to address 0
 CS8416_write_ALL(0x01,0x04); // send to address 1
 CS8416_write_ALL(0x02,0x0B); // send to address 2
 CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
 CS8416_write_ALL(0x04,0x80); // send to address 4
 CS8416_write_ALL(0x05,0xB0); // send to address 5 - Master Mode - aes output
 //CS8416_write_ALL(0x05,0x85); // send to address 5 - Master Mode - I2S output
 //CS8416_write_ALL(0x05,0x05); // send to address 5 - Slave Mode - I2S output
 CS8416_write_ALL(0x06,0x10); // send to address 6
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write_ALL(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS1_LOW;		  //CS LOW
 #ifdef AES2_AVAILABLE
 CS8416_CS2_LOW;		  //CS LOW
 #endif
 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);

 CS8416_CS1_HIGH;			// CS HIGH
 #ifdef AES2_AVAILABLE
 CS8416_CS2_HIGH;			// CS HIGH
 #endif
 
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write1(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS1_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS1_HIGH;			// CS HIGH
}
#ifdef AES2_AVAILABLE
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write2(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS2_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS2_HIGH;		  //CS HIGH
 
}
#endif
#ifdef AES3_AVAILABLE
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write3(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS3_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS3_HIGH;		  //CS HIGH
}
#endif
#ifdef AES4_AVAILABLE
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write4(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS4_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS4_HIGH;		  //CS LOW
}
#endif
#ifdef AES5_AVAILABLE
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write5(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 CS8416_CS5_LOW;		  //CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 CS8416_CS5_HIGH;		  //CS HIGH
}
#endif
/*****************************************************************/
// call this routine to write data  
void CS8416_write_data(unsigned char data_out)
{
 unsigned char i;
 
 CS8416_CLK_LOW;		  // HAVE CLOCK LOW
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
  else
	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
  
  data_out = data_out << 1;	 // left shift 1 place

  CS8416_CLK_HIGH;			// CLOCK HIGH
  CS8416_CLK_LOW;		    // CLOCK LOW
 }
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read1(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 CS8416_CS1_LOW;		  // CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_CS1_HIGH;		  // CS HIGH
 
 CS8416_CS1_LOW;		// CS LOW
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 CS8416_CS1_HIGH;		  // CS HIGH
 
 return data;
}
#ifdef AES2_AVAILABLE
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read2(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 CS8416_CS2_LOW;		// CS LOW
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_CS2_HIGH;		// CS HIGH
 
 CS8416_CS2_LOW;		// CS LOW
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 CS8416_CS2_HIGH;		// CS HIGH
  
 return data;
}
#endif
#ifdef AES3_AVAILABLE
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read3(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x40;		 	// CS high
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x40;		 	// CS high
 
 return data;
}
#endif
#ifdef AES4_AVAILABLE
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read4(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x80;		 	// CS high
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x80;		 	// CS high
 
 return data;
}
#endif
#ifdef AES5_AVAILABLE
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read5(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTD |= 0x80;		 	// CS high
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTD |= 0x80;		 	// CS high
 
 return data;
}
#endif
/*****************************************************************/
// call this routine to write data  
unsigned char CS8416_read_data(void)
{
 unsigned char i,data_in;

 CS8416_CLK_LOW;		  // HAVE CLOCK LOW
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  data_in = data_in << 1;	 // left shift 1 place

  if ((CS8416_READ_DATA) == 0)
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  CS8416_CLK_HIGH;	// CLOCK HIGH
  CS8416_CLK_LOW;	// CLOCK LOW
 }
 return data_in;
}
/*****************************************************************/
unsigned char CS8416_READ_LOCK_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x01;				// signal is locked
 else
 	status |= 0x01;					// signal is not locked

#ifdef AES2_AVAILABLE
 i = CS8416_read2(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x02;				// signal is locked
 else
 	status |= 0x02;					// signal is not locked
#endif
	
/* i = CS8416_read3(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x04;				// signal is locked
 else
 	status |= 0x04;					// signal is not locked
	
 i = CS8416_read4(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x08;				// signal is locked
 else
 	status |= 0x08;					// signal is not locked
	
 i = CS8416_read5(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x10;				// signal is locked
 else
 	status |= 0x10;					// signal is not locked*/
 
 return status;
}
/*****************************************************************
unsigned char CS8416_READ_AUDIO_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x01;					// signal is not PCM audio
 else
 	status &= ~0x01;				// signal is PCM audio

 i = CS8416_read2(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x02;					// signal is not PCM audio
 else
 	status &= ~0x02;				// signal is PCM audio
	
 i = CS8416_read3(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x04;					// signal is not PCM audio
 else
 	status &= ~0x04;				// signal is PCM audio
	
 i = CS8416_read4(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
  	status |= 0x08;					// signal is not PCM audio
 else
 	status &= ~0x08;				// signal is PCM audio

 return status;
}
/*****************************************************************
void RESET_CS8416(void)
{
 if ((Astatus == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
 else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	//frame_sync = NO;	 
	//buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	//PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
}
*/