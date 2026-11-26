	.module cs8416.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\cs8416.c
	.dbfunc e init_CS8416 _init_CS8416 fV
	.even
_init_CS8416::
	.dbline -1
	.dbline 4
; #include "cs8416.h"
; 
; void init_CS8416(void)
; {
	.dbline 5
;  PORTG |= 0x04;		  // take CS8416 out of reset
	lds R24,101
	ori R24,4
	sts 101,R24
	.dbline 7
;  
;  CS8416_write_ALL(0x00,0x00); // send to address 0
	clr R18
	clr R16
	xcall _CS8416_write_ALL
	.dbline 8
;  CS8416_write_ALL(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R16,1
	xcall _CS8416_write_ALL
	.dbline 9
;  CS8416_write_ALL(0x04,0x80); // send to address 4
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write_ALL
	.dbline 10
;  CS8416_write_ALL(0x05,0x85); // send to address 5
	ldi R18,133
	ldi R16,5
	xcall _CS8416_write_ALL
	.dbline 11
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
	.dbline 16
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write_ALL(unsigned char address, unsigned char data)
; {
	.dbline 19
;  unsigned char header;
;  
;  PORTA &= ~0xF0;	 	  // CS low 
	in R24,0x1b
	andi R24,15
	out 0x1b,R24
	.dbline 20
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 22
;  
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 23
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 24
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 25
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 27
; 
;  PORTA |= 0xF0;		 	// CS high
	in R24,0x1b
	ori R24,240
	out 0x1b,R24
	.dbline 28
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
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
	.dbline 33
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write1(unsigned char address, unsigned char data)
; {
	.dbline 36
;  unsigned char header;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 37
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 38
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 39
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 40
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 41
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline -2
L3:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write2 _CS8416_write2 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write2::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 46
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write2(unsigned char address, unsigned char data)
; {
	.dbline 49
;  unsigned char header;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 50
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 51
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 52
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 53
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 54
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline -2
L4:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write3 _CS8416_write3 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write3::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 59
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write3(unsigned char address, unsigned char data)
; {
	.dbline 62
;  unsigned char header;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 63
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 64
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 65
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 66
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 67
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline -2
L5:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write4 _CS8416_write4 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write4::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 72
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write4(unsigned char address, unsigned char data)
; {
	.dbline 75
;  unsigned char header;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 76
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 77
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 78
;  CS8416_write_data(address);
	mov R16,R12
	xcall _CS8416_write_data
	.dbline 79
;  CS8416_write_data(data);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 80
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r header 20 c
	.dbsym r data 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e CS8416_write5 _CS8416_write5 fV
;         header -> R20
;           data -> R10
;        address -> R12
	.even
_CS8416_write5::
	xcall push_xgset303C
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 85
; }
; /*****************************************************************/
; // call this routine to write to the audio reciever
; void CS8416_write5(unsigned char address, unsigned char data)
; {
	.dbline 88
;  unsigned char header;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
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
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline -2
L7:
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
	.dbline 98
; }
; /*****************************************************************/
; // call this routine to write data  
; void CS8416_write_data(unsigned char data_out)
; {
	.dbline 101
;  unsigned char i;
;  
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 102
;  for (i=0;i<BIT_COUNTER;i++)
	clr R20
	xjmp L12
L9:
	.dbline 103
;  {
	.dbline 104
;   if ((data_out & 0x80) == 0) 
	sbrc R16,7
	rjmp L13
X0:
	.dbline 105
;   	 PORTD &= ~0x01;	  	   // send 0 for data
	cbi 0x12,0
	xjmp L14
L13:
	.dbline 107
;   else
;   	 PORTD |= 0x01;	   		   // send 1 for data
	sbi 0x12,0
L14:
	.dbline 109
;   
;   data_out = data_out << 1;	 // left shift 1 place
	lsl R16
	.dbline 111
; 
;   PORTD |= 0x02;  	  	 	 // clock high
	sbi 0x12,1
	.dbline 112
;   PORTD &= ~0x02; 		 	// clock low
	cbi 0x12,1
	.dbline 113
;  }
L10:
	.dbline 102
	inc R20
L12:
	.dbline 102
	cpi R20,8
	brlo L9
X1:
	.dbline -2
L8:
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
	.dbline 118
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read1(unsigned char address)
; {
	.dbline 122
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 123
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 124
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 125
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 126
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 128
;  
;  PORTA &= ~0x10;	 	  // CS low 
	cbi 0x1b,4
	.dbline 129
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 130
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 131
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 132
;  PORTA |= 0x10;		 	// CS high
	sbi 0x1b,4
	.dbline 134
;  
;  return data;
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read2 _CS8416_read2 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read2::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 139
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read2(unsigned char address)
; {
	.dbline 143
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 144
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 145
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 146
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 147
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 149
;  
;  PORTA &= ~0x20;	 	  // CS low 
	cbi 0x1b,5
	.dbline 150
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 151
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 152
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 153
;  PORTA |= 0x20;		 	// CS high
	sbi 0x1b,5
	.dbline 155
;  
;  return data;
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read3 _CS8416_read3 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read3::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 160
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read3(unsigned char address)
; {
	.dbline 164
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 165
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 166
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 167
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 168
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 170
;  
;  PORTA &= ~0x40;	 	  // CS low 
	cbi 0x1b,6
	.dbline 171
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 172
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 173
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 174
;  PORTA |= 0x40;		 	// CS high
	sbi 0x1b,6
	.dbline 176
;  
;  return data;
	.dbline -2
L17:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read4 _CS8416_read4 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read4::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 181
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read4(unsigned char address)
; {
	.dbline 185
;  unsigned char header;
;  unsigned char data;
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 186
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 187
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 188
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 189
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 191
;  
;  PORTA &= ~0x80;	 	  // CS low 
	cbi 0x1b,7
	.dbline 192
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 193
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 194
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 195
;  PORTA |= 0x80;		 	// CS high
	sbi 0x1b,7
	.dbline 197
;  
;  return data;
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r header 20 c
	.dbsym r address 10 c
	.dbend
	.dbfunc e CS8416_read5 _CS8416_read5 fc
;           data -> R10
;         header -> R20
;        address -> R10
	.even
_CS8416_read5::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 202
; }
; /******************************************************************/
;  // call this routine to read the audio reciever
; unsigned char CS8416_read5(unsigned char address)
; {
	.dbline 206
;  unsigned char header;
;  unsigned char data;
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 207
;  header = 0x20;	 	  	// this 0010 000(0) for write
	ldi R20,32
	.dbline 208
;  CS8416_write_data(header);	
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 209
;  CS8416_write_data(address);
	mov R16,R10
	xcall _CS8416_write_data
	.dbline 210
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 212
;  
;  PORTD &= ~0x80;	 	  // CS low 
	cbi 0x12,7
	.dbline 213
;  header = 0x21;		 	// this 0010 000(1) for read
	ldi R20,33
	.dbline 214
;  CS8416_write_data(header);
	mov R16,R20
	xcall _CS8416_write_data
	.dbline 215
;  data = CS8416_read_data();
	xcall _CS8416_read_data
	mov R10,R16
	.dbline 216
;  PORTD |= 0x80;		 	// CS high
	sbi 0x12,7
	.dbline 218
;  
;  return data;
	.dbline -2
L19:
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
	.dbline 223
; }
; /*****************************************************************/
; // call this routine to write data  
; unsigned char CS8416_read_data(void)
; {
	.dbline 226
;  unsigned char i,data_in;
; 
;  PORTD &= ~0x02;		  // have clock low
	cbi 0x12,1
	.dbline 227
;  data_in = 0;			  // reset the data register
	clr R16
	.dbline 229
;  
;  for (i=0;i<BIT_COUNTER;i++)
	clr R18
	xjmp L24
L21:
	.dbline 230
;  {
	.dbline 232
;  
;   data_in = data_in << 1;	 // left shift 1 place
	lsl R16
	.dbline 234
; 
;   if ((PIND & 0x40) == 0) 
	sbic 0x10,6
	rjmp L25
X2:
	.dbline 235
;   	 data_in &= ~0x01;	  // read 0 for data
	andi R16,254
	xjmp L26
L25:
	.dbline 237
;   else
;   	 data_in |= 0x01;	  // read 1 for data
	ori R16,1
L26:
	.dbline 239
;   
;   PORTD |= 0x02;  // clock high
	sbi 0x12,1
	.dbline 240
;   PORTD &= ~0x02; // clock low
	cbi 0x12,1
	.dbline 241
;  }
L22:
	.dbline 229
	inc R18
L24:
	.dbline 229
	cpi R18,8
	brlo L21
X3:
	.dbline 242
;  return data_in;
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbsym r i 18 c
	.dbsym r data_in 16 c
	.dbend
	.dbfunc e RESET_CS8416 _RESET_CS8416 fV
	.even
_RESET_CS8416::
	.dbline -1
	.dbline 246
; }
; /*****************************************************************/
; void RESET_CS8416(void)
; {
	.dbline 247
;  if ((mode == MODE2) && (multi_mode_active == YES)){
	lds R24,_mode
	cpi R24,2
	breq X38
	xjmp L28
X38:
X4:
	lds R24,_multi_mode_active
	cpi R24,1
	breq X39
	xjmp L28
X39:
X5:
	.dbline 247
	.dbline 248
;   if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L30
X6:
	lds R24,_lock_status
	cpi R24,1
	breq L30
X7:
	.dbline 248
	.dbline 250
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 252
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 253
; 	pAstatus_mode2 = Astatus_mode2;   
	lds R2,_Astatus_mode2
	sts _pAstatus_mode2,R2
	.dbline 255
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X40
	xjmp L29
X40:
X8:
	.dbline 256
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 257
; 	}
	xjmp L29
L30:
	.dbline 259
;  
;  else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L34
X9:
	lds R24,_lock_status
	cpi R24,1
	brne L34
X10:
	.dbline 259
	.dbline 261
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 262
; 	pAstatus_mode2 = Astatus_mode2;   
	lds R2,_Astatus_mode2
	sts _pAstatus_mode2,R2
	.dbline 263
; 	}
	xjmp L29
L34:
	.dbline 265
;  
;  else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus_mode2
	tst R2
	brne X41
	xjmp L36
X41:
X11:
	lds R24,_lock_status
	cpi R24,1
	brne X42
	xjmp L36
X42:
X12:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L36
X13:
	.dbline 265
	.dbline 267
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 268
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 269
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 270
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 272
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 274
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 275
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 276
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 277
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 279
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 280
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 281
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 282
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 283
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 284
; 	pAstatus_mode2 = 0;   
	sts _pAstatus_mode2,R2
	.dbline 285
; 	multi_mode_no_lock = NO;
	sts _multi_mode_no_lock,R2
	.dbline 288
; 	
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 289
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 290
;  	}
	xjmp L29
L36:
	.dbline 292
; 
;   else{ 
	.dbline 293
;   	if (pAstatus_mode2 != Astatus_mode2){
	lds R2,_Astatus_mode2
	lds R3,_pAstatus_mode2
	cp R3,R2
	breq L38
X14:
	.dbline 293
	.dbline 294
; 	   if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	mov R24,R2
	andi R24,7
	cpi R24,7
	breq L42
X15:
	mov R24,R2
	andi R24,14
	cpi R24,14
	brne L40
X16:
L42:
	.dbline 295
; 	   	  NOP();
	nop
	xjmp L39
L40:
	.dbline 297
; 	   else
; 	   	   multi_mode_no_lock = YES;
	ldi R24,1
	sts _multi_mode_no_lock,R24
	.dbline 298
; 	   }
	xjmp L39
L38:
	.dbline 299
; 	else if (multi_reset == YES){
	lds R24,_multi_reset
	cpi R24,1
	brne L43
X17:
	.dbline 299
	.dbline 300
; 		 multi_mode_no_lock = YES;
	ldi R24,1
	sts _multi_mode_no_lock,R24
	.dbline 301
; 		 multi_reset = NO;
	clr R2
	sts _multi_reset,R2
	.dbline 302
; 		 }
	xjmp L44
L43:
	.dbline 303
; 	else if (multi_mode_no_lock == YES){
	lds R24,_multi_mode_no_lock
	cpi R24,1
	brne L45
X18:
	.dbline 303
	.dbline 304
; 		 if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	lds R2,_Astatus_mode2
	mov R24,R2
	andi R24,7
	cpi R24,7
	breq L49
X19:
	mov R24,R2
	andi R24,14
	cpi R24,14
	brne L46
X20:
L49:
	.dbline 305
; 	   	 	lock_counter++;	  		//restart counter
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 306
; 		 }	
	xjmp L46
L45:
	.dbline 307
; 	else{
	.dbline 308
; 		lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 309
; 		lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 310
; 		}
L46:
L44:
L39:
	.dbline 311
; 	pAstatus_mode2 = Astatus_mode2;   
	lds R2,_Astatus_mode2
	sts _pAstatus_mode2,R2
	.dbline 313
; 	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 314
; 	}	
	.dbline 316
;   
;   }
	xjmp L29
L28:
	.dbline 317
;  else if (mode != MODE2){
	lds R24,_mode
	cpi R24,2
	brne X43
	xjmp L50
X43:
X21:
	.dbline 317
	.dbline 319
;   //multi_reset = NO;
;   if ((Astatus == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L52
X22:
	lds R24,_lock_status
	cpi R24,1
	breq L52
X23:
	.dbline 319
	.dbline 321
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 323
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 325
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X44
	xjmp L51
X44:
X24:
	.dbline 326
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 327
; 	}
	xjmp L51
L52:
	.dbline 329
;  
;   else if ((Astatus == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus
	tst R2
	brne L56
X25:
	lds R24,_lock_status
	cpi R24,1
	brne L56
X26:
	.dbline 329
	.dbline 331
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 332
; 	}
	xjmp L51
L56:
	.dbline 334
;  
;   else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus
	tst R2
	brne X45
	xjmp L58
X45:
X27:
	lds R24,_lock_status
	cpi R24,1
	brne X46
	xjmp L58
X46:
X28:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L58
X29:
	.dbline 334
	.dbline 336
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 337
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 338
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 339
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 341
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 343
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 344
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 345
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 346
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 348
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 349
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 350
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 351
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 352
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 355
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 356
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 357
;  	}
	xjmp L51
L58:
	.dbline 359
; 
;    else { 
	.dbline 361
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 362
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 363
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 364
; 	}	
	.dbline 365
;    }
	xjmp L51
L50:
	.dbline 366
;  else{
	.dbline 368
;   //multi_reset = NO;
;   if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L60
X30:
	lds R24,_lock_status
	cpi R24,1
	breq L60
X31:
	.dbline 368
	.dbline 370
;     //system is not locked and was previously not locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 372
; 	
; 	PLEenable = YES;
	ldi R24,1
	sts _PLEenable,R24
	.dbline 374
; 	
; 	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_lock_counter
	lds R3,_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X47
	xjmp L61
X47:
X32:
	.dbline 375
; 	   lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _lock_counter+1,R25
	sts _lock_counter,R24
	.dbline 376
; 	}
	xjmp L61
L60:
	.dbline 378
;  
;  else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
	lds R2,_Astatus_mode2
	tst R2
	brne L64
X33:
	lds R24,_lock_status
	cpi R24,1
	brne L64
X34:
	.dbline 378
	.dbline 380
;     //system is not locked and was previously locked
;     lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _lock_status,R2
	.dbline 381
; 	}
	xjmp L65
L64:
	.dbline 383
;  
;  else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
	lds R2,_Astatus_mode2
	tst R2
	brne X48
	xjmp L66
X48:
X35:
	lds R24,_lock_status
	cpi R24,1
	brne X49
	xjmp L66
X49:
X36:
	lds R24,_lock_counter
	lds R25,_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L66
X37:
	.dbline 383
	.dbline 385
;  	//system is locked and was previously not locked
;     CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write1
	.dbline 386
;  	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write2
	.dbline 387
;  	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write3
	.dbline 388
;  	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
	clr R18
	ldi R16,4
	xcall _CS8416_write4
	.dbline 390
;  	
; 	wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 392
; 	
; 	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write1
	.dbline 393
;  	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write2
	.dbline 394
;  	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write3
	.dbline 395
;  	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
	ldi R18,128
	ldi R16,4
	xcall _CS8416_write4
	.dbline 397
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 398
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 399
; 	lock_status = LOCKED;	  	 //system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 400
; 	lock_counter = 0;	  		 //restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 401
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 404
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 405
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 406
;  	}
	xjmp L67
L66:
	.dbline 408
; 
;   else{ 
	.dbline 410
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 411
; 	lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _lock_status,R24
	.dbline 412
; 	lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _lock_counter+1,R3
	sts _lock_counter,R2
	.dbline 413
; 	}	
L67:
L65:
L61:
	.dbline 414
;   }
L51:
L29:
	.dbline -2
L27:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_CS8416_REF _RESET_CS8416_REF fV
	.even
_RESET_CS8416_REF::
	.dbline -1
	.dbline 418
; }
; /*****************************************************************/
; void RESET_CS8416_REF(void)
; {
	.dbline 419
;  if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L69
X50:
	lds R24,_ref_lock_status
	cpi R24,1
	breq L69
X51:
	.dbline 419
	.dbline 421
;     //system is not locked and was previously not locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 422
; 	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,75
	ldi R25,0
	lds R2,_ref_lock_counter
	lds R3,_ref_lock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh X58
	xjmp L70
X58:
X52:
	.dbline 423
; 	   ref_lock_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _ref_lock_counter+1,R25
	sts _ref_lock_counter,R24
	.dbline 424
; 	}
	xjmp L70
L69:
	.dbline 426
;  
;  else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
	lds R2,_Astatus
	sbrs R2,4
	rjmp L73
X53:
	lds R24,_ref_lock_status
	cpi R24,1
	brne L73
X54:
	.dbline 426
	.dbline 428
;     //system is not locked and was previously locked
;     ref_lock_status = NO_LOCK;	  	  // system is not locked
	clr R2
	sts _ref_lock_status,R2
	.dbline 429
;  	}
	xjmp L74
L73:
	.dbline 431
;  
;  else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
	lds R2,_Astatus
	sbrc R2,4
	rjmp L75
X55:
	lds R24,_ref_lock_status
	cpi R24,1
	breq L75
X56:
	lds R24,_ref_lock_counter
	lds R25,_ref_lock_counter+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	brlo L75
X57:
	.dbline 431
	.dbline 437
;  	//system is locked and was previously not locked
;     //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
;  	//wait_ms(500);
; 	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
;  	
; 	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
	cbi 0x3,2
	.dbline 438
;  	wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 439
; 	ref_lock_status = LOCKED;	 // system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 440
; 	ref_lock_counter = 0;	  	 // restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 441
; 	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	sbi 0x3,2
	.dbline 444
; 
; 	//reset METADATA buffer
; 	frame_sync = NO;	 
	sts _frame_sync,R2
	.dbline 445
; 	buffer_full = NO;	 
	sts _buffer_full,R2
	.dbline 446
;  	}
	xjmp L76
L75:
	.dbline 448
; 
;   else { 
	.dbline 450
;   	//system is locked and was already locked
;   	PORTE |= 0x10;		  		// take CS8416 out of reset
	sbi 0x3,4
	.dbline 451
; 	ref_lock_status = LOCKED;	  	// system is locked
	ldi R24,1
	sts _ref_lock_status,R24
	.dbline 452
; 	ref_lock_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _ref_lock_counter+1,R3
	sts _ref_lock_counter,R2
	.dbline 453
; 	}	
L76:
L74:
L70:
	.dbline -2
L68:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CS8416_READ_LOCK_ALL _CS8416_READ_LOCK_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_LOCK_ALL::
	xcall push_xgset303C
	.dbline -1
	.dbline 457
; }
; /*****************************************************************/
; unsigned char CS8416_READ_LOCK_ALL(void)
; {
	.dbline 458
;  unsigned char status=0;
	clr R20
	.dbline 459
;  unsigned char i=0;
	.dbline 461
;  
;  i = CS8416_read1(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read1
	mov R10,R16
	.dbline 462
;  if (i == 0)
	tst R16
	brne L78
X59:
	.dbline 463
;  	status &= ~0x01;				// signal is locked
	andi R20,254
	xjmp L79
L78:
	.dbline 465
;  else
;  	status |= 0x01;					// signal is not locked
	ori R20,1
L79:
	.dbline 467
; 
;  i = CS8416_read2(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read2
	mov R10,R16
	.dbline 468
;  if (i == 0)
	tst R16
	brne L80
X60:
	.dbline 469
;  	status &= ~0x02;				// signal is locked
	andi R20,253
	xjmp L81
L80:
	.dbline 471
;  else
;  	status |= 0x02;					// signal is not locked
	ori R20,2
L81:
	.dbline 473
; 	
;  i = CS8416_read3(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 474
;  if (i == 0)
	tst R16
	brne L82
X61:
	.dbline 475
;  	status &= ~0x04;				// signal is locked
	andi R20,251
	xjmp L83
L82:
	.dbline 477
;  else
;  	status |= 0x04;					// signal is not locked
	ori R20,4
L83:
	.dbline 479
; 	
;  i = CS8416_read4(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 480
;  if (i == 0)
	tst R16
	brne L84
X62:
	.dbline 481
;  	status &= ~0x08;				// signal is locked
	andi R20,247
	xjmp L85
L84:
	.dbline 483
;  else
;  	status |= 0x08;					// signal is not locked
	ori R20,8
L85:
	.dbline 485
; 	
;  i = CS8416_read5(0x0C);	   		// read the lock bit
	ldi R16,12
	xcall _CS8416_read5
	mov R12,R16
	mov R10,R12
	.dbline 486
;  if (i == 0)
	tst R16
	brne L86
X63:
	.dbline 487
;  	status &= ~0x10;				// signal is locked
	andi R20,239
	xjmp L87
L86:
	.dbline 489
;  else
;  	status |= 0x10;					// signal is not locked
	ori R20,16
L87:
	.dbline 491
;  
;  return status;
	mov R16,R20
	.dbline -2
L77:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e CS8416_READ_AUDIO_ALL _CS8416_READ_AUDIO_ALL fc
;         status -> R20
;              i -> R10
	.even
_CS8416_READ_AUDIO_ALL::
	xcall push_xgset303C
	.dbline -1
	.dbline 495
; }
; /*****************************************************************/
; unsigned char CS8416_READ_AUDIO_ALL(void)
; {
	.dbline 496
;  unsigned char status=0;
	clr R20
	.dbline 497
;  unsigned char i=0;
	.dbline 499
;  
;  i = CS8416_read1(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read1
	mov R10,R16
	.dbline 500
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L89
X64:
	.dbline 501
;  	status |= 0x01;					// signal is not PCM audio
	ori R20,1
	xjmp L90
L89:
	.dbline 503
;  else
;  	status &= ~0x01;				// signal is PCM audio
	andi R20,254
L90:
	.dbline 505
; 
;  i = CS8416_read2(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read2
	mov R10,R16
	.dbline 506
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L91
X65:
	.dbline 507
;  	status |= 0x02;					// signal is not PCM audio
	ori R20,2
	xjmp L92
L91:
	.dbline 509
;  else
;  	status &= ~0x02;				// signal is PCM audio
	andi R20,253
L92:
	.dbline 511
; 	
;  i = CS8416_read3(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read3
	mov R12,R16
	mov R10,R12
	.dbline 512
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L93
X66:
	.dbline 513
;  	status |= 0x04;					// signal is not PCM audio
	ori R20,4
	xjmp L94
L93:
	.dbline 515
;  else
;  	status &= ~0x04;				// signal is PCM audio
	andi R20,251
L94:
	.dbline 517
; 	
;  i = CS8416_read4(0x0B);	   		// read the pcm bit
	ldi R16,11
	xcall _CS8416_read4
	mov R12,R16
	mov R10,R12
	.dbline 518
;  if ((i & PCM_MASK) == 0)
	sbrc R16,6
	rjmp L95
X67:
	.dbline 519
;   	status |= 0x08;					// signal is not PCM audio
	ori R20,8
	xjmp L96
L95:
	.dbline 521
;  else
;  	status &= ~0x08;				// signal is PCM audio
	andi R20,247
L96:
	.dbline 529
; 
; /* i = CS8416_read5(0x0B);	   		// read the pcm bit
;  if ((i & IEC61937_MASK) != 0)
;   	status |= 0x10;					// signal is not PCM audio
;  else
;  	status &= ~0x10;				// signal is PCM audio
; 	*/	
;  return status;
	mov R16,R20
	.dbline -2
L88:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r status 20 c
	.dbsym r i 10 c
	.dbend
; }
