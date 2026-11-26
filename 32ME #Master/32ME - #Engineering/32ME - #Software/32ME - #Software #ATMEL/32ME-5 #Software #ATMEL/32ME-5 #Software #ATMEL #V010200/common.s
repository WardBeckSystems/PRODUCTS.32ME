	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e FINE_counter _FINE_counter c
_volume_setup_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e volume_setup_level _volume_setup_level c
_volume_setup_hundreds::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e volume_setup_hundreds _volume_setup_hundreds c
_volume_setup_tens::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e volume_setup_tens _volume_setup_tens c
_volume_setup_ones::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e volume_setup_ones _volume_setup_ones c
_volume_setup::
	.blkb 2
	.area idata
	.byte 'V,'o
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.blkb 2
	.area idata
	.byte 'l,32
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.blkb 2
	.area idata
	.byte 32,45
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.blkb 2
	.area idata
	.byte 51,48
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbsym e volume_setup _volume_setup A[9:9]c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbfunc e wait _wait fV
;           time -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 194
; //common.c
; 
; #include "common.h"
; 
; unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
; signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
; unsigned char encoder_state2 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
; unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
; unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
; unsigned char release1, switch1_counter;
; unsigned char release2, switch2_counter;
; 
; /*
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define ASSIGNS						0
; #define INTERNAL					0
; #define NO							0
; #define YES							1
; #define SOURCE_SCREEN				1
; 
; // offsets used for displays 
; 
; #define Volume_Offset 		 2
; #define Volume_Number_Offset 3
; #define Dim_Offset 		 	 3
; #define Dim_Number_Offset 	 4
; #define Cal_Offset			 5
; #define Cal_Number_Offset	 6
; #define Dialnorm_Offset		 4
; #define Audio_Offset 		 0
; #define Com_Offset			 0
; #define Type_Offset		 	 0
; #define Video_Offset	 	 0
; #define Error_Offset	 	 0
; #define NoLock_Offset	 	 0
; #define Preset_Offset		 7
; #define Gain_Offset			 2
; #define Speaker_Offset		 5
; #define Mode_Offset			 6
; #define Output_Offset		 5
; #define dB_Offset			 6
; #define Off_Offset			 2
; #define VoiceOver_Offset	 7
; #define PresetLR_Offset		 0
; #define Monitor_Offset		 4
; #define Assign_Offset		 1
; 
; // parameters for encoders and backlight and uart
; 
; #define Volume_Max		   	     76
; #define Volume_Min 		   		 0
; #define VOLUME_START_UP			 30
; #define VOL_HUND_START			 0
; #define VOL_TENS_START			 3
; #define VOL_ONES_START			 0
; 
; // parameters for optrex characters 
; 
; #define chA	  	  		 			0x41
; #define chB	  	  		 			0x42
; #define chC	  	  		 			0x43
; #define chD	  	  		 			0x44
; #define chE  	  		 			0x45
; #define chF	  	  		 			0x46
; #define chG	  	  		 			0x47
; #define chH	  	  		 			0x48
; #define chI	  	  		 			0x49
; #define chJ	  	  		 			0x4A
; #define chK	  	  		 			0x4B
; #define chL	  	  		 			0x4C
; #define chM	  	  		 			0x4D
; #define chN	  	  		 			0x4E
; #define chO	  	  		 			0x4F
; #define chP  	  		 			0x50
; #define chQ	  	  		 			0x51
; #define chR	  	  		 			0x52
; #define chS	  	  		 			0x53
; #define chT	  	  		 			0x54
; #define chU	  	  		 			0x55
; #define chV	  	  		 			0x56
; #define chW	  	  		 			0x57
; #define chX	  	  		 			0x58
; #define chY	  	  		 			0x59
; #define chZ	  	  		 			0x5A
; 
; #define cha	  	  		 			0x61
; #define chb	  	  		 			0x62
; #define chc	  	  		 			0x63
; #define chd	  	  		 			0x64
; #define che	  	  		 			0x65
; #define chf	  	  		 			0x66
; #define chg	  	  		 			0x67
; #define chh	  	  		 			0x68
; #define chi	  	  		 			0x69
; #define chj	  	  		 			0x6A
; #define chk	  	  		 			0x6B
; #define chl	  	  		 			0x6C
; #define chm	  	  		 			0x6D
; #define chn	  	  		 			0x6E
; #define cho	  	  		 			0x6F
; #define chp	  	  		 			0x70
; #define chq	  	  		 			0x71
; #define chr	  	  		 			0x72
; #define chs	  	  		 			0x73
; #define cht	  	  		 			0x74
; #define chu	  	  		 			0x75
; #define chv	  	  		 			0x76
; #define chw	  	  		 			0x77
; #define chx	  	  		 			0x78
; #define chy	  	  		 			0x79
; #define chz	  	  		 			0x7A
; 
; #define NO0							0x30
; #define NO1							0x31
; #define NO2							0x32
; #define NO3							0x33
; #define NO4							0x34
; #define NO5							0x35
; #define NO6							0x36
; #define NO7							0x37
; #define NO8							0x38
; #define NO9							0x39
; 
; #define SPACE						0x20
; #define COLON						0x58
; #define PLUS						0x2B
; #define DOT							0x2E
; #define F_SLASH						0x2F
; #define DASH						0x2D
; #define NULL						0x00
; #define OPEN_BRACKET				0x28
; #define CLOSED_BRACKET				0x29
; #define POUND						0x23
; #define EQUAL						0x3D
; #define DOLLAR						0x24
; #define ACK							0x06
; #define PERCENT						0x25
; #define QUESTION					0x3F
; 
; #define VOLUME_BAR					0x7F
; #define VOLUME_BAR1					0x81
; #define VOLUME_BAR2					0x82
; #define VOLUME_BAR3					0x83
; #define VOLUME_BAR4					0x84
; #define VOLUME_BAR5					0x85
; #define OMEGA						0x12
; 
; #define BIT15				0x8000
; #define BIT14				0x4000
; #define BIT13				0x2000
; #define BIT12				0x1000
; #define BIT11				0x0800
; #define BIT10				0x0400
; #define BIT9				0x0200
; #define BIT8				0x0100
; 
; #define BIT7				0x80
; #define BIT6				0x40
; #define BIT5				0x20
; #define BIT4				0x10
; #define BIT3				0x08
; #define BIT2				0x04
; #define BIT1				0x02
; #define BIT0				0x01
; 
; */
; 
; 
; unsigned char volume_setup_level = VOLUME_START_UP, volume_setup_hundreds = VOL_HUND_START, volume_setup_tens = VOL_TENS_START, volume_setup_ones = VOL_ONES_START;
; char volume_setup[] = {chV, cho, chl, SPACE, SPACE, DASH, NO3, NO0, NULL}; 
; 
; unsigned char READ_SHAFT_ENCODER2(void);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
; unsigned char SOURCE_CHANGE(unsigned char input_source);
; unsigned char SAVE_SOURCE(unsigned char data);
; void PROCESS_VOLUME_SETUP_INFORMATION(void);
; 
; void wait(int time);
; unsigned char INVERT_DATA(unsigned char data);
; unsigned char MIRROR(unsigned char data);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait(int time)
; {
	xjmp L3
L2:
	.dbline 195
; 	while(time){
	.dbline 196
; 		WDR();
	wdr
	.dbline 197
; 		time--;
	subi R16,1
	sbci R17,0
	.dbline 198
; 		}
L3:
	.dbline 195
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r time 16 I
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 203
; 			  
; }	 
; /**************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 206
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 208
; 
;  return i;
	mov R16,R10
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MIRROR _MIRROR fc
;          data1 -> R20
;           data -> R16
	.even
_MIRROR::
	st -y,R20
	.dbline -1
	.dbline 212
; }  
; /*****************************************************************/
; unsigned char MIRROR(unsigned char data)
; {
	.dbline 215
;  unsigned char data1;
;  
;  if ((data & BIT0) == 0)	  // moving bit 0
	sbrc R16,0
	rjmp L7
X1:
	.dbline 216
;  	data1 &= ~BIT7;
	andi R20,127
	xjmp L8
L7:
	.dbline 218
;  else
;  	data1 |= BIT7;
	ori R20,128
L8:
	.dbline 220
; 
;  if ((data & BIT1) == 0)	  // moving bit 1
	sbrc R16,1
	rjmp L9
X2:
	.dbline 221
;  	data1 &= ~BIT6;
	andi R20,191
	xjmp L10
L9:
	.dbline 223
;  else
;  	data1 |= BIT6;
	ori R20,64
L10:
	.dbline 225
; 	
;  if ((data & BIT2) == 0)	  // moving bit 2
	sbrc R16,2
	rjmp L11
X3:
	.dbline 226
;  	data1 &= ~BIT5;
	andi R20,223
	xjmp L12
L11:
	.dbline 228
;  else
;  	data1 |= BIT5;
	ori R20,32
L12:
	.dbline 230
; 	
;  if ((data & BIT3) == 0)	  // moving bit 3
	sbrc R16,3
	rjmp L13
X4:
	.dbline 231
;  	data1 &= ~BIT4;
	andi R20,239
	xjmp L14
L13:
	.dbline 233
;  else
;  	data1 |= BIT4;
	ori R20,16
L14:
	.dbline 235
; 
;  if ((data & BIT4) == 0)	  // moving bit 4
	sbrc R16,4
	rjmp L15
X5:
	.dbline 236
;  	data1 &= ~BIT3;
	andi R20,247
	xjmp L16
L15:
	.dbline 238
;  else
;  	data1 |= BIT3;
	ori R20,8
L16:
	.dbline 240
; 	
;  if ((data & BIT5) == 0)	  // moving bit 5
	sbrc R16,5
	rjmp L17
X6:
	.dbline 241
;  	data1 &= ~BIT2;
	andi R20,251
	xjmp L18
L17:
	.dbline 243
;  else
;  	data1 |= BIT2;
	ori R20,4
L18:
	.dbline 245
; 
; if ((data & BIT6) == 0)	  	  // moving bit 6
	sbrc R16,6
	rjmp L19
X7:
	.dbline 246
;  	data1 &= ~BIT1;
	andi R20,253
	xjmp L20
L19:
	.dbline 248
;  else
;  	data1 |= BIT1;
	ori R20,2
L20:
	.dbline 250
; 
;  if ((data & BIT7) == 0)	  // moving bit 7
	sbrc R16,7
	rjmp L21
X8:
	.dbline 251
;  	data1 &= ~BIT0;
	andi R20,254
	xjmp L22
L21:
	.dbline 253
;  else
;  	data1 |= BIT0;
	ori R20,1
L22:
	.dbline 255
; 	
;  return data1;
	mov R16,R20
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 263
; }
; /**************************************************************/
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L25
L24:
	.dbline 266
; 	int i;
; 	
; 	while(time){
	.dbline 267
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L27:
	.dbline 268
; 			  	  WDR();		  // this loop equals one ms
	wdr
L28:
	.dbline 267
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 267
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L27
X9:
	.dbline 270
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 271
; 			  }
L25:
	.dbline 266
	cpi R16,0
	cpc R16,R17
	brne L24
X10:
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 276
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L33
L32:
	.dbline 279
; 	int i;
; 	
; 	while(time){
	.dbline 280
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L35:
	.dbline 281
; 			  	  WDR();		  // this loop equals one us
	wdr
L36:
	.dbline 280
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 280
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L35
X11:
	.dbline 283
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 284
; 			  }
L33:
	.dbline 279
	cpi R16,0
	cpc R16,R17
	brne L32
X12:
	.dbline -2
L31:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 292
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 293
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 294
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L39:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 299
; }
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 304
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 306
; 	 
; 	 return i;
	.dbline -2
L40:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 310
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 311
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L42
X13:
	.dbline 311
	.dbline 312
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L44
X14:
	.dbline 313
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L45
L44:
	.dbline 314
; 	else{
	.dbline 315
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 316
; 		release1 = 0;
	sts _release1,R2
	.dbline 317
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 318
; 		}
L45:
	.dbline 319
; 	}
L42:
	.dbline -2
L41:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 323
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 328
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 330
; 	 
; 	 return i;
	.dbline -2
L46:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 334
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 335
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L51
X15:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L53
X16:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L52
X17:
	xjmp L48
L51:
	.dbline 337
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 338
; 			 break;
	xjmp L49
L52:
	.dbline 340
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 341
; 			 break;
	xjmp L49
L53:
	.dbline 343
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 344
; 			 break;
	xjmp L49
L48:
	.dbline 346
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 347
; 		}	
L49:
	.dbline -2
L47:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L89:
	.word `L58
	.word `L59
	.word `L60
	.word `L61
	.word `L62
	.word `L63
	.word `L64
	.word `L65
	.word `L66
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.word `L72
	.word `L73
	.word `L74
	.word `L75
	.word `L76
	.word `L77
	.word `L78
	.word `L79
	.word `L80
	.word `L81
	.word `L82
	.word `L83
	.word `L84
	.word `L85
	.word `L86
	.word `L87
	.word `L88
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 351
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 354
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X21
	xjmp L55
X21:
X18:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X22
	xjmp L55
X22:
X19:
	ldi R24,<L89
	ldi R25,>L89
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X20:
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbline 354
L58:
	.dbline 356
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 357
; 		  break;
	xjmp L56
L59:
	.dbline 359
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 360
; 		  break;
	xjmp L56
L60:
	.dbline 362
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 363
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 365
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L56
L61:
	.dbline 367
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 368
; 		  break;
	xjmp L56
L62:
	.dbline 372
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 373
; 		  break;
	xjmp L56
L63:
	.dbline 375
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 376
; 		  break;
	xjmp L56
L64:
	.dbline 378
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 379
; 		  break;
	xjmp L56
L65:
	.dbline 381
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 382
; 		  break;
	xjmp L56
L66:
	.dbline 386
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 387
; 		  break;
	xjmp L56
L67:
	.dbline 389
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 390
; 		  break;
	xjmp L56
L68:
	.dbline 392
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 393
; 		  break;
	xjmp L56
L69:
	.dbline 395
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 396
; 		  break;
	xjmp L56
L70:
	.dbline 400
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 401
; 		  break;
	xjmp L56
L71:
	.dbline 403
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 404
; 		  break;
	xjmp L56
L72:
	.dbline 406
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 407
; 		  break;
	xjmp L56
L73:
	.dbline 409
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 410
; 		  break;
	xjmp L56
L74:
	.dbline 414
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 415
; 		  break;
	xjmp L56
L75:
	.dbline 417
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 418
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 420
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L56
L76:
	.dbline 422
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 423
; 		  break;
	xjmp L56
L77:
	.dbline 425
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 426
; 		  break;
	xjmp L56
L78:
	.dbline 430
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 431
; 		  break;
	xjmp L56
L79:
	.dbline 433
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 434
; 		  break;
	xjmp L56
L80:
	.dbline 436
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 437
; 		  break;
	xjmp L56
L81:
	.dbline 439
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 440
; 		  break;
	xjmp L56
L82:
	.dbline 444
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 445
; 		  break;
	xjmp L56
L83:
	.dbline 447
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 448
; 		  break;
	xjmp L56
L84:
	.dbline 450
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 451
; 		  break;
	xjmp L56
L85:
	.dbline 453
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 454
; 		  break;
	xjmp L56
L86:
	.dbline 458
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 459
; 		  break;
	xjmp L56
L87:
	.dbline 461
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 462
; 		  break;
	xjmp L56
L88:
	.dbline 464
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 465
; 		  break;
	xjmp L56
L55:
	.dbline 467
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 468
; 	}
L56:
	.dbline -2
L54:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 473
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 478
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 480
; 	 
; 	 return i;
	.dbline -2
L90:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 484
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 485
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L92
X23:
	.dbline 485
	.dbline 486
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L94
X24:
	.dbline 487
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L95
L94:
	.dbline 488
; 	else{
	.dbline 489
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 490
; 		release2 = 0;
	sts _release2,R2
	.dbline 491
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 492
; 		}
L95:
	.dbline 493
; 	}
L92:
	.dbline -2
L91:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 497
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 498
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 499
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 500
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L96:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 505
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 510
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = (PINE>>5);
	in R16,0x1
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	lsr R16
	.dbline 513
; 	 
; 	 
; 	 return i;
	.dbline -2
L97:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 517
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 518
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L102
X25:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L104
X26:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L103
X27:
	xjmp L99
L102:
	.dbline 520
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 521
; 			 break;
	xjmp L100
L103:
	.dbline 523
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 524
; 			 break;
	xjmp L100
L104:
	.dbline 526
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 527
; 			 break;
	xjmp L100
L99:
	.dbline 529
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 530
; 		}	
L100:
	.dbline -2
L98:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L140:
	.word `L109
	.word `L110
	.word `L111
	.word `L112
	.word `L113
	.word `L114
	.word `L115
	.word `L116
	.word `L117
	.word `L118
	.word `L119
	.word `L120
	.word `L121
	.word `L122
	.word `L123
	.word `L124
	.word `L125
	.word `L126
	.word `L127
	.word `L128
	.word `L129
	.word `L130
	.word `L131
	.word `L132
	.word `L133
	.word `L134
	.word `L135
	.word `L136
	.word `L137
	.word `L138
	.word `L139
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 535
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 539
;   //if (screen == MIX_GAIN_SCREEN){
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state2+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state2
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X31
	xjmp L106
X31:
X28:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X32
	xjmp L106
X32:
X29:
	ldi R24,<L140
	ldi R25,>L140
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X30:
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbline 539
L109:
	.dbline 541
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 542
; 		  break;
	xjmp L107
L110:
	.dbline 544
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 545
; 		  break;
	xjmp L107
L111:
	.dbline 547
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 548
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 550
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L107
L112:
	.dbline 552
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 553
; 		  break;
	xjmp L107
L113:
	.dbline 557
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 558
; 		  break;
	xjmp L107
L114:
	.dbline 560
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 561
; 		  break;
	xjmp L107
L115:
	.dbline 563
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 564
; 		  break;
	xjmp L107
L116:
	.dbline 566
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 567
; 		  break;
	xjmp L107
L117:
	.dbline 571
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 572
; 		  break;
	xjmp L107
L118:
	.dbline 574
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 575
; 		  break;
	xjmp L107
L119:
	.dbline 577
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 578
; 		  break;
	xjmp L107
L120:
	.dbline 580
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 581
; 		  break;
	xjmp L107
L121:
	.dbline 585
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 586
; 		  break;
	xjmp L107
L122:
	.dbline 588
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 589
; 		  break;
	xjmp L107
L123:
	.dbline 591
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 592
; 		  break;
	xjmp L107
L124:
	.dbline 594
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 595
; 		  break;
	xjmp L107
L125:
	.dbline 599
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 600
; 		  break;
	xjmp L107
L126:
	.dbline 602
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 603
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 605
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L107
L127:
	.dbline 607
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 608
; 		  break;
	xjmp L107
L128:
	.dbline 610
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 611
; 		  break;
	xjmp L107
L129:
	.dbline 615
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 616
; 		  break;
	xjmp L107
L130:
	.dbline 618
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 619
; 		  break;
	xjmp L107
L131:
	.dbline 621
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 622
; 		  break;
	xjmp L107
L132:
	.dbline 624
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 625
; 		  break;
	xjmp L107
L133:
	.dbline 629
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 630
; 		  break;
	xjmp L107
L134:
	.dbline 632
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 633
; 		  break;
	xjmp L107
L135:
	.dbline 635
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 636
; 		  break;
	xjmp L107
L136:
	.dbline 638
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 639
; 		  break;
	xjmp L107
L137:
	.dbline 643
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 644
; 		  break;
	xjmp L107
L138:
	.dbline 646
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 647
; 		  break;
	xjmp L107
L139:
	.dbline 649
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 650
; 		  break;
	xjmp L107
L106:
	.dbline 652
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 653
; 	}
L107:
	.dbline 654
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L105:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e SAVE_SOURCE _SAVE_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 660
;  //}
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /************************************************************************/
; unsigned char SAVE_SOURCE(unsigned char data)
; {
	.dbline 663
;  unsigned char input_source;
;  
;  input_source = data & (INPUT1|INPUT2|INPUT3|INPUT4);
	mov R20,R16
	andi R20,86
	.dbline 665
;  
; return input_source;
	mov R16,R20
	.dbline -2
L141:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e SOURCE_CHANGE _SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 669
; }
; /**************************************************************/
; unsigned char SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 672
;  unsigned char data;
;  
;  input = 0;
	clr R2
	sts _input,R2
	.dbline 673
;  refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 674
;  preset = 0;
	sts _preset,R2
	.dbline 675
;  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 676
;  mode = NORMAL_OPERATION;
	ldi R24,2
	sts _mode,R24
	.dbline 677
;  multi &= ~BIT7;
	lds R24,_multi
	andi R24,127
	sts _multi,R24
	.dbline 679
;  			
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L146
X33:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	breq L147
X34:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brlt L143
X35:
L149:
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	breq L148
X36:
	xjmp L143
L146:
	.dbline 681
; 		case INPUT1:
; 			 data = INPUT1;
	ldi R20,2
	.dbline 682
; 			 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 683
; 			 break;
	xjmp L144
L147:
	.dbline 685
; 		case INPUT2:
; 			 data = INPUT2;
	ldi R20,4
	.dbline 686
; 			 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 687
; 			 break;
	xjmp L144
L148:
	.dbline 689
; 		case INPUT3:
; 			 data = INPUT3;
	ldi R20,16
	.dbline 690
; 			 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 691
; 			 break;
	xjmp L144
L143:
	.dbline 693
; 		default:
; 			 data = INPUT4;
	ldi R20,64
	.dbline 694
; 			 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 695
; 			 }
L144:
	.dbline 696
;  return data;
	mov R16,R20
	.dbline -2
L142:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
	.dbfunc e PROCESS_VOLUME_SETUP_INFORMATION _PROCESS_VOLUME_SETUP_INFORMATION fV
	.area  func_lit(rom, con, rel)
L484:
	.word `L180
	.word `L184
	.word `L188
	.word `L192
	.word `L196
	.word `L200
	.word `L204
	.word `L208
	.word `L212
	.word `L216
	.word `L220
	.word `L224
	.word `L228
	.word `L232
	.word `L236
	.word `L240
	.word `L244
	.word `L248
	.word `L252
	.word `L256
	.word `L260
	.word `L264
	.word `L268
	.word `L272
	.word `L276
	.word `L280
	.word `L284
	.word `L288
	.word `L292
	.word `L296
	.word `L300
	.word `L304
	.word `L308
	.word `L312
	.word `L316
	.word `L320
	.word `L324
	.word `L328
	.word `L332
	.word `L336
	.word `L340
	.word `L344
	.word `L348
	.word `L352
	.word `L356
	.word `L360
	.word `L364
	.word `L368
	.word `L372
	.word `L376
	.word `L380
	.word `L384
	.word `L388
	.word `L392
	.word `L396
	.word `L400
	.word `L404
	.word `L408
	.word `L412
	.word `L416
	.word `L420
	.word `L424
	.word `L428
	.word `L432
	.word `L436
	.word `L440
	.word `L444
	.word `L448
	.word `L452
	.word `L456
	.word `L460
	.word `L464
	.word `L468
	.word `L472
	.word `L476
	.word `L480
	.area text(rom, con, rel)
	.even
_PROCESS_VOLUME_SETUP_INFORMATION::
	xcall push_xgset300C
	.dbline -1
	.dbline 700
; }
; /*************************************************************/
; void PROCESS_VOLUME_SETUP_INFORMATION(void)
; {
	.dbline 702
;   
;  volume_setup_hundreds = volume_setup_level/100;
	ldi R17,100
	lds R16,_volume_setup_level
	xcall div8u
	sts _volume_setup_hundreds,R16
	.dbline 703
;  volume_setup_tens = ((volume_setup_level/10) - (volume_setup_hundreds*10));
	mov R2,R16
	ldi R24,10
	mul R24,R2
	movw R2,R0
	ldi R17,10
	lds R16,_volume_setup_level
	xcall div8u
	mov R4,R16
	sub R4,R2
	sts _volume_setup_tens,R4
	.dbline 704
;  volume_setup_ones = volume_setup_level - ((volume_setup_level/10)*10);
	lds R2,_volume_setup_level
	ldi R17,10
	mov R16,R2
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R2,R0
	sts _volume_setup_ones,R2
	.dbline 706
; 
;  *(volume_setup + Cal_Number_Offset - 2) = SPACE;
	ldi R24,32
	sts _volume_setup+6-2,R24
	.dbline 707
;  *(volume_setup + Cal_Number_Offset - 1) = SPACE; 
	sts _volume_setup+6-1,R24
	.dbline 708
;  *(volume_setup + Cal_Number_Offset + 0) = SPACE;
	sts _volume_setup+6,R24
	.dbline 709
;  *(volume_setup + Cal_Number_Offset + 1) = SPACE;
	sts _volume_setup+6+1,R24
	.dbline 711
; 				 
;  if (volume_setup_level == 0){
	lds R2,_volume_setup_level
	tst R2
	brne L158
X37:
	.dbline 711
	.dbline 712
;  	*(volume_setup + Cal_Number_Offset - 2) = chM;
	ldi R24,77
	sts _volume_setup+6-2,R24
	.dbline 713
; 	*(volume_setup + Cal_Number_Offset - 1) = chu;
	ldi R24,117
	sts _volume_setup+6-1,R24
	.dbline 714
; 	*(volume_setup + Cal_Number_Offset + 0) = cht;
	ldi R24,116
	sts _volume_setup+6,R24
	.dbline 715
; 	*(volume_setup + Cal_Number_Offset + 1) = che;
	ldi R24,101
	sts _volume_setup+6+1,R24
	.dbline 716
; 	}
	xjmp L159
L158:
	.dbline 717
;  else if ((volume_setup_level > 0) && (volume_setup_level <= 60)){
	lds R2,_volume_setup_level
	ldi R24,0
	cp R24,R2
	brsh L167
X38:
	ldi R24,60
	cp R24,R2
	brlo L167
X39:
	.dbline 717
	.dbline 718
;  	*(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 719
; 	}
	xjmp L168
L167:
	.dbline 720
;  else if (volume_setup_level == 61){
	lds R24,_volume_setup_level
	cpi R24,61
	brne L170
X40:
	.dbline 720
	.dbline 721
;  	*(volume_setup + Cal_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+5,R24
	.dbline 722
; 	}
	xjmp L171
L170:
	.dbline 723
;  else if ((volume_setup_level > 61) && (volume_setup_level <= Volume_Max)){
	lds R10,_volume_setup_level
	ldi R24,61
	cp R24,R10
	brsh L173
X41:
	ldi R24,76
	cp R24,R10
	brlo L173
X42:
	.dbline 723
	.dbline 724
;  	*(volume_setup + Cal_Offset) = PLUS;
	ldi R24,43
	sts _volume_setup+5,R24
	.dbline 725
; 	}
	xjmp L174
L173:
	.dbline 726
;  else{
	.dbline 727
;  	 volume_setup_level = 41;
	ldi R24,41
	sts _volume_setup_level,R24
	.dbline 728
; 	 *(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 729
; 	 }
L174:
L171:
L168:
L159:
	.dbline 731
; 	 
;  switch(volume_setup_level){
	lds R20,_volume_setup_level
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X46
	xjmp L178
X46:
X43:
	ldi R24,76
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X47
	xjmp L178
X47:
X44:
	ldi R24,<L484
	ldi R25,>L484
	movw R30,R20
	sbiw R30,1
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X45:
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
	.dbline 731
	.dbline 733
;  	default:
; 		;
	.dbline 734
; 		break;
L180:
	.dbline 736
; 	case 1:	  		   		// -60.0
; 		*(volume_setup + Cal_Number_Offset) = NO6;
	ldi R24,54
	sts _volume_setup+6,R24
	.dbline 737
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 738
; 		break;
	xjmp L178
L184:
	.dbline 740
; 	case 2:	  	  			// -59.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 741
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 742
; 		break;
	xjmp L178
L188:
	.dbline 744
; 	case 3:	  	  			// -58.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 745
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 746
; 		break;
	xjmp L178
L192:
	.dbline 748
; 	case 4:	  	  			// -57.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 749
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 750
; 		break;
	xjmp L178
L196:
	.dbline 752
; 	case 5:	  	  			// -56.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 753
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 754
; 		break;
	xjmp L178
L200:
	.dbline 756
; 	case 6:	  	  		// -55.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 757
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	sts _volume_setup+6+1,R24
	.dbline 758
; 		break;
	xjmp L178
L204:
	.dbline 760
; 	case 7:	  	  		// -54.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 761
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 762
; 		break;
	xjmp L178
L208:
	.dbline 764
; 	case 8:	  	  		// -53.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 765
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 766
; 		break;
	xjmp L178
L212:
	.dbline 768
; 	case 9:	  	  		// -52.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 769
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 770
; 		break;
	xjmp L178
L216:
	.dbline 772
; 	case 10:	  	  		// -51.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 773
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 774
; 		break;
	xjmp L178
L220:
	.dbline 776
; 	case 11:	  	  		// -50.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 777
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 778
; 		break;
	xjmp L178
L224:
	.dbline 780
; 	case 12:	  	  		// -49.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 781
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 782
; 		break;
	xjmp L178
L228:
	.dbline 784
; 	case 13:	  	  		// -48.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 785
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 786
; 		break;
	xjmp L178
L232:
	.dbline 788
; 	case 14:  	  			// -47.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 789
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 790
; 		break;
	xjmp L178
L236:
	.dbline 792
; 	case 15:  	  			// -46.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 793
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 794
; 		break;
	xjmp L178
L240:
	.dbline 796
; 	case 16:	  	  		// -45.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 797
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 798
; 		break;
	xjmp L178
L244:
	.dbline 800
; 	case 17:	  	  		// -44.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 801
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	sts _volume_setup+6+1,R24
	.dbline 802
; 		break;
	xjmp L178
L248:
	.dbline 804
; 	case 18:	  	  		// -43.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 805
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 806
; 		break;
	xjmp L178
L252:
	.dbline 808
; 	case 19:	  	  		// -42.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 809
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 810
; 		break;
	xjmp L178
L256:
	.dbline 812
; 	case 20:	  	  		// -41.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 813
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 814
; 		break;
	xjmp L178
L260:
	.dbline 816
; 	case 21:	  	  		// -40.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 817
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 818
; 		break;
	xjmp L178
L264:
	.dbline 820
; 	case 22:  	  			// -39.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 821
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 822
; 		break;
	xjmp L178
L268:
	.dbline 824
; 	case 23:  	  			// -38.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 825
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 826
; 		break;
	xjmp L178
L272:
	.dbline 828
; 	case 24:  	  			// -37.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 829
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 830
; 		break;
	xjmp L178
L276:
	.dbline 832
; 	case 25:  	  			// -36.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 833
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 834
; 		break;
	xjmp L178
L280:
	.dbline 836
; 	case 26:	  	  		// -35.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 837
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 838
; 		break;
	xjmp L178
L284:
	.dbline 840
; 	case 27:	  	  		// -34.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 841
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 842
; 		break;
	xjmp L178
L288:
	.dbline 844
; 	case 28:	  	  		// -33.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 845
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	sts _volume_setup+6+1,R24
	.dbline 846
; 		break;
	xjmp L178
L292:
	.dbline 848
; 	case 29:	  	  		// -32.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 849
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 850
; 		break;
	xjmp L178
L296:
	.dbline 852
; 	case 30:	  	  		// -31.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 853
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 854
; 		break;
	xjmp L178
L300:
	.dbline 856
; 	case 31:	  	  		// -30.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 857
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 858
; 		break;
	xjmp L178
L304:
	.dbline 860
; 	case 32:	  	  		// -29.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 861
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 862
; 		break;
	xjmp L178
L308:
	.dbline 864
; 	case 33:	  	  		// -28.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 865
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 866
; 		break;
	xjmp L178
L312:
	.dbline 868
; 	case 34:  	  			// -27.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 869
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 870
; 		break;
	xjmp L178
L316:
	.dbline 872
; 	case 35:  	  			// -26.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 873
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 874
; 		break;
	xjmp L178
L320:
	.dbline 876
; 	case 36:	  	  		// -25.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 877
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 878
; 		break;
	xjmp L178
L324:
	.dbline 880
; 	case 37:	  	  		// -24.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 881
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 882
; 		break;
	xjmp L178
L328:
	.dbline 884
; 	case 38:	  	  		// -23.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 885
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 886
; 		break;
	xjmp L178
L332:
	.dbline 888
; 	case 39:	  	  		// -22.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 889
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	sts _volume_setup+6+1,R24
	.dbline 890
; 		break;
	xjmp L178
L336:
	.dbline 892
; 	case 40:	  	  		// -21.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 893
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 894
; 		break;
	xjmp L178
L340:
	.dbline 896
; 	case 41:	  	  		// -20.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 897
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 898
; 		break;
	xjmp L178
L344:
	.dbline 900
; 	case 42:  	  			// -19.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 901
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 902
; 		break;
	xjmp L178
L348:
	.dbline 904
; 	case 43:  	  			// -18.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 905
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 906
; 		break;
	xjmp L178
L352:
	.dbline 908
; 	case 44:  	  			// -17.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 909
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 910
; 		break;
	xjmp L178
L356:
	.dbline 912
; 	case 45:  	  			// -16.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 913
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 914
; 		break;
	xjmp L178
L360:
	.dbline 916
; 	case 46:	  	  		// -15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 917
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 918
; 		break;
	xjmp L178
L364:
	.dbline 920
; 	case 47:	  	  		// -14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 921
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 922
; 		break;
	xjmp L178
L368:
	.dbline 924
; 	case 48:	  	  		// -13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 925
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 926
; 		break;
	xjmp L178
L372:
	.dbline 928
; 	case 49:	  	  		// -12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 929
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 930
; 		break;
	xjmp L178
L376:
	.dbline 932
; 	case 50:	  	  		// -11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 933
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 934
; 		break;
	xjmp L178
L380:
	.dbline 936
; 	case 51:	  	  		// -10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 937
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 938
; 		break;
	xjmp L178
L384:
	.dbline 940
; 	case 52:	  	  		// -9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 941
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 942
; 		break;
	xjmp L178
L388:
	.dbline 944
; 	case 53:	  	  		// -8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 945
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 946
; 		break;
	xjmp L178
L392:
	.dbline 948
; 	case 54:  	  			// -7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 949
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 950
; 		break;
	xjmp L178
L396:
	.dbline 952
; 	case 55:  	  			// -6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 953
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 954
; 		break;
	xjmp L178
L400:
	.dbline 956
; 	case 56:	  	  		// -5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 957
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 958
; 		break;
	xjmp L178
L404:
	.dbline 960
; 	case 57:	  	  		// -4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 961
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 962
; 		break;
	xjmp L178
L408:
	.dbline 964
; 	case 58:	  	  		// -3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 965
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 966
; 		break;
	xjmp L178
L412:
	.dbline 968
; 	case 59:	  	  		// -2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 969
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 970
; 		break;
	xjmp L178
L416:
	.dbline 972
; 	case 60:	  	  		// -1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 973
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 974
; 		break;
	xjmp L178
L420:
	.dbline 976
; 	case 61:	  	  		// 0.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 977
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 978
; 		break;
	xjmp L178
L424:
	.dbline 980
; 	case 62:	  	  		// 1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 981
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 982
; 		break;
	xjmp L178
L428:
	.dbline 984
; 	case 63:	  	  		// 2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 985
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 986
; 		break;
	xjmp L178
L432:
	.dbline 988
; 	case 64:  	  			// 3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 989
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 990
; 		break;
	xjmp L178
L436:
	.dbline 992
; 	case 65:  	  			// 4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 993
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 994
; 		break;
	xjmp L178
L440:
	.dbline 996
; 	case 66:	  	  		// 5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 997
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 998
; 		break;
	xjmp L178
L444:
	.dbline 1000
; 	case 67:	  	  		// 6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1001
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 1002
; 		break;
	xjmp L178
L448:
	.dbline 1004
; 	case 68:	  	  		// 7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1005
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 1006
; 		break;
	xjmp L178
L452:
	.dbline 1008
; 	case 69:	  	  		// 8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1009
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 1010
; 		break;
	xjmp L178
L456:
	.dbline 1012
; 	case 70:	  	  		// 9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1013
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 1014
; 		break;
	xjmp L178
L460:
	.dbline 1016
; 	case 71:	  	  		// 10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1017
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 1018
; 		break;
	xjmp L178
L464:
	.dbline 1020
; 	case 72:	  	  		// 11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1021
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 1022
; 		break;
	xjmp L178
L468:
	.dbline 1024
; 	case 73:	  	  		// 12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1025
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 1026
; 		break;
	xjmp L178
L472:
	.dbline 1028
; 	case 74:	  	  		// 13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1029
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 1030
; 		break;
	xjmp L178
L476:
	.dbline 1032
; 	case 75:	  	  		// 14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1033
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 1034
; 		break;
	xjmp L178
L480:
	.dbline 1036
; 	case 76:	  	  		// 15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1037
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 1038
; 		break;
L178:
	.dbline -2
L150:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.c
_switch2_counter::
	.blkb 1
	.dbsym e switch2_counter _switch2_counter c
_release2::
	.blkb 1
	.dbsym e release2 _release2 c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_release1::
	.blkb 1
	.dbsym e release1 _release1 c
_encoder_action2::
	.blkb 1
	.dbsym e encoder_action2 _encoder_action2 C
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder2::
	.blkb 1
	.dbsym e shaft_encoder2 _shaft_encoder2 c
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder2_data::
	.blkb 1
	.dbsym e encoder2_data _encoder2_data c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
_switch2::
	.blkb 2
	.dbsym e switch2 _switch2 i
_switch1::
	.blkb 2
	.dbsym e switch1 _switch1 i
; 	}
; }
