	.module common.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e FINE_counter _FINE_counter c
_volume_setup_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e volume_setup_level _volume_setup_level c
_volume_setup_hundreds::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e volume_setup_hundreds _volume_setup_hundreds c
_volume_setup_tens::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e volume_setup_tens _volume_setup_tens c
_volume_setup_ones::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e volume_setup_ones _volume_setup_ones c
_volume_setup::
	.blkb 2
	.area idata
	.byte 'V,'o
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.blkb 2
	.area idata
	.byte 'l,32
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.blkb 2
	.area idata
	.byte 32,45
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.blkb 2
	.area idata
	.byte 51,48
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbsym e volume_setup _volume_setup A[9:9]c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 186
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define SWITCH1_DEBOUNCE   		255
; #define SWITCH2_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; 
; #define UP				   	    1
; #define DOWN			   	    2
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
; /* offsets used for displays */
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
; /* parameters for encoders and backlight and uart */
; 
; #define Volume_Max		   	     76
; #define Volume_Min 		   		 0
; #define VOLUME_START_UP			 30
; #define VOL_HUND_START			 0
; #define VOL_TENS_START			 3
; #define VOL_ONES_START			 0
; 
; /* parameters for optrex characters */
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
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char screen_display;
; extern unsigned char audio_source;
; extern unsigned char refresh;
; extern unsigned char screen;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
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
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 189
; 	int i;
; 	
; 	while(time){
	.dbline 190
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 191
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 190
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 190
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 193
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 194
; 			  }
L3:
	.dbline 189
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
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
	.dbline 199
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 202
; 	int i;
; 	
; 	while(time){
	.dbline 203
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 204
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 203
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 203
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 206
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 207
; 			  }
L11:
	.dbline 202
	cpi R16,0
	cpc R16,R17
	brne L10
X3:
	.dbline -2
L9:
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
	.dbline 215
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 216
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 217
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 223
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 225
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 226
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 230
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 232
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 231
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L20
X4:
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 237
; }
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 242
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 244
; 	 
; 	 return i;
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 248
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 249
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L25
X5:
	.dbline 249
	.dbline 250
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L27
X6:
	.dbline 251
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L28
L27:
	.dbline 252
; 	else{
	.dbline 253
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 254
; 		release1 = 0;
	sts _release1,R2
	.dbline 255
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 256
; 		}
L28:
	.dbline 257
; 	}
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 261
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 266
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 268
; 	 
; 	 return i;
	.dbline -2
L29:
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
	.dbline 272
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 273
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L34
X7:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L36
X8:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L35
X9:
	xjmp L31
L34:
	.dbline 275
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 276
; 			 break;
	xjmp L32
L35:
	.dbline 278
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 279
; 			 break;
	xjmp L32
L36:
	.dbline 281
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 282
; 			 break;
	xjmp L32
L31:
	.dbline 284
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 285
; 		}	
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L72:
	.word `L41
	.word `L42
	.word `L43
	.word `L44
	.word `L45
	.word `L46
	.word `L47
	.word `L48
	.word `L49
	.word `L50
	.word `L51
	.word `L52
	.word `L53
	.word `L54
	.word `L55
	.word `L56
	.word `L57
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
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 289
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 292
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
	brge X13
	xjmp L38
X13:
X10:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L38
X14:
X11:
	ldi R24,<L72
	ldi R25,>L72
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X12:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbline 292
L41:
	.dbline 294
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 295
; 		  break;
	xjmp L39
L42:
	.dbline 297
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 298
; 		  break;
	xjmp L39
L43:
	.dbline 300
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 301
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 303
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L39
L44:
	.dbline 305
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 306
; 		  break;
	xjmp L39
L45:
	.dbline 310
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 311
; 		  break;
	xjmp L39
L46:
	.dbline 313
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 314
; 		  break;
	xjmp L39
L47:
	.dbline 316
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 317
; 		  break;
	xjmp L39
L48:
	.dbline 319
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 320
; 		  break;
	xjmp L39
L49:
	.dbline 324
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 325
; 		  break;
	xjmp L39
L50:
	.dbline 327
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 328
; 		  break;
	xjmp L39
L51:
	.dbline 330
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 331
; 		  break;
	xjmp L39
L52:
	.dbline 333
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 334
; 		  break;
	xjmp L39
L53:
	.dbline 338
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 339
; 		  break;
	xjmp L39
L54:
	.dbline 341
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 342
; 		  break;
	xjmp L39
L55:
	.dbline 344
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 345
; 		  break;
	xjmp L39
L56:
	.dbline 347
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 348
; 		  break;
	xjmp L39
L57:
	.dbline 352
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 353
; 		  break;
	xjmp L39
L58:
	.dbline 355
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 356
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 358
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L39
L59:
	.dbline 360
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 361
; 		  break;
	xjmp L39
L60:
	.dbline 363
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 364
; 		  break;
	xjmp L39
L61:
	.dbline 368
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 369
; 		  break;
	xjmp L39
L62:
	.dbline 371
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 372
; 		  break;
	xjmp L39
L63:
	.dbline 374
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 375
; 		  break;
	xjmp L39
L64:
	.dbline 377
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 378
; 		  break;
	xjmp L39
L65:
	.dbline 382
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 383
; 		  break;
	xjmp L39
L66:
	.dbline 385
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 386
; 		  break;
	xjmp L39
L67:
	.dbline 388
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 389
; 		  break;
	xjmp L39
L68:
	.dbline 391
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 392
; 		  break;
	xjmp L39
L69:
	.dbline 396
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 397
; 		  break;
	xjmp L39
L70:
	.dbline 399
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 400
; 		  break;
	xjmp L39
L71:
	.dbline 402
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 403
; 		  break;
	xjmp L39
L38:
	.dbline 405
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 406
; 	}
L39:
	.dbline -2
L37:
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
	.dbline 411
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 416
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 418
; 	 
; 	 return i;
	.dbline -2
L73:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 422
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 423
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L75
X15:
	.dbline 423
	.dbline 424
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L77
X16:
	.dbline 425
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L78
L77:
	.dbline 426
; 	else{
	.dbline 427
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 428
; 		release2 = 0;
	sts _release2,R2
	.dbline 429
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 430
; 		}
L78:
	.dbline 431
; 	}
L75:
	.dbline -2
L74:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 435
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 436
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 437
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 438
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 443
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 448
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 450
; 	 
; 	 return i;
	.dbline -2
L80:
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
	.dbline 454
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 455
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L85
X17:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L87
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L86
X19:
	xjmp L82
L85:
	.dbline 457
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 458
; 			 break;
	xjmp L83
L86:
	.dbline 460
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 461
; 			 break;
	xjmp L83
L87:
	.dbline 463
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 464
; 			 break;
	xjmp L83
L82:
	.dbline 466
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 467
; 		}	
L83:
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L123:
	.word `L92
	.word `L93
	.word `L94
	.word `L95
	.word `L96
	.word `L97
	.word `L98
	.word `L99
	.word `L100
	.word `L101
	.word `L102
	.word `L103
	.word `L104
	.word `L105
	.word `L106
	.word `L107
	.word `L108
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
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 472
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 476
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
	brge X23
	xjmp L89
X23:
X20:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X24
	xjmp L89
X24:
X21:
	ldi R24,<L123
	ldi R25,>L123
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X22:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbline 476
L92:
	.dbline 478
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 479
; 		  break;
	xjmp L90
L93:
	.dbline 481
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 482
; 		  break;
	xjmp L90
L94:
	.dbline 484
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 485
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 487
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L90
L95:
	.dbline 489
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 490
; 		  break;
	xjmp L90
L96:
	.dbline 494
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 495
; 		  break;
	xjmp L90
L97:
	.dbline 497
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 498
; 		  break;
	xjmp L90
L98:
	.dbline 500
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 501
; 		  break;
	xjmp L90
L99:
	.dbline 503
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 504
; 		  break;
	xjmp L90
L100:
	.dbline 508
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 509
; 		  break;
	xjmp L90
L101:
	.dbline 511
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 512
; 		  break;
	xjmp L90
L102:
	.dbline 514
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 515
; 		  break;
	xjmp L90
L103:
	.dbline 517
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 518
; 		  break;
	xjmp L90
L104:
	.dbline 522
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 523
; 		  break;
	xjmp L90
L105:
	.dbline 525
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 526
; 		  break;
	xjmp L90
L106:
	.dbline 528
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 529
; 		  break;
	xjmp L90
L107:
	.dbline 531
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 532
; 		  break;
	xjmp L90
L108:
	.dbline 536
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 537
; 		  break;
	xjmp L90
L109:
	.dbline 539
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 540
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 542
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L90
L110:
	.dbline 544
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 545
; 		  break;
	xjmp L90
L111:
	.dbline 547
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 548
; 		  break;
	xjmp L90
L112:
	.dbline 552
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 553
; 		  break;
	xjmp L90
L113:
	.dbline 555
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 556
; 		  break;
	xjmp L90
L114:
	.dbline 558
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 559
; 		  break;
	xjmp L90
L115:
	.dbline 561
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 562
; 		  break;
	xjmp L90
L116:
	.dbline 566
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 567
; 		  break;
	xjmp L90
L117:
	.dbline 569
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 570
; 		  break;
	xjmp L90
L118:
	.dbline 572
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 573
; 		  break;
	xjmp L90
L119:
	.dbline 575
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 576
; 		  break;
	xjmp L90
L120:
	.dbline 580
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 581
; 		  break;
	xjmp L90
L121:
	.dbline 583
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 584
; 		  break;
	xjmp L90
L122:
	.dbline 586
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 587
; 		  break;
	xjmp L90
L89:
	.dbline 589
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 590
; 	}
L90:
	.dbline 591
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L88:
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
	.dbline 720
;  //}
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /*************************************************************
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
;  switch(source){
;  	case ANALOG:
; 		 if (analog_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes75_enabled == YES){
; 		 	   source = AES75;
; 			   }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	     source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 			}
; 		 break;
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes110_enabled == YES){
; 		 	   source = AES110;
; 			   }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    }
; 		 break;
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI12;
; 			   }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		 	}
; 		 break;
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI34;
; 			   }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    }
; 		 break;
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (audio_source_min == ASSIGNS){
; 		 	   source = ASSIGNS;
; 			   }
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		 	}
; 		 break;
; 
; 	default:
; 			NOP();
; 			}
; }
; /************************************************************************/
; unsigned char SAVE_SOURCE(unsigned char data)
; {
	.dbline 723
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L125
X25:
	.dbline 724
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L126
L125:
	.dbline 725
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L127
X26:
	.dbline 726
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L128
L127:
	.dbline 727
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L129
X27:
	.dbline 728
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L130
L129:
	.dbline 729
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L131
X28:
	.dbline 730
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L131:
L130:
L128:
L126:
	.dbline 732
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L124:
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
	.dbline 736
; }
; /**************************************************************/
; unsigned char SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 739
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L137
X29:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L138
X30:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L139
X31:
	xjmp L134
L137:
	.dbline 741
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 742
; 			 break;
	xjmp L135
L138:
	.dbline 744
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 745
; 			 break;
	xjmp L135
L139:
	.dbline 747
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 748
; 			 break;
	xjmp L135
L134:
	.dbline 750
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 751
; 			 }
L135:
	.dbline 752
;  return data;
	mov R16,R20
	.dbline -2
L133:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
	.dbfunc e PROCESS_VOLUME_SETUP_INFORMATION _PROCESS_VOLUME_SETUP_INFORMATION fV
	.area  func_lit(rom, con, rel)
L470:
	.word `L166
	.word `L170
	.word `L174
	.word `L178
	.word `L182
	.word `L186
	.word `L190
	.word `L194
	.word `L198
	.word `L202
	.word `L206
	.word `L210
	.word `L214
	.word `L218
	.word `L222
	.word `L226
	.word `L230
	.word `L234
	.word `L238
	.word `L242
	.word `L246
	.word `L250
	.word `L254
	.word `L258
	.word `L262
	.word `L266
	.word `L270
	.word `L274
	.word `L278
	.word `L282
	.word `L286
	.word `L290
	.word `L294
	.word `L298
	.word `L302
	.word `L306
	.word `L310
	.word `L314
	.word `L318
	.word `L322
	.word `L326
	.word `L330
	.word `L334
	.word `L338
	.word `L342
	.word `L346
	.word `L350
	.word `L354
	.word `L358
	.word `L362
	.word `L366
	.word `L370
	.word `L374
	.word `L378
	.word `L382
	.word `L386
	.word `L390
	.word `L394
	.word `L398
	.word `L402
	.word `L406
	.word `L410
	.word `L414
	.word `L418
	.word `L422
	.word `L426
	.word `L430
	.word `L434
	.word `L438
	.word `L442
	.word `L446
	.word `L450
	.word `L454
	.word `L458
	.word `L462
	.word `L466
	.area text(rom, con, rel)
	.even
_PROCESS_VOLUME_SETUP_INFORMATION::
	xcall push_xgset300C
	.dbline -1
	.dbline 756
; }
; /*************************************************************/
; void PROCESS_VOLUME_SETUP_INFORMATION(void)
; {
	.dbline 758
;   
;  volume_setup_hundreds = volume_setup_level/100;
	ldi R17,100
	lds R16,_volume_setup_level
	xcall div8u
	sts _volume_setup_hundreds,R16
	.dbline 759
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
	.dbline 760
;  volume_setup_ones = volume_setup_level - ((volume_setup_level/10)*10);
	lds R2,_volume_setup_level
	ldi R17,10
	mov R16,R2
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R2,R0
	sts _volume_setup_ones,R2
	.dbline 764
; 
;  //*(volume_setup_setup + dB_Offset) = chd;
;  //*(volume_setup_setup + dB_Offset + 1) = chB;
;  *(volume_setup + Cal_Number_Offset - 1) = SPACE; 
	ldi R24,32
	sts _volume_setup+6-1,R24
	.dbline 765
;  *(volume_setup + Cal_Number_Offset + 0) = SPACE;
	sts _volume_setup+6,R24
	.dbline 766
;  *(volume_setup + Cal_Number_Offset + 1) = SPACE;
	sts _volume_setup+6+1,R24
	.dbline 768
; 				 
;  if (volume_setup_level == 0){
	lds R2,_volume_setup_level
	tst R2
	brne L146
X32:
	.dbline 768
	.dbline 769
;  	*(volume_setup + Cal_Number_Offset - 1) = chO;
	ldi R24,79
	sts _volume_setup+6-1,R24
	.dbline 770
; 	*(volume_setup + Cal_Number_Offset + 0) = chF;
	ldi R24,70
	sts _volume_setup+6,R24
	.dbline 771
; 	*(volume_setup + Cal_Number_Offset + 1) = chF;
	sts _volume_setup+6+1,R24
	.dbline 774
; 	//*(volume_setup + dB_Offset) = SPACE;
;  	//*(volume_setup + dB_Offset + 1) = SPACE;
;  	}
	xjmp L147
L146:
	.dbline 775
;  else if ((volume_setup_level > 0) && (volume_setup_level <= 60)){
	lds R2,_volume_setup_level
	ldi R24,0
	cp R24,R2
	brsh L153
X33:
	ldi R24,60
	cp R24,R2
	brlo L153
X34:
	.dbline 775
	.dbline 776
;  	*(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 777
; 	}
	xjmp L154
L153:
	.dbline 778
;  else if (volume_setup_level == 61){
	lds R24,_volume_setup_level
	cpi R24,61
	brne L156
X35:
	.dbline 778
	.dbline 779
;  	*(volume_setup + Cal_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+5,R24
	.dbline 780
; 	}
	xjmp L157
L156:
	.dbline 781
;  else if ((volume_setup_level > 61) && (volume_setup_level <= Volume_Max)){
	lds R10,_volume_setup_level
	ldi R24,61
	cp R24,R10
	brsh L159
X36:
	ldi R24,76
	cp R24,R10
	brlo L159
X37:
	.dbline 781
	.dbline 782
;  	*(volume_setup + Cal_Offset) = PLUS;
	ldi R24,43
	sts _volume_setup+5,R24
	.dbline 783
; 	}
	xjmp L160
L159:
	.dbline 784
;  else{
	.dbline 785
;  	 volume_setup_level = 41;
	ldi R24,41
	sts _volume_setup_level,R24
	.dbline 786
; 	 *(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 787
; 	 }
L160:
L157:
L154:
L147:
	.dbline 789
; 	 
;  switch(volume_setup_level){
	lds R20,_volume_setup_level
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X41
	xjmp L164
X41:
X38:
	ldi R24,76
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X42
	xjmp L164
X42:
X39:
	ldi R24,<L470
	ldi R25,>L470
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
X40:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	.dbline 789
	.dbline 791
;  	default:
; 		;
	.dbline 792
; 		break;
L166:
	.dbline 794
; 	case 1:	  		   		// -60.0
; 		*(volume_setup + Cal_Number_Offset) = NO6;
	ldi R24,54
	sts _volume_setup+6,R24
	.dbline 795
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 796
; 		break;
	xjmp L164
L170:
	.dbline 798
; 	case 2:	  	  			// -59.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 799
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 800
; 		break;
	xjmp L164
L174:
	.dbline 802
; 	case 3:	  	  			// -58.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 803
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 804
; 		break;
	xjmp L164
L178:
	.dbline 806
; 	case 4:	  	  			// -57.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 807
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 808
; 		break;
	xjmp L164
L182:
	.dbline 810
; 	case 5:	  	  			// -56.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 811
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 812
; 		break;
	xjmp L164
L186:
	.dbline 814
; 	case 6:	  	  		// -55.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 815
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	sts _volume_setup+6+1,R24
	.dbline 816
; 		break;
	xjmp L164
L190:
	.dbline 818
; 	case 7:	  	  		// -54.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 819
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 820
; 		break;
	xjmp L164
L194:
	.dbline 822
; 	case 8:	  	  		// -53.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 823
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 824
; 		break;
	xjmp L164
L198:
	.dbline 826
; 	case 9:	  	  		// -52.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 827
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 828
; 		break;
	xjmp L164
L202:
	.dbline 830
; 	case 10:	  	  		// -51.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 831
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 832
; 		break;
	xjmp L164
L206:
	.dbline 834
; 	case 11:	  	  		// -50.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 835
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 836
; 		break;
	xjmp L164
L210:
	.dbline 838
; 	case 12:	  	  		// -49.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 839
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 840
; 		break;
	xjmp L164
L214:
	.dbline 842
; 	case 13:	  	  		// -48.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 843
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 844
; 		break;
	xjmp L164
L218:
	.dbline 846
; 	case 14:  	  			// -47.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 847
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 848
; 		break;
	xjmp L164
L222:
	.dbline 850
; 	case 15:  	  			// -46.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 851
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 852
; 		break;
	xjmp L164
L226:
	.dbline 854
; 	case 16:	  	  		// -45.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 855
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 856
; 		break;
	xjmp L164
L230:
	.dbline 858
; 	case 17:	  	  		// -44.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 859
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	sts _volume_setup+6+1,R24
	.dbline 860
; 		break;
	xjmp L164
L234:
	.dbline 862
; 	case 18:	  	  		// -43.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 863
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 864
; 		break;
	xjmp L164
L238:
	.dbline 866
; 	case 19:	  	  		// -42.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 867
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 868
; 		break;
	xjmp L164
L242:
	.dbline 870
; 	case 20:	  	  		// -41.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 871
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 872
; 		break;
	xjmp L164
L246:
	.dbline 874
; 	case 21:	  	  		// -40.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 875
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 876
; 		break;
	xjmp L164
L250:
	.dbline 878
; 	case 22:  	  			// -39.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 879
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 880
; 		break;
	xjmp L164
L254:
	.dbline 882
; 	case 23:  	  			// -38.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 883
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 884
; 		break;
	xjmp L164
L258:
	.dbline 886
; 	case 24:  	  			// -37.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 887
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 888
; 		break;
	xjmp L164
L262:
	.dbline 890
; 	case 25:  	  			// -36.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 891
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 892
; 		break;
	xjmp L164
L266:
	.dbline 894
; 	case 26:	  	  		// -35.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 895
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 896
; 		break;
	xjmp L164
L270:
	.dbline 898
; 	case 27:	  	  		// -34.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 899
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 900
; 		break;
	xjmp L164
L274:
	.dbline 902
; 	case 28:	  	  		// -33.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 903
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	sts _volume_setup+6+1,R24
	.dbline 904
; 		break;
	xjmp L164
L278:
	.dbline 906
; 	case 29:	  	  		// -32.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 907
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 908
; 		break;
	xjmp L164
L282:
	.dbline 910
; 	case 30:	  	  		// -31.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 911
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 912
; 		break;
	xjmp L164
L286:
	.dbline 914
; 	case 31:	  	  		// -30.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 915
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 916
; 		break;
	xjmp L164
L290:
	.dbline 918
; 	case 32:	  	  		// -29.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 919
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 920
; 		break;
	xjmp L164
L294:
	.dbline 922
; 	case 33:	  	  		// -28.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 923
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 924
; 		break;
	xjmp L164
L298:
	.dbline 926
; 	case 34:  	  			// -27.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 927
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 928
; 		break;
	xjmp L164
L302:
	.dbline 930
; 	case 35:  	  			// -26.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 931
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 932
; 		break;
	xjmp L164
L306:
	.dbline 934
; 	case 36:	  	  		// -25.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 935
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 936
; 		break;
	xjmp L164
L310:
	.dbline 938
; 	case 37:	  	  		// -24.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 939
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 940
; 		break;
	xjmp L164
L314:
	.dbline 942
; 	case 38:	  	  		// -23.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 943
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 944
; 		break;
	xjmp L164
L318:
	.dbline 946
; 	case 39:	  	  		// -22.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 947
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	sts _volume_setup+6+1,R24
	.dbline 948
; 		break;
	xjmp L164
L322:
	.dbline 950
; 	case 40:	  	  		// -21.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 951
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 952
; 		break;
	xjmp L164
L326:
	.dbline 954
; 	case 41:	  	  		// -20.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 955
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 956
; 		break;
	xjmp L164
L330:
	.dbline 958
; 	case 42:  	  			// -19.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 959
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 960
; 		break;
	xjmp L164
L334:
	.dbline 962
; 	case 43:  	  			// -18.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 963
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 964
; 		break;
	xjmp L164
L338:
	.dbline 966
; 	case 44:  	  			// -17.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 967
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 968
; 		break;
	xjmp L164
L342:
	.dbline 970
; 	case 45:  	  			// -16.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 971
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 972
; 		break;
	xjmp L164
L346:
	.dbline 974
; 	case 46:	  	  		// -15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 975
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 976
; 		break;
	xjmp L164
L350:
	.dbline 978
; 	case 47:	  	  		// -14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 979
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 980
; 		break;
	xjmp L164
L354:
	.dbline 982
; 	case 48:	  	  		// -13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 983
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 984
; 		break;
	xjmp L164
L358:
	.dbline 986
; 	case 49:	  	  		// -12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 987
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 988
; 		break;
	xjmp L164
L362:
	.dbline 990
; 	case 50:	  	  		// -11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 991
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 992
; 		break;
	xjmp L164
L366:
	.dbline 994
; 	case 51:	  	  		// -10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 995
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 996
; 		break;
	xjmp L164
L370:
	.dbline 998
; 	case 52:	  	  		// -9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 999
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 1000
; 		break;
	xjmp L164
L374:
	.dbline 1002
; 	case 53:	  	  		// -8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1003
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 1004
; 		break;
	xjmp L164
L378:
	.dbline 1006
; 	case 54:  	  			// -7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1007
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 1008
; 		break;
	xjmp L164
L382:
	.dbline 1010
; 	case 55:  	  			// -6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1011
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 1012
; 		break;
	xjmp L164
L386:
	.dbline 1014
; 	case 56:	  	  		// -5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1015
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 1016
; 		break;
	xjmp L164
L390:
	.dbline 1018
; 	case 57:	  	  		// -4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1019
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 1020
; 		break;
	xjmp L164
L394:
	.dbline 1022
; 	case 58:	  	  		// -3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1023
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 1024
; 		break;
	xjmp L164
L398:
	.dbline 1026
; 	case 59:	  	  		// -2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1027
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 1028
; 		break;
	xjmp L164
L402:
	.dbline 1030
; 	case 60:	  	  		// -1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1031
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 1032
; 		break;
	xjmp L164
L406:
	.dbline 1034
; 	case 61:	  	  		// 0.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1035
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 1036
; 		break;
	xjmp L164
L410:
	.dbline 1038
; 	case 62:	  	  		// 1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1039
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 1040
; 		break;
	xjmp L164
L414:
	.dbline 1042
; 	case 63:	  	  		// 2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1043
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 1044
; 		break;
	xjmp L164
L418:
	.dbline 1046
; 	case 64:  	  			// 3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1047
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 1048
; 		break;
	xjmp L164
L422:
	.dbline 1050
; 	case 65:  	  			// 4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1051
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 1052
; 		break;
	xjmp L164
L426:
	.dbline 1054
; 	case 66:	  	  		// 5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1055
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 1056
; 		break;
	xjmp L164
L430:
	.dbline 1058
; 	case 67:	  	  		// 6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1059
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 1060
; 		break;
	xjmp L164
L434:
	.dbline 1062
; 	case 68:	  	  		// 7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1063
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 1064
; 		break;
	xjmp L164
L438:
	.dbline 1066
; 	case 69:	  	  		// 8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1067
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 1068
; 		break;
	xjmp L164
L442:
	.dbline 1070
; 	case 70:	  	  		// 9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 1071
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 1072
; 		break;
	xjmp L164
L446:
	.dbline 1074
; 	case 71:	  	  		// 10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1075
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 1076
; 		break;
	xjmp L164
L450:
	.dbline 1078
; 	case 72:	  	  		// 11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1079
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 1080
; 		break;
	xjmp L164
L454:
	.dbline 1082
; 	case 73:	  	  		// 12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1083
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 1084
; 		break;
	xjmp L164
L458:
	.dbline 1086
; 	case 74:	  	  		// 13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1087
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 1088
; 		break;
	xjmp L164
L462:
	.dbline 1090
; 	case 75:	  	  		// 14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1091
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 1092
; 		break;
	xjmp L164
L466:
	.dbline 1094
; 	case 76:	  	  		// 15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 1095
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 1096
; 		break;
L164:
	.dbline -2
L140:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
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
; 
