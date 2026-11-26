	.module cs84xx.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
_lock_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
	.dbsym e lock_status _lock_status c
_lock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
	.dbsym e lock_counter _lock_counter i
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 33
; //#include <ioCAN128v.h>
; //#include <macros.h>
; #include "common.h"
; //#include "cs84xx.h"
; 
; 
; unsigned char Aformat, Astatus, Adata, lock_status=0;
; unsigned int lock_counter=0;
; 
; void init_CS8416(void);
; void CS8416_write_ALL(unsigned char address, unsigned char data);
; void CS8416_write1(unsigned char address, unsigned char data);
; void CS8416_write2(unsigned char address, unsigned char data);
; void CS8416_write3(unsigned char address, unsigned char data);
; void CS8416_write4(unsigned char address, unsigned char data);
; void CS8416_write5(unsigned char address, unsigned char data);
; void CS8416_write_data(unsigned char data_out);
; unsigned char CS8416_read_data(void);
; unsigned char CS8416_read1(unsigned char address);
; unsigned char CS8416_read2(unsigned char address);
; unsigned char CS8416_read3(unsigned char address);
; unsigned char CS8416_read4(unsigned char address);
; unsigned char CS8416_read5(unsigned char address);
; unsigned char CS8416_READ_LOCK_ALL(void);
; void RESET_CS8416(void);
; 
; /****************************************************/
; //  CS8416 SUBROUTINES
; /****************************************************/
; /*****************************************************************/
; // call this routine to initialise the audio receiver
; void init_CS8416(void)
; {
	.dbline 34
;  CS8416_RS1_LOW;		  // place the CS8416 into reset
	lds R24,101
	andi R24,239
	sts 101,R24
	.dbline 39
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_LOW;		  // place the CS8416 into reset
; #endif
;  
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 40
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 41
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 42
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 43
;  wait(3000);
	ldi R16,3000
	ldi R17,11
	xcall _wait
	.dbline 45
;  
;  CS8416_RS1_HIGH;		  // take CS8416 out of reset
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 50
; #ifdef AES2_AVAILABLE
;  CS8416_RS2_HIGH;		  // take CS8416 out of reset
; #endif
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 51
;  CS8416_write_ALL(0x01,0x04); // send to address 1
	ldi R18,4
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 52
;  CS8416_write_ALL(0x02,0x0B); // send to address 2
	ldi R18,11
	ldi R16,2
	xcall _CS8416_write_ALL
	.dbline 53
;  CS8416_write_ALL(0x03,0xBB); // send to address 3 - GPO2/1 AES PASS THROUGHS
	ldi R18,187
	ldi R16,3
	xcall _CS8416_write_ALL
	.dbline 54
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 55
;  CS8416_write_ALL(0x05,0xB0); // send to address 5 - Master Mode - aes output
	ldi R18,176
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 58
;  //CS8416_write_ALL(0x05,0x85); // send to address 5 - Master Mode - I2S output
;  //CS8416_write_ALL(0x05,0x05); // send to address 5 - Slave Mode - I2S output
;  CS8416_write_ALL(0x06,0x10); // send to address 6
	ldi R18,16
	ldi R16,6
	xcall _CS8416_write_ALL
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_write_ALL _CS8416_write_ALL fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write_ALL::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 63
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 66
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 71
;  #ifdef AES2_AVAILABLE
;  CS8416_CS2_LOW;		  //CS LOW
;  #endif
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 72
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 73
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 74
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 76
; 
;  CS8416_CS1_HIGH;			// CS HIGH
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write1 _CS8416_write1 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write1::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 85
;  #ifdef AES2_AVAILABLE
;  CS8416_CS2_HIGH;			// CS HIGH
;  #endif
;  
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 88
;  unsigned char header;
;  
;  CS8416_CS1_LOW;		  //CS LOW
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 89
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 90
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 91
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 92
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 93
;  CS8416_CS1_HIGH;			// CS HIGH
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write_data _CS8416_write_data fV
;              i -> R20
;       data_out -> R16
	.even
_CS8416_write_data::
	st -y,R20
	.dbline -1
	.dbline 159
; }
; #ifdef AES2_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS2_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS2_HIGH;		  //CS HIGH
;  
; }
; #endif
; #ifdef AES3_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS3_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS3_HIGH;		  //CS HIGH
; }
; #endif
; #ifdef AES4_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS4_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS4_HIGH;		  //CS LOW
; }
; #endif
; #ifdef AES5_AVAILABLE
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
;  unsigned char header;
;  
;  CS8416_CS5_LOW;		  //CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_write_data(data);
;  CS8416_CS5_HIGH;		  //CS HIGH
; }
; #endif
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 162
;  unsigned char i;
;  
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x12,1
	.dbline 163
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L8
L5:
	.dbline 164
;  {
	.dbline 165
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L9
X0:
	.dbline 166
; 	 CS8416_DATA_LOW;		   // SEND 0 FOR DATA
	cbi 0x12,2
	xjmp L10
L9:
	.dbline 168
;   else
; 	 CS8416_DATA_HIGH;		   // SEND 1 FOR DATA
	sbi 0x12,2
L10:
	.dbline 170
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 172
; 
;   CS8416_CLK_HIGH;			// CLOCK HIGH
	sbi 0x12,1
	.dbline 173
;   CS8416_CLK_LOW;		    // CLOCK LOW
	cbi 0x12,1
	.dbline 174
;  }
L6:
	.dbline 163
	inc R20
L8:
	.dbline 163
	cpi R20,8
	brlo L5
X1:
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r i 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e CS8416_read1 _CS8416_read1 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read1::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 179
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 183
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS1_LOW;		  // CS LOW
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 184
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 185
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 186
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 187
;  CS8416_CS1_HIGH;		  // CS HIGH
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 189
;  
;  CS8416_CS1_LOW;		// CS LOW
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 190
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 191
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 192
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 193
;  CS8416_CS1_HIGH;		  // CS HIGH
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 195
;  
;  return data;
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read_data _CS8416_read_data fc
;              i -> R18
;        data_in -> R16
	.even
_CS8416_read_data::
	.dbline -1
	.dbline 292
; }
; #ifdef AES2_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  CS8416_CS2_LOW;		// CS LOW
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  CS8416_CS2_HIGH;		// CS HIGH
;  
;  CS8416_CS2_LOW;		// CS LOW
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  CS8416_CS2_HIGH;		// CS HIGH
;   
;  return data;
; }
; #endif
; #ifdef AES3_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTA |= 0x40;		 	// CS high
;  
;  PORTA &= ~0x40;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTA |= 0x40;		 	// CS high
;  
;  return data;
; }
; #endif
; #ifdef AES4_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTA |= 0x80;		 	// CS high
;  
;  PORTA &= ~0x80;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTA |= 0x80;		 	// CS high
;  
;  return data;
; }
; #endif
; #ifdef AES5_AVAILABLE
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
;  header = 0x20;	 	  	// this 0010 000(0) for write
;  CS8416_write_data(header);	
;  CS8416_write_data(address);
;  PORTD |= 0x80;		 	// CS high
;  
;  PORTD &= ~0x80;	 	  // CS low 
;  header = 0x21;		 	// this 0010 000(1) for read
;  CS8416_write_data(header);
;  data = CS8416_read_data();
;  PORTD |= 0x80;		 	// CS high
;  
;  return data;
; }
; #endif
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 295
;  unsigned char i,data_in;
; 
;  CS8416_CLK_LOW;		  // HAVE CLOCK LOW
	cbi 0x12,1
	.dbline 296
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 298
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L16
L13:
	.dbline 299
;  {
	.dbline 301
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 303
; 
;   if ((CS8416_READ_DATA) == 0)
	sbic 0x10,0
	rjmp L17
X2:
	.dbline 304
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L18
L17:
	.dbline 306
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L18:
	.dbline 308
;   
;   CS8416_CLK_HIGH;	// CLOCK HIGH
	sbi 0x12,1
	.dbline 309
;   CS8416_CLK_LOW;	// CLOCK LOW
	cbi 0x12,1
	.dbline 310
;  }
L14:
	.dbline 298
	inc R18
L16:
	.dbline 298
	cpi R18,8
	brlo L13
X3:
	.dbline 311
;  return data_in;
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;              i -> R10
;         status -> R20
	.even
_CS8416_READ_LOCK_ALL::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 315
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 316
;  unsigned char status=0;
	clr R20
	.dbline 317
;  unsigned char i=0;
	.dbline 319
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 320
;  if (i == 0)
	tst R16
	brne L20
X4:
	.dbline 321
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L21
L20:
	.dbline 323
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L21:
	.dbline 351
; 
; #ifdef AES2_AVAILABLE
;  i = CS8416_read2(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x02;				// signal is locked
;  else
;  	status |= 0x02;					// signal is not locked
; #endif
; 	
; /* i = CS8416_read3(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x04;				// signal is locked
;  else
;  	status |= 0x04;					// signal is not locked
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x08;				// signal is locked
;  else
;  	status |= 0x08;					// signal is not locked
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
;  if (i == 0)
;  	status &= ~0x10;				// signal is locked
;  else
;  	status |= 0x10;					// signal is not locked*/
;  
;  return status;
	mov R16,R20
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r status 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.c
_Adata::
	.blkb 1
	.dbsym e Adata _Adata c
_Astatus::
	.blkb 1
	.dbsym e Astatus _Astatus c
_Aformat::
	.blkb 1
	.dbsym e Aformat _Aformat c
; }
; /*****************************************************************
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
;  unsigned char status=0;
;  unsigned char i=0;
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x01;					// signal is not PCM audio
;  else
;  	status &= ~0x01;				// signal is PCM audio
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x02;					// signal is not PCM audio
;  else
;  	status &= ~0x02;				// signal is PCM audio
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;  	status |= 0x04;					// signal is not PCM audio
;  else
;  	status &= ~0x04;				// signal is PCM audio
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
;  if ((i & PCM_MASK) == 0)
;   	status |= 0x08;					// signal is not PCM audio
;  else
;  	status &= ~0x08;				// signal is PCM audio
; 
;  return status;
; }
; /*****************************************************************
; void RESET_CS8416(void)
; {
;  if ((Astatus == 0) && lock_status != LOCKED){ 
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
; 	   lock_counter++;			  // increment counter
; 	}
;  
;  else if ((Astatus == 0) && lock_status == LOCKED){ 
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
; 	}
;  
;  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	
; 	wait(500);
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
;  	//CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	//PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
;  	wait(500);
; 	lock_status = LOCKED;	  	 //system is locked
; 	lock_counter = 0;	  		 //restart counter
; 	//PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
; 
; 	//reset METADATA buffer
; 	//frame_sync = NO;	 
; 	//buffer_full = NO;	 
;  	}
; 
;   else { 
;   	//system is locked and was already locked
;   	//PORTE |= 0x10;		  		// take CS8416 out of reset
; 	lock_status = LOCKED;	  	// system is locked
; 	lock_counter = 0;	  		//restart counter
; 	}	
; }
; */
