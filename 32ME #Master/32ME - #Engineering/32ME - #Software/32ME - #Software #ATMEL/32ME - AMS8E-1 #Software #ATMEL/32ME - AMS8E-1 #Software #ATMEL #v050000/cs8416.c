#include "cs8416.h"

void init_CS8416(void)
{
 PORTG |= 0x04;		  // take CS8416 out of reset
 
 CS8416_write_ALL(0x00,0x00); // send to address 0
 CS8416_write_ALL(0x01,0x14); // send to address 1
 CS8416_write_ALL(0x04,0x80); // send to address 4
 CS8416_write_ALL(0x05,0x85); // send to address 5
 CS8416_write_ALL(0x06,0x10); // send to address 6
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write_ALL(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 // DEC 14 2012PORTA &= ~0xF0;	 	  // CS low 
 PORTD &= ~0x80;	 	  // CS low 
 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);

//DEC 14 2012 PORTA |= 0xF0;		 	// CS high
 PORTD |= 0x80;		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write1(unsigned char address, unsigned char data)
{
 /*unsigned char header;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x10;*/		 	// CS high
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write2(unsigned char address, unsigned char data)
{
 /*unsigned char header;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x20;		 	// CS high*/
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write3(unsigned char address, unsigned char data)
{
/* unsigned char header;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x40;		 	// CS high*/
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write4(unsigned char address, unsigned char data)
{
 /*unsigned char header;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x80;		 	// CS high*/
}
/*****************************************************************/
// call this routine to write to the audio reciever
void CS8416_write5(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTD |= 0x80;		 	// CS high
}
/*****************************************************************/
// call this routine to write data  
void CS8416_write_data(unsigned char data_out)
{
 unsigned char i;
 
 PORTD &= ~0x02;		  // have clock low
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
  	 PORTD &= ~0x01;	  	   // send 0 for data
  else
  	 PORTD |= 0x01;	   		   // send 1 for data
  
  data_out = data_out << 1;	 // left shift 1 place

  PORTD |= 0x02;  	  	 	 // clock high
  PORTD &= ~0x02; 		 	// clock low
 }
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read1(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x10;		 	// CS high
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x10;		 	// CS high
 
 return data;
}
/******************************************************************/
 // call this routine to read the audio reciever
unsigned char CS8416_read2(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x20;		 	// CS high
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x20;		 	// CS high
 
 return data;
}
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
/*****************************************************************/
// call this routine to write data  
unsigned char CS8416_read_data(void)
{
 unsigned char i,data_in;

 PORTD &= ~0x02;		  // have clock low
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  data_in = data_in << 1;	 // left shift 1 place

  if ((PIND & 0x40) == 0) 
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  PORTD |= 0x02;  // clock high
  PORTD &= ~0x02; // clock low
 }
 return data_in;
}
/*****************************************************************/
void RESET_CS8416(void)
{
 if ((mode == MODE2) && (multi_mode_active == YES)){
  if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	pAstatus_mode2 = Astatus_mode2;   
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	pAstatus_mode2 = Astatus_mode2;   
	}
 
 else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	pAstatus_mode2 = 0;   
	multi_mode_no_lock = NO;
	
	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else{ 
  	if (pAstatus_mode2 != Astatus_mode2){
	   if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	   	  NOP();
	   else
	   	   multi_mode_no_lock = YES;
	   }
	else if (multi_reset == YES){
		 multi_mode_no_lock = YES;
		 multi_reset = NO;
		 }
	else if (multi_mode_no_lock == YES){
		 if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	   	 	lock_counter++;	  		//restart counter
		 }	
	else{
		lock_status = LOCKED;	  	// system is locked
		lock_counter = 0;	  		//restart counter
		}
	pAstatus_mode2 = Astatus_mode2;   
	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	}	
  
  }
 else if (mode != MODE2){
  //multi_reset = NO;
  if ((Astatus == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	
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
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

   else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
   }
 else{
  //multi_reset = NO;
  if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
 else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else{ 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
  }
}
/*****************************************************************/
void RESET_CS8416_REF(void)
{
 if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
    //system is not locked and was previously not locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   ref_lock_counter++;			  // increment counter
	}
 
 else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
    //system is not locked and was previously locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
 	}
 
 else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
 	//system is locked and was previously not locked
    //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//wait_ms(500);
	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	ref_lock_status = LOCKED;	 // system is locked
	ref_lock_counter = 0;	  	 // restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	ref_lock_status = LOCKED;	  	// system is locked
	ref_lock_counter = 0;	  		//restart counter
	}	
}
/*****************************************************************/
unsigned char CS8416_READ_LOCK_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 //DEC 14 2012i = CS8416_read1(0x0C);	   		// read the lock bit
 //if (i == 0)
 //	status &= ~0x01;				// signal is locked
 //else
 	status |= 0x01;					// signal is not locked

 //i = CS8416_read2(0x0C);	   		// read the lock bit
 //if (i == 0)
 //	status &= ~0x02;				// signal is locked
 //else
 	status |= 0x02;					// signal is not locked
	
 //i = CS8416_read3(0x0C);	   		// read the lock bit
 //if (i == 0)
 //	status &= ~0x04;				// signal is locked
 //else
 	status |= 0x04;					// signal is not locked
	
 //i = CS8416_read4(0x0C);	   		// read the lock bit
 //if (i == 0)
 //	status &= ~0x08;				// signal is locked
 //else
 	status |= 0x08;					// signal is not locked
	
 i = CS8416_read5(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x10;				// signal is locked
 else
 	status |= 0x10;					// signal is not locked
 
 return status;
}
/*****************************************************************/
unsigned char CS8416_READ_AUDIO_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 //i = CS8416_read1(0x0B);	   		// read the pcm bit
 //if ((i & PCM_MASK) == 0)
 	status |= 0x01;					// signal is not PCM audio
 //else
 //	status &= ~0x01;				// signal is PCM audio

 //i = CS8416_read2(0x0B);	   		// read the pcm bit
 //if ((i & PCM_MASK) == 0)
 	status |= 0x02;					// signal is not PCM audio
 //else
 //	status &= ~0x02;				// signal is PCM audio
	
 //i = CS8416_read3(0x0B);	   		// read the pcm bit
 //if ((i & PCM_MASK) == 0)
 	status |= 0x04;					// signal is not PCM audio
 //else
 //	status &= ~0x04;				// signal is PCM audio
	
 //i = CS8416_read4(0x0B);	   		// read the pcm bit
 //if ((i & PCM_MASK) == 0)
  	status |= 0x08;					// signal is not PCM audio
 //else
 //	status &= ~0x08;				// signal is PCM audio

/* i = CS8416_read5(0x0B);	   		// read the pcm bit
 if ((i & IEC61937_MASK) != 0)
  	status |= 0x10;					// signal is not PCM audio
 else
 	status &= ~0x10;				// signal is PCM audio
	*/	
 return status;
}