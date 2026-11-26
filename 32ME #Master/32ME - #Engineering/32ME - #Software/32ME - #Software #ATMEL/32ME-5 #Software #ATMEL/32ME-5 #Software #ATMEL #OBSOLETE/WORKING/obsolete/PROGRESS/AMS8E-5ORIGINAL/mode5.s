	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\mode5.c
	.dbfunc e MODE5_SOURCE_INCREMENT _MODE5_SOURCE_INCREMENT fV
	.area  func_lit(rom, con, rel)
L140:
	.word `L5
	.word `L14
	.word `L23
	.word `L32
	.word `L41
	.word `L50
	.word `L59
	.word `L68
	.word `L77
	.word `L86
	.word `L95
	.word `L104
	.word `L113
	.word `L122
	.word `L131
	.area text(rom, con, rel)
	.even
_MODE5_SOURCE_INCREMENT::
	.dbline -1
	.dbline 225
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define ASSIGNS						0
; #define INTERNAL					0
; #define HD							0
; #define SD							1
; 
; #define NO							0
; #define YES							1
; 
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET2_ANALOG					15
; #define SET2_AES75					16
; #define SET2_AES110					17
; #define SET2_SDI12					18
; #define SET2_SDI34					19
; #define SET3_ANALOG					20
; #define SET3_AES75					21
; #define SET3_AES110					22
; #define SET3_SDI12					23
; #define SET3_SDI34					24
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; 
; #define LEFT						0
; #define RIGHT						1
; #define LEFT_AND_RIGHT				2
; #define LEFT_PLUS_RIGHT				3
; #define LEFT_AND_RIGHT_OFF			255
; #define NOT_APPLICABLE				255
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
; #define NULL						0x00
; #define DASH						0x2D
; #define F_SLASH						0x2F
; #define PLUS						0x2B
; #define OMEGA						0x12
; 
; #define INFORMATION_SCREEN			0
; #define SOURCE_SCREEN				1
; #define PRESET_SCREEN				3
; #define VOLUME_SCREEN				10
; #define LEFT_MIX_SCREEN				11
; #define RIGHT_MIX_SCREEN			12
; #define VOICE_OVER_SCREEN			13
; 
; #define PRESET_MASK			 0xA9
; 
; #define PRESETA						0
; #define PRESETB						1
; #define PRESETC						2
; #define PRESETD						3
; #define NO_PRESET					255
; 
; #define SYSTEM_SETUP_SCREEN			100
; #define SETUP_SCREEN				101
; #define INPUT_SCREEN				102
; #define ASSIGN_SETUP_SCREEN			103
; #define VERSION_SCREEN				104
; #define EXIT_SCREEN					105
; 
; #define NO_ACTIVITY_THRESHOLD   10000
; #define CHANGE_COMMUNICATION_THRESHOLD   1000
; 
; #define Audio_Offset 		 0
; #define Preset_Offset		 7
; 
; unsigned char SAVE_MODE5_SOURCE(unsigned char data);
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);
; 
; extern unsigned char mode5_input_source;
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char refresh;
; extern unsigned char screen, screen_display;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; extern unsigned char mode;
; extern unsigned char mode5_setup;
; extern unsigned char input_refresh;
; extern unsigned int activity_counter;
; extern unsigned char communication_mode;
; extern unsigned char preset;
; extern unsigned char input;
; extern unsigned char preset_tally;
; extern unsigned char input_number;
; extern unsigned char preset_selector;
; extern unsigned int communication_monitor_counter;
; extern unsigned char preset_index;
; extern unsigned char command1, command2;
; extern unsigned char mix_channelsA_Ldata;
; extern unsigned char mix_channelsB_Ldata;
; extern unsigned char mix_channelsC_Ldata;
; extern unsigned char mix_channelsD_Ldata;
; extern unsigned char mix_channelsA_Rdata;
; extern unsigned char mix_channelsB_Rdata;
; extern unsigned char mix_channelsC_Rdata;
; extern unsigned char mix_channelsD_Rdata;
; extern unsigned char user_change;
; extern unsigned char s_input_number;
; extern unsigned char information_refresh;
; extern unsigned char communication_refresh;
; extern unsigned char HD_SD;
; 
; extern char InputSources[];
; extern char presets[];
; extern char line2[];
; 
; extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);
; 
; extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);
; 
; extern void SAVE_INPUT_SOURCE_INFORMATION(void);
; extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
; extern void PROCESS_PRESET_SOURCES(void);
; extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
; 		 			
; /***************************************************************************/
; void MODE5_SOURCE_INCREMENT(void)
; {
	.dbline 226
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 228
;  
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X99
	xjmp L2
X99:
X0:
	ldi R24,24
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X100
	xjmp L2
X100:
X1:
	ldi R24,<L140
	ldi R25,>L140
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X2:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\mode5.c
	.dbline 228
L5:
	.dbline 230
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 230
	.dbline 231
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 232
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 233
; 			 }
	xjmp L3
L6:
	.dbline 234
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 234
	.dbline 235
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 236
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 237
; 			 }
	xjmp L3
L8:
	.dbline 238
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 238
	.dbline 239
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 240
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 241
; 			  }
	xjmp L3
L10:
	.dbline 242
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 242
	.dbline 243
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 244
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 245
; 			  }
	xjmp L3
L12:
	.dbline 246
; 		 else{
	.dbline 247
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 248
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 249
; 			}
	.dbline 250
; 		 break;
	xjmp L3
L14:
	.dbline 253
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 253
	.dbline 254
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 255
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 256
; 			}
	xjmp L3
L15:
	.dbline 257
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 257
	.dbline 258
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 259
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 260
; 			 }
	xjmp L3
L17:
	.dbline 261
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 261
	.dbline 262
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 263
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 264
; 			 }
	xjmp L3
L19:
	.dbline 265
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 265
	.dbline 266
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 267
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 268
; 			 }
	xjmp L3
L21:
	.dbline 269
; 		 else{
	.dbline 270
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 271
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 272
; 			  }
	.dbline 273
; 		 break;
	xjmp L3
L23:
	.dbline 276
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L24
X16:
	lds R24,_audio_source_max
	cpi R24,5
	brne L24
X17:
	.dbline 276
	.dbline 277
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 278
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 279
; 			  }
	xjmp L3
L24:
	.dbline 280
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 280
	.dbline 281
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 282
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 283
; 			  }
	xjmp L3
L26:
	.dbline 284
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 284
	.dbline 285
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 286
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 287
; 			  }
	xjmp L3
L28:
	.dbline 288
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 288
	.dbline 289
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 290
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 291
; 			  }
	xjmp L3
L30:
	.dbline 292
; 		 else{
	.dbline 293
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 294
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 295
; 			 }
	.dbline 296
; 		 break;
	xjmp L3
L32:
	.dbline 299
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L33
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L33
X24:
	.dbline 299
	.dbline 300
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 301
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 302
; 			  }
	xjmp L3
L33:
	.dbline 303
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 303
	.dbline 304
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 305
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 306
; 			  }
	xjmp L3
L35:
	.dbline 307
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 307
	.dbline 308
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 309
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 310
; 			 }
	xjmp L3
L37:
	.dbline 311
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 311
	.dbline 312
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 313
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 314
; 			  }
	xjmp L3
L39:
	.dbline 315
; 		 else{
	.dbline 316
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 317
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 318
; 			  }
	.dbline 319
; 		 break;
	xjmp L3
L41:
	.dbline 322
; 
; 	 case SET1_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L42
X29:
	lds R24,_analog_available
	cpi R24,1
	brne L42
X30:
	.dbline 322
	.dbline 323
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 324
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 325
; 			  }
	xjmp L3
L42:
	.dbline 326
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 326
	.dbline 327
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 328
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 329
; 			 }
	xjmp L3
L44:
	.dbline 330
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 330
	.dbline 331
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 332
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 333
; 			  }
	xjmp L3
L46:
	.dbline 334
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 334
	.dbline 335
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 336
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 337
; 			  }
	xjmp L3
L48:
	.dbline 338
; 		 else{
	.dbline 339
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 340
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 341
; 			  }
	.dbline 342
; 		 break;
	xjmp L3
L50:
	.dbline 345
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 345
	.dbline 346
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 347
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 348
; 			 }
	xjmp L3
L51:
	.dbline 349
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 349
	.dbline 350
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 351
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 352
; 			  }			  
	xjmp L3
L53:
	.dbline 353
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 353
	.dbline 354
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 355
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 356
; 			  }
	xjmp L3
L55:
	.dbline 357
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 357
	.dbline 358
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 359
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 360
; 			  }
	xjmp L3
L57:
	.dbline 361
; 		 else{
	.dbline 362
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 363
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 364
; 			  }
	.dbline 365
; 		 break;
	xjmp L3
L59:
	.dbline 368
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 368
	.dbline 369
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 370
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 371
; 			 }
	xjmp L3
L60:
	.dbline 372
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 372
	.dbline 373
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 374
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 375
; 			  }
	xjmp L3
L62:
	.dbline 376
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 376
	.dbline 377
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 378
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 379
; 			  }
	xjmp L3
L64:
	.dbline 380
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 380
	.dbline 381
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 382
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 383
; 			  }
	xjmp L3
L66:
	.dbline 384
; 		 else{
	.dbline 385
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 386
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 387
; 			  }
	.dbline 388
; 		 break;
	xjmp L3
L68:
	.dbline 391
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L69
X48:
	lds R24,_audio_source_max
	cpi R24,5
	brne L69
X49:
	.dbline 391
	.dbline 392
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 393
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 394
; 			  }
	xjmp L3
L69:
	.dbline 395
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 395
	.dbline 396
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 397
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 398
; 			  }
	xjmp L3
L71:
	.dbline 399
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 399
	.dbline 400
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 401
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 402
; 			  }
	xjmp L3
L73:
	.dbline 403
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 403
	.dbline 404
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 405
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 406
; 			  }
	xjmp L3
L75:
	.dbline 407
; 		 else{
	.dbline 408
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 409
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 410
; 			 }
	.dbline 411
; 		 break;
	xjmp L3
L77:
	.dbline 415
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L78
X55:
	lds R24,_audio_source_max
	cpi R24,5
	brne L78
X56:
	.dbline 415
	.dbline 416
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 417
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 418
; 			  }
	xjmp L3
L78:
	.dbline 419
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 419
	.dbline 420
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 421
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 422
; 			  }
	xjmp L3
L80:
	.dbline 423
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 423
	.dbline 424
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 425
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 426
; 			 }
	xjmp L3
L82:
	.dbline 427
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 427
	.dbline 428
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 429
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 430
; 			 }
	xjmp L3
L84:
	.dbline 431
; 		 else{
	.dbline 432
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 433
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 434
; 			  }
	.dbline 435
; 		 break;
	xjmp L3
L86:
	.dbline 438
; 
; 	 case SET2_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L87
X61:
	lds R24,_analog_available
	cpi R24,1
	brne L87
X62:
	.dbline 438
	.dbline 439
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 440
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 441
; 			  }
	xjmp L3
L87:
	.dbline 442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 442
	.dbline 443
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 444
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 445
; 			  }
	xjmp L3
L89:
	.dbline 446
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 446
	.dbline 447
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 448
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 449
; 			  }
	xjmp L3
L91:
	.dbline 450
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 450
	.dbline 451
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 452
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 453
; 			  }
	xjmp L3
L93:
	.dbline 454
; 		 else{
	.dbline 455
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 456
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 457
; 			  }
	.dbline 458
; 		 break;
	xjmp L3
L95:
	.dbline 461
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 461
	.dbline 462
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 463
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 464
; 			 }
	xjmp L3
L96:
	.dbline 465
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 465
	.dbline 466
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 467
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 468
; 			  }
	xjmp L3
L98:
	.dbline 469
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 469
	.dbline 470
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 471
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 472
; 			  }
	xjmp L3
L100:
	.dbline 473
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 473
	.dbline 474
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 475
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 476
; 			  }
	xjmp L3
L102:
	.dbline 477
; 		 else{
	.dbline 478
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 479
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 480
; 			  }
	.dbline 481
; 		 break;
	xjmp L3
L104:
	.dbline 484
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 484
	.dbline 485
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 486
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 487
; 			 }
	xjmp L3
L105:
	.dbline 488
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 488
	.dbline 489
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 490
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 491
; 			  }
	xjmp L3
L107:
	.dbline 492
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 492
	.dbline 493
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 494
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 495
; 			  }
	xjmp L3
L109:
	.dbline 496
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 496
	.dbline 497
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 498
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 499
; 			  }
	xjmp L3
L111:
	.dbline 500
; 		 else{
	.dbline 501
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 502
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 503
; 			  }
	.dbline 504
; 		 break;
	xjmp L3
L113:
	.dbline 507
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L114
X80:
	lds R24,_audio_source_max
	cpi R24,5
	brne L114
X81:
	.dbline 507
	.dbline 508
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 509
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 510
; 			  }
	xjmp L3
L114:
	.dbline 511
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 511
	.dbline 512
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 513
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 514
; 			  }
	xjmp L3
L116:
	.dbline 515
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 515
	.dbline 516
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 517
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 518
; 			  }
	xjmp L3
L118:
	.dbline 519
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 519
	.dbline 520
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 521
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 522
; 			 }
	xjmp L3
L120:
	.dbline 523
; 		 else{ 
	.dbline 524
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 525
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 526
; 			 }
	.dbline 527
; 		 break;
	xjmp L3
L122:
	.dbline 531
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L123
X87:
	lds R24,_audio_source_max
	cpi R24,5
	brne L123
X88:
	.dbline 531
	.dbline 532
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 533
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 534
; 			  }
	xjmp L3
L123:
	.dbline 535
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 535
	.dbline 536
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 537
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 538
; 			  }
	xjmp L3
L125:
	.dbline 539
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 539
	.dbline 540
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 541
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 542
; 			 }
	xjmp L3
L127:
	.dbline 543
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 543
	.dbline 544
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 545
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 546
; 			  }
	xjmp L3
L129:
	.dbline 547
; 		 else{
	.dbline 548
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 549
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 550
; 			  }
	.dbline 551
; 		 break;
	xjmp L3
L131:
	.dbline 554
; 
; 	 case SET3_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
X93:
	lds R24,_analog_available
	cpi R24,1
	brne L132
X94:
	.dbline 554
	.dbline 555
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 556
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 557
; 			  }
	xjmp L3
L132:
	.dbline 558
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 558
	.dbline 559
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 560
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 561
; 			 }
	xjmp L3
L134:
	.dbline 562
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 562
	.dbline 563
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 564
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 565
; 			  }
	xjmp L3
L136:
	.dbline 566
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 566
	.dbline 567
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 568
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 569
; 			  }
	xjmp L3
L138:
	.dbline 570
; 		 else{
	.dbline 571
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 572
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 573
; 			  }
	.dbline 574
; 		 break;
	xjmp L3
L2:
	.dbline 578
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 579
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_SOURCE_DECREMENT _MODE5_SOURCE_DECREMENT fV
	.area  func_lit(rom, con, rel)
L280:
	.word `L145
	.word `L154
	.word `L163
	.word `L172
	.word `L181
	.word `L190
	.word `L199
	.word `L208
	.word `L217
	.word `L226
	.word `L235
	.word `L244
	.word `L253
	.word `L262
	.word `L271
	.area text(rom, con, rel)
	.even
_MODE5_SOURCE_DECREMENT::
	.dbline -1
	.dbline 583
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 584
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 586
;   
; 	 switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X200
	xjmp L142
X200:
X101:
	ldi R24,24
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X201
	xjmp L142
X201:
X102:
	ldi R24,<L280
	ldi R25,>L280
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X103:
	.dbfile H:\AMS8\Software\Atmel\Ams8e-5\V2119\mode5.c
	.dbline 586
L145:
	.dbline 588
;  	 case SET1_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L146
X104:
	lds R24,_audio_source_max
	cpi R24,5
	brne L146
X105:
	.dbline 588
	.dbline 589
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 590
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 591
; 			  }
	xjmp L143
L146:
	.dbline 592
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 592
	.dbline 593
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 594
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 595
; 			  }
	xjmp L143
L148:
	.dbline 596
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 596
	.dbline 597
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 598
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 599
; 			  }
	xjmp L143
L150:
	.dbline 600
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 600
	.dbline 601
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 602
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 603
; 			 }
	xjmp L143
L152:
	.dbline 604
; 		 else{
	.dbline 605
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 606
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 607
; 			  }
	.dbline 608
; 		 break;
	xjmp L143
L154:
	.dbline 611
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L155
X110:
	lds R24,_analog_available
	cpi R24,1
	brne L155
X111:
	.dbline 611
	.dbline 612
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 613
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 614
; 			  }
	xjmp L143
L155:
	.dbline 615
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 615
	.dbline 616
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 617
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 618
; 			  }
	xjmp L143
L157:
	.dbline 619
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 619
	.dbline 620
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 621
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 622
; 			  }
	xjmp L143
L159:
	.dbline 623
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 623
	.dbline 624
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 625
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 626
; 			  }
	xjmp L143
L161:
	.dbline 627
; 		 else{
	.dbline 628
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 629
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 630
; 			  }
	.dbline 631
; 		 break;
	xjmp L143
L163:
	.dbline 634
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 634
	.dbline 635
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 636
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 637
; 			  }
	xjmp L143
L164:
	.dbline 638
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 638
	.dbline 639
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 640
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 641
; 			  }
	xjmp L143
L166:
	.dbline 642
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 642
	.dbline 643
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 644
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 645
; 			  }
	xjmp L143
L168:
	.dbline 646
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 646
	.dbline 647
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 648
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 649
; 			  }
	xjmp L143
L170:
	.dbline 650
; 		 else{
	.dbline 651
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 652
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 653
; 			 }
	.dbline 654
; 		 break;
	xjmp L143
L172:
	.dbline 657
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 657
	.dbline 658
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 659
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 660
; 			 }
	xjmp L143
L173:
	.dbline 661
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 661
	.dbline 662
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 663
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 664
; 			 }
	xjmp L143
L175:
	.dbline 665
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 665
	.dbline 666
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 667
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 668
; 			  }
	xjmp L143
L177:
	.dbline 669
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 669
	.dbline 670
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 671
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 672
; 			  }
	xjmp L143
L179:
	.dbline 673
; 		 else{
	.dbline 674
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 675
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 676
; 			  }
	.dbline 677
; 		 break;
	xjmp L143
L181:
	.dbline 680
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L182
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L182
X131:
	.dbline 680
	.dbline 681
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 682
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 683
; 			  }
	xjmp L143
L182:
	.dbline 684
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 684
	.dbline 685
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 686
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 687
; 			  }
	xjmp L143
L184:
	.dbline 688
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 688
	.dbline 689
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 690
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 691
; 			 }
	xjmp L143
L186:
	.dbline 692
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 692
	.dbline 693
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 694
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 695
; 			  }
	xjmp L143
L188:
	.dbline 696
; 		 else{
	.dbline 697
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 698
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 699
; 			  }
	.dbline 700
; 		 break;
	xjmp L143
L190:
	.dbline 703
; 
;      case SET2_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L191
X136:
	lds R24,_audio_source_max
	cpi R24,5
	brne L191
X137:
	.dbline 703
	.dbline 704
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 705
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 706
; 			  }
	xjmp L143
L191:
	.dbline 707
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 707
	.dbline 708
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 709
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 710
; 			  }
	xjmp L143
L193:
	.dbline 711
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 711
	.dbline 712
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 713
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 714
; 			  }
	xjmp L143
L195:
	.dbline 715
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 715
	.dbline 716
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 717
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 718
; 			  }
	xjmp L143
L197:
	.dbline 719
; 		 else{
	.dbline 720
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 721
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 722
; 			  }
	.dbline 723
; 		 break;
	xjmp L143
L199:
	.dbline 726
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L200
X142:
	lds R24,_analog_available
	cpi R24,1
	brne L200
X143:
	.dbline 726
	.dbline 727
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 728
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 729
; 			  }
	xjmp L143
L200:
	.dbline 730
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 730
	.dbline 731
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 732
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 733
; 			  }
	xjmp L143
L202:
	.dbline 734
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 734
	.dbline 735
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 736
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 737
; 			  }
	xjmp L143
L204:
	.dbline 738
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 738
	.dbline 739
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 740
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 741
; 			  }
	xjmp L143
L206:
	.dbline 742
; 		 else{
	.dbline 743
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 744
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 745
; 			  }
	.dbline 746
; 		 break;
	xjmp L143
L208:
	.dbline 749
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 749
	.dbline 750
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 751
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 752
; 			  }
	xjmp L143
L209:
	.dbline 753
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 753
	.dbline 754
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 755
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 756
; 			  }
	xjmp L143
L211:
	.dbline 757
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 757
	.dbline 758
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 759
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 760
; 			  }
	xjmp L143
L213:
	.dbline 761
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 761
	.dbline 762
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 763
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 764
; 			  }
	xjmp L143
L215:
	.dbline 765
; 		 else{
	.dbline 766
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 767
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 768
; 			 }
	.dbline 769
; 		 break;
	xjmp L143
L217:
	.dbline 773
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 773
	.dbline 774
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 775
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 776
; 			 }
	xjmp L143
L218:
	.dbline 777
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 777
	.dbline 778
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 779
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 780
; 			 }
	xjmp L143
L220:
	.dbline 781
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 781
	.dbline 782
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 783
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 784
; 			  }
	xjmp L143
L222:
	.dbline 785
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 785
	.dbline 786
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 787
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 788
; 			  }
	xjmp L143
L224:
	.dbline 789
; 		 else{
	.dbline 790
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 791
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 792
; 			  }
	.dbline 793
; 		 break;
	xjmp L143
L226:
	.dbline 796
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L227
X162:
	lds R24,_audio_source_max
	cpi R24,5
	brne L227
X163:
	.dbline 796
	.dbline 797
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 798
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 799
; 			  }
	xjmp L143
L227:
	.dbline 800
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 800
	.dbline 801
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 802
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 803
; 			  }
	xjmp L143
L229:
	.dbline 804
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 804
	.dbline 805
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 806
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 807
; 			  }
	xjmp L143
L231:
	.dbline 808
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 808
	.dbline 809
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 810
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 811
; 			  }
	xjmp L143
L233:
	.dbline 812
; 		 else{
	.dbline 813
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 814
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 815
; 			  }
	.dbline 816
; 		 break;
	xjmp L143
L235:
	.dbline 819
; 
; 	 case SET3_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L236
X168:
	lds R24,_audio_source_max
	cpi R24,5
	brne L236
X169:
	.dbline 819
	.dbline 820
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 821
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 822
; 			  }
	xjmp L143
L236:
	.dbline 823
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 823
	.dbline 824
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 825
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 826
; 			  }
	xjmp L143
L238:
	.dbline 827
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 827
	.dbline 828
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 829
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 830
; 			  }
	xjmp L143
L240:
	.dbline 831
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 831
	.dbline 832
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 833
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 834
; 			  }
	xjmp L143
L242:
	.dbline 835
; 		 else{
	.dbline 836
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 837
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 838
; 			  }
	.dbline 839
; 		 break;
	xjmp L143
L244:
	.dbline 842
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L245
X174:
	lds R24,_analog_available
	cpi R24,1
	brne L245
X175:
	.dbline 842
	.dbline 843
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 844
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 845
; 			  }
	xjmp L143
L245:
	.dbline 846
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 846
	.dbline 847
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 848
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 849
; 			  }
	xjmp L143
L247:
	.dbline 850
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 850
	.dbline 851
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 852
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 853
; 			  }
	xjmp L143
L249:
	.dbline 854
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 854
	.dbline 855
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 856
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 857
; 			  }
	xjmp L143
L251:
	.dbline 858
; 		 else{
	.dbline 859
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 860
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 861
; 			  } 
	.dbline 862
; 		 break;
	xjmp L143
L253:
	.dbline 865
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 865
	.dbline 866
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 867
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 868
; 			 }
	xjmp L143
L254:
	.dbline 869
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 869
	.dbline 870
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 871
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 872
; 			  }
	xjmp L143
L256:
	.dbline 873
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 873
	.dbline 874
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 875
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 876
; 			  }
	xjmp L143
L258:
	.dbline 877
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 877
	.dbline 878
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 879
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 880
; 			  }
	xjmp L143
L260:
	.dbline 881
; 		 else{ 
	.dbline 882
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 883
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 884
; 			   }
	.dbline 885
; 		 break;
	xjmp L143
L262:
	.dbline 889
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 889
	.dbline 890
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 891
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 892
; 			 }
	xjmp L143
L263:
	.dbline 893
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 893
	.dbline 894
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 895
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 896
; 			 }
	xjmp L143
L265:
	.dbline 897
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 897
	.dbline 898
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 899
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 900
; 			  }
	xjmp L143
L267:
	.dbline 901
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 901
	.dbline 902
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 903
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 904
; 			  }
	xjmp L143
L269:
	.dbline 905
; 		 else{
	.dbline 906
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 907
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 908
; 			  }
	.dbline 909
; 		 break;
	xjmp L143
L271:
	.dbline 912
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L272
X194:
	lds R24,_audio_source_max
	cpi R24,5
	brne L272
X195:
	.dbline 912
	.dbline 913
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 914
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 915
; 			  }
	xjmp L143
L272:
	.dbline 916
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 916
	.dbline 917
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 918
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 919
; 			  }
	xjmp L143
L274:
	.dbline 920
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 920
	.dbline 921
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 922
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 923
; 			 }
	xjmp L143
L276:
	.dbline 924
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 924
	.dbline 925
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 926
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 927
; 			  }
	xjmp L143
L278:
	.dbline 928
; 		 else{
	.dbline 929
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 930
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 931
; 			  }
	.dbline 932
; 		 break;
	xjmp L143
L142:
	.dbline 936
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 937
; 			}
L143:
	.dbline -2
L141:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_TRANSLATE_PUSHBUTTONS _MODE5_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R10
	.even
_MODE5_TRANSLATE_PUSHBUTTONS::
	xcall push_xgset303C
	mov R10,R16
	.dbline -1
	.dbline 941
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 942
;  if ((mode5_setup == SET2) || (mode5_setup == SET1)){
	lds R2,_mode5_setup
	mov R24,R2
	cpi R24,2
	breq L284
X202:
	cpi R24,1
	breq X467
	xjmp L282
X467:
X203:
L284:
	.dbline 942
	.dbline 943
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X468
	xjmp L283
X468:
X204:
	.dbline 943
	.dbline 944
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X469
	xjmp L382
X469:
X205:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X470
	xjmp L396
X470:
X206:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L440
X207:
L439:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L290
X208:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X471
	xjmp L325
X471:
X209:
	xjmp L287
L440:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X472
	xjmp L288
X472:
X210:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X473
	xjmp L288
X473:
X211:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X474
	xjmp L288
X474:
X212:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X475
	xjmp L288
X475:
X213:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X476
	xjmp L288
X476:
X214:
	xjmp L287
L290:
	.dbline 946
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 948
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 950
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L291
X215:
	.dbline 950
	.dbline 951
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 953
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 954
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 955
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 957
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L293
X216:
	.dbline 957
	.dbline 958
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 959
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 960
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 961
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 965
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L293:
	.dbline 966
; 		 }
L291:
	.dbline 968
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L295
X217:
	.dbline 968
	.dbline 969
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 971
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 972
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 973
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 975
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L297
X218:
	.dbline 975
	.dbline 976
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 977
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 978
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 979
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 983
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L297:
	.dbline 984
; 		  }
L295:
	.dbline 986
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L299
X219:
	.dbline 986
	.dbline 987
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 989
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 990
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 991
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 993
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L301
X220:
	.dbline 993
	.dbline 994
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 995
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 996
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 997
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 999
; 			   
; 			}
L301:
	.dbline 1000
; 		 }
L299:
	.dbline 1002
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L303
X221:
	.dbline 1002
	.dbline 1003
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1005
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1006
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1007
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1009
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L305
X222:
	.dbline 1009
	.dbline 1010
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1011
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1012
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1013
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1014
; 			}
L305:
	.dbline 1015
; 		 }
L303:
	.dbline 1019
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X477
	xjmp L307
X477:
X223:
	.dbline 1019
	.dbline 1020
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L309
X224:
	.dbline 1020
	.dbline 1021
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1022
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1023
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1025
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1027
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L311
X225:
	.dbline 1027
	.dbline 1028
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1029
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1030
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1031
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1032
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1033
; 			   	  }
L311:
	.dbline 1034
; 		 	}
L309:
	.dbline 1036
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L313
X226:
	.dbline 1036
	.dbline 1037
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1038
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1040
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1042
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1044
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L315
X227:
	.dbline 1044
	.dbline 1045
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1046
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1047
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1048
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1049
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1050
; 			   	  }
L315:
	.dbline 1051
; 		 	}
L313:
	.dbline 1053
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L317
X228:
	.dbline 1053
	.dbline 1054
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1055
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1057
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1059
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1061
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L319
X229:
	.dbline 1061
	.dbline 1062
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1063
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1064
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1065
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1066
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1067
; 			   	  }
L319:
	.dbline 1068
; 		 	}
L317:
	.dbline 1070
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L321
X230:
	.dbline 1070
	.dbline 1071
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1072
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1074
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1076
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1078
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L323
X231:
	.dbline 1078
	.dbline 1079
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1080
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1081
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1082
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1083
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1084
; 			   	  }
L323:
	.dbline 1085
; 		    }
L321:
	.dbline 1086
; 		   }
L307:
	.dbline 1088
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1089
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1091
; 		 
; 		 break;
	xjmp L288
L325:
	.dbline 1094
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1095
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1098
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1099
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1101
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L326
X232:
	.dbline 1101
	.dbline 1102
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1103
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1104
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1105
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L328
X233:
	lds R2,_preset_selector
	tst R2
	brne L328
X234:
	.dbline 1105
	.dbline 1106
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1107
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1108
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1109
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1110
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1111
; 			   	  }
	xjmp L329
L328:
	.dbline 1112
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
X235:
	lds R24,_preset_selector
	cpi R24,1
	brne L330
X236:
	.dbline 1112
	.dbline 1113
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1114
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1115
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1116
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1117
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1118
; 			 	  }
	xjmp L331
L330:
	.dbline 1119
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
X237:
	lds R24,_preset_selector
	cpi R24,2
	brne L332
X238:
	.dbline 1119
	.dbline 1120
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1121
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1122
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1123
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1124
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1125
; 			 	  }
	xjmp L333
L332:
	.dbline 1126
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
X239:
	lds R24,_preset_selector
	cpi R24,3
	brne L334
X240:
	.dbline 1126
	.dbline 1127
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1128
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1129
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1130
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1131
; 			   	  }
	xjmp L335
L334:
	.dbline 1132
; 			   else{
	.dbline 1133
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1134
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1135
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1136
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1137
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1138
; 			   	  }
L335:
L333:
L331:
L329:
	.dbline 1139
; 		 	}
L326:
	.dbline 1140
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L336
X241:
	.dbline 1140
	.dbline 1141
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1142
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1143
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1145
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L338
X242:
	lds R2,_preset_selector
	tst R2
	brne L338
X243:
	.dbline 1145
	.dbline 1146
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1147
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1148
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1149
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1150
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1151
; 			   	  }
	xjmp L339
L338:
	.dbline 1152
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
X244:
	lds R24,_preset_selector
	cpi R24,1
	brne L340
X245:
	.dbline 1152
	.dbline 1153
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1154
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1155
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1156
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1157
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1158
; 			   	  }
	xjmp L341
L340:
	.dbline 1159
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
X246:
	lds R24,_preset_selector
	cpi R24,2
	brne L342
X247:
	.dbline 1159
	.dbline 1160
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1161
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1162
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1163
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1164
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1165
; 			   	  }
	xjmp L343
L342:
	.dbline 1166
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
X248:
	lds R24,_preset_selector
	cpi R24,3
	brne L344
X249:
	.dbline 1166
	.dbline 1167
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1168
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1169
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1170
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1171
; 			   	  }
	xjmp L345
L344:
	.dbline 1172
; 			   else{
	.dbline 1173
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1174
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1175
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1176
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1177
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1178
; 			   	  }
L345:
L343:
L341:
L339:
	.dbline 1179
; 		 	}
L336:
	.dbline 1180
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L346
X250:
	.dbline 1180
	.dbline 1181
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1182
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1183
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1185
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L348
X251:
	lds R2,_preset_selector
	tst R2
	brne L348
X252:
	.dbline 1185
	.dbline 1186
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1187
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1188
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1189
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1190
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1191
; 			   	  }
	xjmp L349
L348:
	.dbline 1192
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
X253:
	lds R24,_preset_selector
	cpi R24,1
	brne L350
X254:
	.dbline 1192
	.dbline 1193
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1194
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1195
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1196
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1197
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1198
; 			   	  }
	xjmp L351
L350:
	.dbline 1199
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
X255:
	lds R24,_preset_selector
	cpi R24,2
	brne L352
X256:
	.dbline 1199
	.dbline 1200
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1201
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1202
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1203
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1204
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1205
; 			   	  }
	xjmp L353
L352:
	.dbline 1206
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
X257:
	lds R24,_preset_selector
	cpi R24,3
	brne L354
X258:
	.dbline 1206
	.dbline 1207
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1208
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1209
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1210
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1211
; 			   	  }
	xjmp L355
L354:
	.dbline 1212
; 			   else{
	.dbline 1213
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1214
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1215
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1216
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1217
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1218
; 			   	  }
L355:
L353:
L351:
L349:
	.dbline 1219
; 		 	}
L346:
	.dbline 1220
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L356
X259:
	.dbline 1220
	.dbline 1221
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1222
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1223
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1225
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L358
X260:
	lds R2,_preset_selector
	tst R2
	brne L358
X261:
	.dbline 1225
	.dbline 1226
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1227
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1228
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1229
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1230
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1231
; 			   	  }
	xjmp L359
L358:
	.dbline 1232
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
X262:
	lds R24,_preset_selector
	cpi R24,1
	brne L360
X263:
	.dbline 1232
	.dbline 1233
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1234
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1235
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1236
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1237
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1238
; 			   	  }
	xjmp L361
L360:
	.dbline 1239
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
X264:
	lds R24,_preset_selector
	cpi R24,2
	brne L362
X265:
	.dbline 1239
	.dbline 1240
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1241
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1242
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1243
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1244
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1245
; 			   	  }
	xjmp L363
L362:
	.dbline 1246
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
X266:
	lds R24,_preset_selector
	cpi R24,3
	brne L364
X267:
	.dbline 1246
	.dbline 1247
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1248
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1249
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1250
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1251
; 			   	  }
	xjmp L365
L364:
	.dbline 1252
; 			   else{
	.dbline 1253
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1254
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1255
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1256
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1257
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1258
; 			   	  }
L365:
L363:
L361:
L359:
	.dbline 1259
; 		    }
L356:
	.dbline 1263
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L366
X268:
	.dbline 1263
	.dbline 1265
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1266
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1267
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1268
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1269
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1270
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1272
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1274
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L368
X269:
	.dbline 1274
	.dbline 1275
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1276
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1277
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1278
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1279
; 			   }
L368:
	.dbline 1280
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1281
; 		 }
L366:
	.dbline 1282
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L370
X270:
	.dbline 1282
	.dbline 1284
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1285
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1286
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1287
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1288
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1289
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1291
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1293
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L372
X271:
	.dbline 1293
	.dbline 1294
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1295
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1296
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1297
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1298
; 			   }
L372:
	.dbline 1299
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1300
; 		 }
L370:
	.dbline 1301
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L374
X272:
	.dbline 1301
	.dbline 1303
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1304
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1305
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1306
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1307
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1308
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1310
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1312
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L376
X273:
	.dbline 1312
	.dbline 1313
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1314
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1315
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1316
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1317
; 			   }
L376:
	.dbline 1318
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1319
; 		 }
L374:
	.dbline 1320
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L378
X274:
	.dbline 1320
	.dbline 1322
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1323
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1324
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1325
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1326
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1327
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1329
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1331
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L380
X275:
	.dbline 1331
	.dbline 1332
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1333
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1334
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1335
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1336
; 			   }
L380:
	.dbline 1337
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1338
; 		 }
L378:
	.dbline 1339
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1340
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1342
; 		 
; 		 break;
	xjmp L288
L382:
	.dbline 1345
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1347
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1349
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L383
X276:
	.dbline 1349
	.dbline 1350
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1351
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1352
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1353
; 			}
L383:
	.dbline 1355
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L385
X277:
	.dbline 1355
	.dbline 1356
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1357
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1358
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1359
; 			}
L385:
	.dbline 1361
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L387
X278:
	.dbline 1361
	.dbline 1362
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1363
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1364
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1365
; 			}
L387:
	.dbline 1367
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L389
X279:
	.dbline 1367
	.dbline 1368
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1369
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1370
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1371
; 			}
L389:
	.dbline 1373
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1375
; 		 		  
; 		 break;
	xjmp L288
L396:
	.dbline 1398
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1400
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1402
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L397
X280:
	.dbline 1402
	.dbline 1403
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1404
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1405
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1406
; 			}
L397:
	.dbline 1407
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L399
X281:
	.dbline 1407
	.dbline 1408
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1409
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1410
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1411
; 			}
L399:
	.dbline 1412
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L401
X282:
	.dbline 1412
	.dbline 1413
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1414
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1415
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1416
; 			}
L401:
	.dbline 1417
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L403
X283:
	.dbline 1417
	.dbline 1418
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1419
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1420
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1421
; 			}
L403:
	.dbline 1423
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1425
; 		 		  
; 		 break;
	xjmp L288
L287:
	.dbline 1429
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1430
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1432
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1434
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X478
	xjmp L405
X478:
X284:
	.dbline 1434
	.dbline 1435
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L407
X285:
	.dbline 1435
	.dbline 1436
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1437
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1439
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1441
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1442
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L409
X286:
	.dbline 1442
	.dbline 1443
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1444
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1445
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1446
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1447
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1448
; 			   	  }
L409:
	.dbline 1449
; 		 	}
L407:
	.dbline 1450
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L411
X287:
	.dbline 1450
	.dbline 1451
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1452
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1455
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1457
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1458
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L413
X288:
	.dbline 1458
	.dbline 1459
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1460
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1461
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1462
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1463
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1464
; 			   	  }
L413:
	.dbline 1465
; 		 	}
L411:
	.dbline 1466
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L415
X289:
	.dbline 1466
	.dbline 1467
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1468
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1471
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1473
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1474
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L417
X290:
	.dbline 1474
	.dbline 1475
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1476
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1477
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1478
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1479
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1480
; 			   	  }
L417:
	.dbline 1481
; 		 	}
L415:
	.dbline 1482
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L419
X291:
	.dbline 1482
	.dbline 1483
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1484
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1487
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1489
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1490
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L421
X292:
	.dbline 1490
	.dbline 1491
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1492
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1493
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1494
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1495
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1496
; 			   	  }
L421:
	.dbline 1497
; 		    }
L419:
	.dbline 1498
;  		  }
L405:
	.dbline 1500
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L423
X293:
	.dbline 1500
	.dbline 1501
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1504
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1505
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1506
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1507
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1509
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1511
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L425
X294:
	.dbline 1511
	.dbline 1512
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1513
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1514
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1515
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1516
; 			   }
L425:
	.dbline 1517
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1518
; 		 }
L423:
	.dbline 1519
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L427
X295:
	.dbline 1519
	.dbline 1520
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1522
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1526
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1527
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1528
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1529
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1530
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L429
X296:
	.dbline 1530
	.dbline 1531
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1532
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1533
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1534
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1535
; 			   }
L429:
	.dbline 1536
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1537
; 		 }
L427:
	.dbline 1538
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L431
X297:
	.dbline 1538
	.dbline 1539
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1541
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1545
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1546
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1547
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1548
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1549
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L433
X298:
	.dbline 1549
	.dbline 1550
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1551
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1552
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1553
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1554
; 			   }
L433:
	.dbline 1555
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1556
; 		 }
L431:
	.dbline 1557
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L435
X299:
	.dbline 1557
	.dbline 1558
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1560
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1564
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1565
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1566
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1567
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1568
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L437
X300:
	.dbline 1568
	.dbline 1569
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1570
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1571
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1572
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1573
; 			   }
L437:
	.dbline 1574
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1575
; 		 }
L435:
	.dbline 1576
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1577
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1578
; 	  }
L288:
	.dbline 1579
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 1580
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1581
;  	 }
	.dbline 1582
;    }
	xjmp L283
L282:
	.dbline 1584
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X479
	xjmp L441
X479:
X301:
	.dbline 1584
	.dbline 1585
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X480
	xjmp L443
X480:
X302:
	.dbline 1585
	.dbline 1586
;  	switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X481
	xjmp L514
X481:
X303:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X482
	xjmp L528
X482:
X304:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L572
X305:
L571:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L448
X306:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X483
	xjmp L481
X483:
X307:
	xjmp L445
L572:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X484
	xjmp L446
X484:
X308:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X485
	xjmp L446
X485:
X309:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X486
	xjmp L446
X486:
X310:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X487
	xjmp L446
X487:
X311:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X488
	xjmp L446
X488:
X312:
	xjmp L445
L448:
	.dbline 1589
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1591
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1593
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L449
X313:
	.dbline 1593
	.dbline 1594
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1595
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1596
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1598
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L451
X314:
	.dbline 1598
	.dbline 1599
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1600
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1601
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1602
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1606
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L451:
	.dbline 1607
; 		 }
L449:
	.dbline 1608
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L453
X315:
	.dbline 1608
	.dbline 1609
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1610
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1611
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1613
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L455
X316:
	.dbline 1613
	.dbline 1614
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1615
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1616
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1617
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1621
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L455:
	.dbline 1622
; 		  }
L453:
	.dbline 1623
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L457
X317:
	.dbline 1623
	.dbline 1624
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1625
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1626
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1628
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L459
X318:
	.dbline 1628
	.dbline 1629
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1630
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1631
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1632
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1633
; 			}
L459:
	.dbline 1634
; 		 }
L457:
	.dbline 1635
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L461
X319:
	.dbline 1635
	.dbline 1636
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1637
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1638
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1640
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L463
X320:
	.dbline 1640
	.dbline 1641
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1642
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1643
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1644
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1645
; 			}
L463:
	.dbline 1646
; 		 }
L461:
	.dbline 1652
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L465
X321:
	.dbline 1652
	.dbline 1653
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1654
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1657
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1659
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L467
X322:
	.dbline 1659
	.dbline 1660
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1661
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1662
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1663
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1664
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1665
; 			   	  }
	xjmp L468
L467:
	.dbline 1666
; 			   else{
	.dbline 1667
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1668
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1669
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1670
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1671
; 			   	  }
L468:
	.dbline 1672
; 		 	}
L465:
	.dbline 1673
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L469
X323:
	.dbline 1673
	.dbline 1674
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1675
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1678
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1680
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L471
X324:
	.dbline 1680
	.dbline 1681
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1682
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1683
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1684
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1685
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1686
; 			   	  }
	xjmp L472
L471:
	.dbline 1687
; 			   else{
	.dbline 1688
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1689
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1690
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1691
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1692
; 			   	  }
L472:
	.dbline 1693
; 		 	}
L469:
	.dbline 1694
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L473
X325:
	.dbline 1694
	.dbline 1695
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1696
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1699
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1701
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L475
X326:
	.dbline 1701
	.dbline 1702
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1703
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1704
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1705
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1706
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1707
; 			   	  }
	xjmp L476
L475:
	.dbline 1708
; 			   else{
	.dbline 1709
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1710
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1711
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1712
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1713
; 			   	  }
L476:
	.dbline 1714
; 		 	}
L473:
	.dbline 1715
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L477
X327:
	.dbline 1715
	.dbline 1716
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1717
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1720
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1722
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L479
X328:
	.dbline 1722
	.dbline 1723
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1724
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1725
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1726
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1727
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1728
; 			   	  }
	xjmp L480
L479:
	.dbline 1729
; 			   else{
	.dbline 1730
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1731
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1732
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1733
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1734
; 			   	  }
L480:
	.dbline 1735
; 		    }
L477:
	.dbline 1737
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1738
; 		 break;
	xjmp L446
L481:
	.dbline 1741
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1742
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1746
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1747
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1749
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L482
X329:
	.dbline 1749
	.dbline 1750
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1751
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L484
X330:
	.dbline 1751
	.dbline 1752
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1753
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1754
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1755
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1756
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1757
; 			   }
	xjmp L485
L484:
	.dbline 1758
; 			else{
	.dbline 1759
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1760
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1761
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1762
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1763
; 			   }
L485:
	.dbline 1764
; 		 }
L482:
	.dbline 1765
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L486
X331:
	.dbline 1765
	.dbline 1766
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1767
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L488
X332:
	.dbline 1767
	.dbline 1768
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1769
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1770
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1771
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1772
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1773
; 			   }
	xjmp L489
L488:
	.dbline 1774
; 			else{
	.dbline 1775
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1776
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1777
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1778
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1779
; 			   }
L489:
	.dbline 1780
; 		 }
L486:
	.dbline 1781
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L490
X333:
	.dbline 1781
	.dbline 1782
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1783
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L492
X334:
	.dbline 1783
	.dbline 1784
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1785
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1786
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1787
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1788
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1789
; 			   }
	xjmp L493
L492:
	.dbline 1790
; 			else{
	.dbline 1791
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1792
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1793
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1794
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1795
; 			   }
L493:
	.dbline 1796
; 		 }
L490:
	.dbline 1797
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L494
X335:
	.dbline 1797
	.dbline 1798
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1799
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L496
X336:
	.dbline 1799
	.dbline 1800
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1801
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1802
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1803
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1804
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1805
; 			   }
	xjmp L497
L496:
	.dbline 1806
; 			else{
	.dbline 1807
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1808
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1809
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1810
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1811
; 			   }
L497:
	.dbline 1812
; 		 }
L494:
	.dbline 1816
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L498
X337:
	.dbline 1816
	.dbline 1818
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1820
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1822
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1824
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L500
X338:
	.dbline 1824
	.dbline 1825
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1826
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1827
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1828
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1832
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L500:
	.dbline 1833
; 		 }
L498:
	.dbline 1834
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L502
X339:
	.dbline 1834
	.dbline 1836
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1838
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1841
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1842
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L504
X340:
	.dbline 1842
	.dbline 1843
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1844
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1845
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1846
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1850
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L504:
	.dbline 1851
; 		  }
L502:
	.dbline 1852
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L506
X341:
	.dbline 1852
	.dbline 1854
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1856
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1859
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1860
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L508
X342:
	.dbline 1860
	.dbline 1861
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1862
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1863
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1864
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1865
; 			   }
L508:
	.dbline 1866
; 		 }
L506:
	.dbline 1867
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L510
X343:
	.dbline 1867
	.dbline 1869
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1871
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1874
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1875
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L512
X344:
	.dbline 1875
	.dbline 1876
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1877
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1878
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1879
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1880
; 			   }
L512:
	.dbline 1881
; 		 }
L510:
	.dbline 1882
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1883
; 		 break;
	xjmp L446
L514:
	.dbline 1886
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1888
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1890
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L515
X345:
	.dbline 1890
	.dbline 1891
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1892
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1893
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1894
; 			}
L515:
	.dbline 1896
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L517
X346:
	.dbline 1896
	.dbline 1897
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1898
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1899
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1900
; 			}
L517:
	.dbline 1902
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L519
X347:
	.dbline 1902
	.dbline 1903
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1904
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1905
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1906
; 			}
L519:
	.dbline 1908
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L521
X348:
	.dbline 1908
	.dbline 1909
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1910
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1911
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1912
; 			}
L521:
	.dbline 1914
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1916
; 		 		  
; 		 break;
	xjmp L446
L528:
	.dbline 1939
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 	
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1941
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1943
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L529
X349:
	.dbline 1943
	.dbline 1944
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1945
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1946
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1947
; 			}
L529:
	.dbline 1948
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L531
X350:
	.dbline 1948
	.dbline 1949
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1950
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1951
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1952
; 			}
L531:
	.dbline 1953
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L533
X351:
	.dbline 1953
	.dbline 1954
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1955
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1956
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1957
; 			}
L533:
	.dbline 1958
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L535
X352:
	.dbline 1958
	.dbline 1959
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1960
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1961
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1962
; 			}
L535:
	.dbline 1964
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1966
; 		 		  
; 		 break;
	xjmp L446
L445:
	.dbline 1970
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1971
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1973
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1977
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L537
X353:
	.dbline 1977
	.dbline 1978
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1979
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1981
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1983
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1984
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1986
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L539
X354:
	.dbline 1986
	.dbline 1987
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1988
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1989
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1990
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1991
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1993
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1994
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1995
; 				  }
	xjmp L540
L539:
	.dbline 1996
; 			   else{
	.dbline 1997
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1998
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1999
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2000
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2001
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2003
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2005
; 		 
; 				  }
L540:
	.dbline 2006
; 		 	}
L537:
	.dbline 2007
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L541
X355:
	.dbline 2007
	.dbline 2008
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2009
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2010
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2011
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2013
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2014
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2016
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L543
X356:
	.dbline 2016
	.dbline 2017
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2018
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2019
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2020
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2021
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2023
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2024
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2025
; 				  }
	xjmp L544
L543:
	.dbline 2026
; 			   else{
	.dbline 2027
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2028
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2029
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2030
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2031
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2033
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2035
; 		 	   
; 				  }
L544:
	.dbline 2036
; 		 	}
L541:
	.dbline 2037
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L545
X357:
	.dbline 2037
	.dbline 2038
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2039
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2040
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2041
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2043
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2044
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2046
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L547
X358:
	.dbline 2046
	.dbline 2047
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2048
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2049
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2050
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2051
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2053
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2054
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2055
; 				  }
	xjmp L548
L547:
	.dbline 2056
; 			   else{
	.dbline 2057
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2058
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2059
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2060
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2061
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2063
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2065
; 		 	   
; 				  }
L548:
	.dbline 2066
; 		 	}
L545:
	.dbline 2067
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L549
X359:
	.dbline 2067
	.dbline 2068
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2069
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2070
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2071
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2073
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2074
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2076
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L551
X360:
	.dbline 2076
	.dbline 2077
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2078
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2079
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2080
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2081
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2083
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2084
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2085
; 				  }
	xjmp L552
L551:
	.dbline 2086
; 			   else{
	.dbline 2087
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2088
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2089
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2090
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2091
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2093
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2095
; 		 	   
; 				  }
L552:
	.dbline 2096
; 		    }
L549:
	.dbline 2098
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L553
X361:
	.dbline 2098
	.dbline 2099
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2100
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2101
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2102
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2103
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2105
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2107
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L555
X362:
	.dbline 2107
	.dbline 2108
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2109
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2110
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2111
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2115
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L555:
	.dbline 2116
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2117
; 		 }
L553:
	.dbline 2118
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L557
X363:
	.dbline 2118
	.dbline 2119
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2121
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2123
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2124
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2125
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2126
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2128
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L559
X364:
	.dbline 2128
	.dbline 2129
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2130
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2131
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2132
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2136
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L559:
	.dbline 2137
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2138
; 		 }
L557:
	.dbline 2139
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L561
X365:
	.dbline 2139
	.dbline 2140
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2142
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2144
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2145
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2146
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2147
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2149
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L563
X366:
	.dbline 2149
	.dbline 2150
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2151
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2152
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2153
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2154
; 			   }
L563:
	.dbline 2155
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2156
; 		 }
L561:
	.dbline 2157
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L565
X367:
	.dbline 2157
	.dbline 2158
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2160
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2162
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2163
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2164
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2165
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2167
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L567
X368:
	.dbline 2167
	.dbline 2168
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2169
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2170
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2171
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2172
; 			   }
L567:
	.dbline 2173
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2174
; 		 }
L565:
	.dbline 2175
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R20,_screen
	cpi R20,11
	breq L569
X369:
	cpi R20,12
	breq L569
X370:
	.dbline 2176
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L569:
	.dbline 2177
; 	  }
L446:
	.dbline 2178
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R12,R16
	out 0x1b,R16
	.dbline 2179
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2180
;      }
L443:
	.dbline 2181
;    }
L441:
L283:
	.dbline 2183
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X489
	xjmp L573
X489:
X371:
	.dbline 2183
	.dbline 2184
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X490
	xjmp L575
X490:
X372:
	.dbline 2184
	.dbline 2185
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X491
	xjmp L670
X491:
X373:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X492
	xjmp L684
X492:
X374:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L726
X375:
L725:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L580
X376:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X493
	xjmp L613
X493:
X377:
	xjmp L577
L726:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X494
	xjmp L578
X494:
X378:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X495
	xjmp L578
X495:
X379:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X496
	xjmp L578
X496:
X380:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X497
	xjmp L578
X497:
X381:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X498
	xjmp L578
X498:
X382:
	xjmp L577
L580:
	.dbline 2187
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2189
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2191
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L581
X383:
	.dbline 2191
	.dbline 2192
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2194
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2195
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2196
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2198
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L583
X384:
	.dbline 2198
	.dbline 2199
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2200
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2201
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2202
; 			}
L583:
	.dbline 2203
; 		 }
L581:
	.dbline 2205
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L585
X385:
	.dbline 2205
	.dbline 2206
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2208
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2209
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2210
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2212
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L587
X386:
	.dbline 2212
	.dbline 2213
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2214
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2215
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2216
; 			}
L587:
	.dbline 2217
; 		  }
L585:
	.dbline 2219
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L589
X387:
	.dbline 2219
	.dbline 2220
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2222
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2223
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2224
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2226
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L591
X388:
	.dbline 2226
	.dbline 2227
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2228
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2229
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2230
; 			}
L591:
	.dbline 2231
; 		 }
L589:
	.dbline 2233
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L593
X389:
	.dbline 2233
	.dbline 2234
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2236
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2237
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2238
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2240
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L595
X390:
	.dbline 2240
	.dbline 2241
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2242
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2243
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2244
; 			}
L595:
	.dbline 2245
; 		 }
L593:
	.dbline 2251
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L597
X391:
	.dbline 2251
	.dbline 2252
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2253
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2254
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2256
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2258
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L599
X392:
	.dbline 2258
	.dbline 2259
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2260
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2261
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2262
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2263
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2264
; 			   	  }
L599:
	.dbline 2265
; 		 	}
L597:
	.dbline 2267
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L601
X393:
	.dbline 2267
	.dbline 2268
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2269
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2271
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2273
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2275
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L603
X394:
	.dbline 2275
	.dbline 2276
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2277
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2278
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2279
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2280
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2281
; 			   	  }
L603:
	.dbline 2282
; 		 	}
L601:
	.dbline 2284
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L605
X395:
	.dbline 2284
	.dbline 2285
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2286
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2288
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2290
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2292
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L607
X396:
	.dbline 2292
	.dbline 2293
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2294
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2295
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2296
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2297
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2298
; 			   	  }
L607:
	.dbline 2299
; 		 	}
L605:
	.dbline 2301
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L609
X397:
	.dbline 2301
	.dbline 2302
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2303
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2305
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2307
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2309
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L611
X398:
	.dbline 2309
	.dbline 2310
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2311
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2312
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2313
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2314
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2315
; 			   	  }
L611:
	.dbline 2316
; 		    }
L609:
	.dbline 2318
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2319
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2321
; 		 
; 		 break;
	xjmp L578
L613:
	.dbline 2324
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2325
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2328
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2329
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2331
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L614
X399:
	.dbline 2331
	.dbline 2332
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2333
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2334
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2335
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L616
X400:
	lds R2,_preset_selector
	tst R2
	brne L616
X401:
	.dbline 2335
	.dbline 2336
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2337
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2338
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2339
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2340
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2341
; 			   	  }
	xjmp L617
L616:
	.dbline 2342
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
X402:
	lds R24,_preset_selector
	cpi R24,1
	brne L618
X403:
	.dbline 2342
	.dbline 2343
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2344
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2345
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2346
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2347
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2348
; 			 	  }
	xjmp L619
L618:
	.dbline 2349
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
X404:
	lds R24,_preset_selector
	cpi R24,2
	brne L620
X405:
	.dbline 2349
	.dbline 2350
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2351
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2352
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2353
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2354
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2355
; 			 	  }
	xjmp L621
L620:
	.dbline 2356
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
X406:
	lds R24,_preset_selector
	cpi R24,3
	brne L622
X407:
	.dbline 2356
	.dbline 2357
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2358
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2359
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2360
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2361
; 			   	  }
	xjmp L623
L622:
	.dbline 2362
; 			   else{
	.dbline 2363
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2364
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2365
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2366
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2367
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2368
; 			   	  }
L623:
L621:
L619:
L617:
	.dbline 2369
; 		 	}
L614:
	.dbline 2370
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L624
X408:
	.dbline 2370
	.dbline 2371
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2372
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2373
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2375
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L626
X409:
	lds R2,_preset_selector
	tst R2
	brne L626
X410:
	.dbline 2375
	.dbline 2376
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2377
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2378
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2379
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2380
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2381
; 			   	  }
	xjmp L627
L626:
	.dbline 2382
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
X411:
	lds R24,_preset_selector
	cpi R24,1
	brne L628
X412:
	.dbline 2382
	.dbline 2383
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2384
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2385
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2386
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2387
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2388
; 			   	  }
	xjmp L629
L628:
	.dbline 2389
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
X413:
	lds R24,_preset_selector
	cpi R24,2
	brne L630
X414:
	.dbline 2389
	.dbline 2390
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2391
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2392
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2393
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2394
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2395
; 			   	  }
	xjmp L631
L630:
	.dbline 2396
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
X415:
	lds R24,_preset_selector
	cpi R24,3
	brne L632
X416:
	.dbline 2396
	.dbline 2397
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2398
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2399
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2400
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2401
; 			   	  }
	xjmp L633
L632:
	.dbline 2402
; 			   else{
	.dbline 2403
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2404
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2405
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2406
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2407
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2408
; 			   	  }
L633:
L631:
L629:
L627:
	.dbline 2409
; 		 	}
L624:
	.dbline 2410
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L634
X417:
	.dbline 2410
	.dbline 2411
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2412
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2413
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2415
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L636
X418:
	lds R2,_preset_selector
	tst R2
	brne L636
X419:
	.dbline 2415
	.dbline 2416
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2417
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2418
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2419
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2420
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2421
; 			   	  }
	xjmp L637
L636:
	.dbline 2422
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
X420:
	lds R24,_preset_selector
	cpi R24,1
	brne L638
X421:
	.dbline 2422
	.dbline 2423
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2424
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2425
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2426
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2427
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2428
; 			   	  }
	xjmp L639
L638:
	.dbline 2429
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
X422:
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X423:
	.dbline 2429
	.dbline 2430
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2431
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2432
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2433
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2434
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2435
; 			   	  }
	xjmp L641
L640:
	.dbline 2436
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
X424:
	lds R24,_preset_selector
	cpi R24,3
	brne L642
X425:
	.dbline 2436
	.dbline 2437
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2438
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2439
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2440
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2441
; 			   	  }
	xjmp L643
L642:
	.dbline 2442
; 			   else{
	.dbline 2443
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2444
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2445
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2446
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2447
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2448
; 			   	  }
L643:
L641:
L639:
L637:
	.dbline 2449
; 		 	}
L634:
	.dbline 2450
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L644
X426:
	.dbline 2450
	.dbline 2451
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2452
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2453
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2455
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L646
X427:
	lds R2,_preset_selector
	tst R2
	brne L646
X428:
	.dbline 2455
	.dbline 2456
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2457
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2458
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2459
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2460
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2461
; 			   	  }
	xjmp L647
L646:
	.dbline 2462
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
X429:
	lds R24,_preset_selector
	cpi R24,1
	brne L648
X430:
	.dbline 2462
	.dbline 2463
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2464
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2465
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2466
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2467
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2468
; 			   	  }
	xjmp L649
L648:
	.dbline 2469
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
X431:
	lds R24,_preset_selector
	cpi R24,2
	brne L650
X432:
	.dbline 2469
	.dbline 2470
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2471
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2472
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2473
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2474
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2475
; 			   	  }
	xjmp L651
L650:
	.dbline 2476
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
X433:
	lds R24,_preset_selector
	cpi R24,3
	brne L652
X434:
	.dbline 2476
	.dbline 2477
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2478
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2479
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2480
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2481
; 			   	  }
	xjmp L653
L652:
	.dbline 2482
; 			   else{
	.dbline 2483
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2484
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2485
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2486
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2487
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2488
; 			   	  }
L653:
L651:
L649:
L647:
	.dbline 2489
; 		    }
L644:
	.dbline 2493
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L654
X435:
	.dbline 2493
	.dbline 2495
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2496
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2497
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2498
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2499
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2500
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2502
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2504
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L656
X436:
	.dbline 2504
	.dbline 2505
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2506
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2507
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2508
; 			   }
L656:
	.dbline 2509
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2510
; 		 }
L654:
	.dbline 2511
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L658
X437:
	.dbline 2511
	.dbline 2513
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2514
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2515
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2516
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2517
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2518
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2520
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2522
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L660
X438:
	.dbline 2522
	.dbline 2523
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2524
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2525
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2526
; 			   }
L660:
	.dbline 2527
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2528
; 		 }
L658:
	.dbline 2529
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L662
X439:
	.dbline 2529
	.dbline 2531
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2532
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2533
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2534
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2535
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2536
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2538
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2540
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L664
X440:
	.dbline 2540
	.dbline 2541
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2542
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2543
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2544
; 			   }
L664:
	.dbline 2545
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2546
; 		 }
L662:
	.dbline 2547
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L666
X441:
	.dbline 2547
	.dbline 2549
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2550
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2551
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2552
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2553
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2554
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2556
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2558
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L668
X442:
	.dbline 2558
	.dbline 2559
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2560
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2561
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2562
; 			   }
L668:
	.dbline 2563
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2564
; 		 }
L666:
	.dbline 2565
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2566
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2568
; 		 
; 		 break;
	xjmp L578
L670:
	.dbline 2571
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2573
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2575
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L671
X443:
	.dbline 2575
	.dbline 2576
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2577
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2578
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2579
; 			}
L671:
	.dbline 2581
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L673
X444:
	.dbline 2581
	.dbline 2582
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2583
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2584
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2585
; 			}
L673:
	.dbline 2587
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L675
X445:
	.dbline 2587
	.dbline 2588
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2589
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2590
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2591
; 			}
L675:
	.dbline 2593
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L677
X446:
	.dbline 2593
	.dbline 2594
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2595
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2596
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2597
; 			}
L677:
	.dbline 2599
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2601
; 		 		  
; 		 break;
	xjmp L578
L684:
	.dbline 2624
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2626
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2628
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L685
X447:
	.dbline 2628
	.dbline 2629
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2630
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2631
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2632
; 			}
L685:
	.dbline 2633
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L687
X448:
	.dbline 2633
	.dbline 2634
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2635
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2636
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2637
; 			}
L687:
	.dbline 2638
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L689
X449:
	.dbline 2638
	.dbline 2639
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2640
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2641
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2642
; 			}
L689:
	.dbline 2643
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L691
X450:
	.dbline 2643
	.dbline 2644
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2645
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2646
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2647
; 			}
L691:
	.dbline 2649
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2651
; 		 		  
; 		 break;
	xjmp L578
L577:
	.dbline 2655
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2656
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2658
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2662
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L693
X451:
	.dbline 2662
	.dbline 2663
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2664
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2666
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2668
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2669
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L695
X452:
	.dbline 2669
	.dbline 2670
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2671
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2672
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2673
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2674
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2675
; 			   	  }
L695:
	.dbline 2676
; 		 	}
L693:
	.dbline 2677
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L697
X453:
	.dbline 2677
	.dbline 2678
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2679
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2682
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2684
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2685
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L699
X454:
	.dbline 2685
	.dbline 2686
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2687
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2688
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2689
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2690
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2691
; 			   	  }
L699:
	.dbline 2692
; 		 	}
L697:
	.dbline 2693
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L701
X455:
	.dbline 2693
	.dbline 2694
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2695
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2698
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2700
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2701
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L703
X456:
	.dbline 2701
	.dbline 2702
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2703
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2704
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2705
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2706
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2707
; 			   	  }
L703:
	.dbline 2708
; 		 	}
L701:
	.dbline 2709
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L705
X457:
	.dbline 2709
	.dbline 2710
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2711
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2714
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2716
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2717
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L707
X458:
	.dbline 2717
	.dbline 2718
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2719
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2720
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2721
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2722
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2723
; 			   	  }
L707:
	.dbline 2724
; 		    }
L705:
	.dbline 2726
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L709
X459:
	.dbline 2726
	.dbline 2727
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2730
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2731
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2732
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2733
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2735
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2737
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L711
X460:
	.dbline 2737
	.dbline 2738
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2739
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2740
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2741
; 			   }
L711:
	.dbline 2742
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2743
; 		 }
L709:
	.dbline 2744
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L713
X461:
	.dbline 2744
	.dbline 2745
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2747
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2751
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2752
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2753
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2754
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2755
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L715
X462:
	.dbline 2755
	.dbline 2756
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2757
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2758
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2759
; 			   }
L715:
	.dbline 2760
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2761
; 		 }
L713:
	.dbline 2762
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L717
X463:
	.dbline 2762
	.dbline 2763
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2765
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2769
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2770
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2771
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2772
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2773
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L719
X464:
	.dbline 2773
	.dbline 2774
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2775
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2776
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2777
; 			   }
L719:
	.dbline 2778
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2779
; 		 }
L717:
	.dbline 2780
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L721
X465:
	.dbline 2780
	.dbline 2781
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2783
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2787
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2788
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2789
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2790
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2791
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L723
X466:
	.dbline 2791
	.dbline 2792
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2793
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2794
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2795
; 			   }
L723:
	.dbline 2796
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2797
; 		 }
L721:
	.dbline 2798
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2799
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2800
; 	  }
L578:
	.dbline 2801
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R10,R16
	out 0x1b,R16
	.dbline 2802
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2803
;  	 }
L575:
	.dbline 2804
;    }
L573:
	.dbline -2
L281:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 2808
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2809
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L728
X499:
	.dbline 2809
	.dbline 2810
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2811
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2812
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2813
; 	   }
	xjmp L729
L728:
	.dbline 2814
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L736
X500:
	.dbline 2814
	.dbline 2815
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2816
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2817
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2818
; 	   }
	xjmp L737
L736:
	.dbline 2819
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L744
X501:
	.dbline 2819
	.dbline 2820
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2821
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2822
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2823
; 	   }
	xjmp L745
L744:
	.dbline 2824
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L752
X502:
	.dbline 2824
	.dbline 2825
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2826
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2827
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2828
; 	   }
L752:
L745:
L737:
L729:
	.dbline 2830
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X576
	xjmp L760
X576:
X503:
	.dbline 2830
	.dbline 2831
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2832
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2833
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2834
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2835
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2838
; 
; 	   
; 	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L774
X504:
	cpi R24,16
	breq L774
X505:
	cpi R24,21
	brne L771
X506:
L774:
	.dbline 2838
	.dbline 2839
;  	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2840
; 	   	  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2841
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2842
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L777
X507:
	.dbline 2843
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L777:
	.dbline 2844
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L780
X508:
	.dbline 2845
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L780:
	.dbline 2846
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L783
X509:
	.dbline 2847
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L783:
	.dbline 2849
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2850
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2851
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2852
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2853
; 	   	  }
	xjmp L761
L771:
	.dbline 2855
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R2,_source
	mov R24,R2
	cpi R24,18
	breq L792
X510:
	cpi R24,23
	brne L790
X511:
L792:
	.dbline 2855
	.dbline 2856
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L793
X512:
	.dbline 2857
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L794
L793:
	.dbline 2858
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L795
X513:
	.dbline 2859
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L795:
L794:
	.dbline 2860
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2861
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2862
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2864
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2865
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2866
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2867
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2868
; 	      }
	xjmp L761
L790:
	.dbline 2869
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L806
X514:
	cpi R16,24
	brne L804
X515:
L806:
	.dbline 2869
	.dbline 2870
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L807
X516:
	.dbline 2871
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L808
L807:
	.dbline 2872
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L809
X517:
	.dbline 2873
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L809:
L808:
	.dbline 2874
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2875
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2876
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2878
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2879
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2880
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2881
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 2882
; 	   	  }
	xjmp L761
L804:
	.dbline 2884
; 
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,12
	breq L821
X518:
	cpi R16,17
	breq L821
X519:
	cpi R16,22
	breq X577
	xjmp L761
X577:
X520:
L821:
	.dbline 2884
	.dbline 2885
;  	   		*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2886
; 	   		*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2887
; 	   		*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2888
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L824
X521:
	.dbline 2889
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L824:
	.dbline 2890
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L827
X522:
	.dbline 2891
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L827:
	.dbline 2892
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L830
X523:
	.dbline 2893
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L830:
	.dbline 2895
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2896
; 	   		*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2897
; 	   		*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2898
; 	   		*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2899
; 	   		}
	.dbline 2909
; 	   
; 	  
; //	   else{
; //	   	  *(line2 + Audio_Offset + 4) = SPACE;
; //	   	  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = DASH;
; //   	  *(line2 + Audio_Offset + 7) = NO4;
; //	      }
; 		  
; 	   }
	xjmp L761
L760:
	.dbline 2910
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X578
	xjmp L837
X578:
X524:
	.dbline 2910
	.dbline 2912
;  	   
; 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L841
X525:
	cpi R16,21
	brne L839
X526:
L841:
	.dbline 2912
	.dbline 2913
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2914
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2915
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2916
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2917
; 		  }
	xjmp L840
L839:
	.dbline 2918
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L847
X527:
	cpi R16,22
	brne L845
X528:
L847:
	.dbline 2918
	.dbline 2919
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2920
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2921
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2922
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2923
; 		  }
	xjmp L846
L845:
	.dbline 2924
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L853
X529:
	cpi R16,23
	brne L851
X530:
L853:
	.dbline 2924
	.dbline 2925
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2926
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2927
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2928
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2929
; 	      }
	xjmp L852
L851:
	.dbline 2931
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L859
X531:
	cpi R16,24
	brne L857
X532:
L859:
	.dbline 2931
	.dbline 2932
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2933
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2934
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2935
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2936
; 	   	  }
L857:
L852:
L846:
L840:
	.dbline 2938
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L863
X533:
	.dbline 2938
	.dbline 2939
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2940
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2941
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2942
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2943
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2945
; 	   
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2946
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2947
; 	   	  *(line2 + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _line2+7,R24
	.dbline 2948
; 	   	  }
	xjmp L838
L863:
	.dbline 2950
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L877
X534:
	.dbline 2950
	.dbline 2951
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2952
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2953
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2954
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2957
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2958
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2959
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2960
; 	   	  }
	xjmp L838
L877:
	.dbline 2961
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L891
X535:
	.dbline 2961
	.dbline 2962
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2963
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2964
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2965
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2966
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2968
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2969
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2970
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2971
; 	   	  }
	xjmp L838
L891:
	.dbline 2972
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X579
	xjmp L838
X579:
X536:
	.dbline 2972
	.dbline 2973
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2974
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2975
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2976
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2977
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2979
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2980
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2981
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2982
; 	   	  }
	.dbline 2983
; 	   }
	xjmp L838
L837:
	.dbline 2984
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X580
	xjmp L919
X580:
X537:
	.dbline 2984
	.dbline 2985
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L923
X538:
	cpi R16,21
	brne L921
X539:
L923:
	.dbline 2985
	.dbline 2986
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2987
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2988
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2989
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2990
; 		  }
	xjmp L922
L921:
	.dbline 2991
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L929
X540:
	cpi R16,22
	brne L927
X541:
L929:
	.dbline 2991
	.dbline 2992
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2993
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2994
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2995
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2996
; 		  }
	xjmp L928
L927:
	.dbline 2997
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L935
X542:
	cpi R16,23
	brne L933
X543:
L935:
	.dbline 2997
	.dbline 2998
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2999
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3000
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3001
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3002
; 	      }
	xjmp L934
L933:
	.dbline 3003
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L941
X544:
	cpi R16,24
	brne L939
X545:
L941:
	.dbline 3003
	.dbline 3004
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3005
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3006
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3007
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3008
; 	   	  }
L939:
L934:
L928:
L922:
	.dbline 3010
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L945
X546:
	.dbline 3010
	.dbline 3011
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3012
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3013
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3014
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3017
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3018
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3019
; 	   	  *(line2 + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _line2+7,R24
	.dbline 3020
; 	   	  }
	xjmp L920
L945:
	.dbline 3021
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L959
X547:
	.dbline 3021
	.dbline 3022
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3023
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3024
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3025
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3028
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3029
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3030
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3031
; 	   	  }
	xjmp L920
L959:
	.dbline 3032
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L973
X548:
	.dbline 3032
	.dbline 3033
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3034
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3035
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3036
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3037
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3039
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3040
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3041
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3042
; 	   	  }
	xjmp L920
L973:
	.dbline 3043
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X581
	xjmp L920
X581:
X549:
	.dbline 3043
	.dbline 3044
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3045
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3046
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3047
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3048
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3050
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3051
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3052
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3053
; 	   	  }  
	.dbline 3054
; 	   }
	xjmp L920
L919:
	.dbline 3055
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X582
	xjmp L1001
X582:
X550:
	.dbline 3055
	.dbline 3056
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1005
X551:
	cpi R16,21
	brne L1003
X552:
L1005:
	.dbline 3056
	.dbline 3057
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3058
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3059
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3060
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3061
; 		  }
	xjmp L1004
L1003:
	.dbline 3062
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1011
X553:
	cpi R16,22
	brne L1009
X554:
L1011:
	.dbline 3062
	.dbline 3063
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3064
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3065
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3066
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3067
; 		  }
	xjmp L1010
L1009:
	.dbline 3068
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1017
X555:
	cpi R16,23
	brne L1015
X556:
L1017:
	.dbline 3068
	.dbline 3069
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3070
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3071
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3072
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3073
; 	      }
	xjmp L1016
L1015:
	.dbline 3074
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1023
X557:
	cpi R16,24
	brne L1021
X558:
L1023:
	.dbline 3074
	.dbline 3075
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3076
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3077
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3078
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3079
; 	   	  }
L1021:
L1016:
L1010:
L1004:
	.dbline 3081
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1027
X559:
	.dbline 3081
	.dbline 3082
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3083
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3084
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3085
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3086
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3088
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3089
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3090
; 	   	  *(line2 + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _line2+7,R24
	.dbline 3091
; 	   	  }
	xjmp L1002
L1027:
	.dbline 3092
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1041
X560:
	.dbline 3092
	.dbline 3093
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3094
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3095
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3096
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3097
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3099
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3100
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3101
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3102
; 	   	  }
	xjmp L1002
L1041:
	.dbline 3103
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1055
X561:
	.dbline 3103
	.dbline 3104
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3105
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3106
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3107
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3108
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3110
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3111
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3112
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3113
; 	   	  }
	xjmp L1002
L1055:
	.dbline 3114
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X583
	xjmp L1002
X583:
X562:
	.dbline 3114
	.dbline 3115
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3116
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3117
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3118
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3119
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3121
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3122
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3123
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3124
; 	   	  }
	.dbline 3125
; 		}
	xjmp L1002
L1001:
	.dbline 3126
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X584
	xjmp L1083
X584:
X563:
	.dbline 3126
	.dbline 3127
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1087
X564:
	cpi R16,21
	brne L1085
X565:
L1087:
	.dbline 3127
	.dbline 3128
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3129
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3130
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3131
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3132
; 		  }
	xjmp L1086
L1085:
	.dbline 3133
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1093
X566:
	cpi R16,22
	brne L1091
X567:
L1093:
	.dbline 3133
	.dbline 3134
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3135
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3136
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3137
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3138
; 		  }
	xjmp L1092
L1091:
	.dbline 3139
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1099
X568:
	cpi R16,23
	brne L1097
X569:
L1099:
	.dbline 3139
	.dbline 3140
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3141
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3142
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3143
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3144
; 	      }
	xjmp L1098
L1097:
	.dbline 3145
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1105
X570:
	cpi R16,24
	brne L1103
X571:
L1105:
	.dbline 3145
	.dbline 3146
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3147
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3148
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3149
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3150
; 	   	  }
L1103:
L1098:
L1092:
L1086:
	.dbline 3152
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1109
X572:
	.dbline 3152
	.dbline 3153
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3154
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3155
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3156
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3157
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3159
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3160
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3161
; 	   	  *(line2 + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _line2+7,R24
	.dbline 3162
; 	   	  }
L1109:
	.dbline 3163
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1123
X573:
	.dbline 3163
	.dbline 3164
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3165
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3166
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3167
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3168
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3170
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3171
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3172
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3173
; 	   	  }
L1123:
	.dbline 3174
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1137
X574:
	.dbline 3174
	.dbline 3175
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3176
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3177
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3178
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3179
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3181
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3182
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3183
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3184
; 	   	  }
L1137:
	.dbline 3185
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1151
X575:
	.dbline 3185
	.dbline 3186
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3187
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3188
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3189
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3190
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3192
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3193
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3194
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3195
; 	   	  }
L1151:
	.dbline 3196
; 	}
L1083:
L1002:
L920:
L838:
L761:
	.dbline -2
L727:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_INPUT_SOURCES _MODE5_INPUT_SOURCES fV
	.even
_MODE5_INPUT_SOURCES::
	.dbline -1
	.dbline 3201
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3203
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L1169
X585:
	cpi R24,16
	breq L1169
X586:
	cpi R24,21
	brne L1166
X587:
L1169:
	.dbline 3203
	.dbline 3204
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3205
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3206
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3207
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1172
X588:
	.dbline 3208
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1172:
	.dbline 3209
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1175
X589:
	.dbline 3210
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1175:
	.dbline 3211
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1178
X590:
	.dbline 3212
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1178:
	.dbline 3214
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3215
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3216
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3217
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3218
; 	}
	xjmp L1167
L1166:
	.dbline 3232
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO7;
; //	*(line2 + Audio_Offset + 2) = NO5;
; // 	*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
; // else if (source == SET1_AES110){
;   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R2,_source
	mov R24,R2
	cpi R24,12
	breq L1188
X591:
	cpi R24,17
	breq L1188
X592:
	cpi R24,22
	brne L1185
X593:
L1188:
	.dbline 3232
	.dbline 3233
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3234
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3235
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3236
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1191
X594:
	.dbline 3237
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1191:
	.dbline 3238
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1194
X595:
	.dbline 3239
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1194:
	.dbline 3240
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1197
X596:
	.dbline 3241
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1197:
	.dbline 3243
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3244
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3245
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3246
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3247
; 	}
	xjmp L1186
L1185:
	.dbline 3262
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO1;
; //	*(line2 + Audio_Offset + 2) = NO1;
; //	*(line2 + Audio_Offset + 3) = NO0;
; //  //*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
;  //else if (source == SET1_ANALOG){
;  else if ((source == SET1_ANALOG) || (source == SET2_ANALOG) || (source == SET3_ANALOG)){
	lds R16,_source
	cpi R16,10
	breq L1207
X597:
	cpi R16,15
	breq L1207
X598:
	cpi R16,20
	brne L1204
X599:
L1207:
	.dbline 3262
	.dbline 3263
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3264
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3265
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3266
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1210
X600:
	.dbline 3267
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1210:
	.dbline 3268
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1213
X601:
	.dbline 3269
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1213:
	.dbline 3270
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1216
X602:
	.dbline 3271
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1216:
	.dbline 3273
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3274
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3275
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3276
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3277
; 	}
	xjmp L1205
L1204:
	.dbline 3292
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	//*(line2 + Audio_Offset + 0) = chA;
; //	*(line2 + Audio_Offset + 1) = chA;
; //	*(line2 + Audio_Offset + 2) = chL;
; // 	*(line2 + Audio_Offset + 3) = chG;
; //	}
;  
;  //else if (source == SET1_SDI12){
;  else if ((source == SET1_SDI12) || (source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,13
	breq L1226
X603:
	cpi R16,18
	breq L1226
X604:
	cpi R16,23
	breq X625
	xjmp L1223
X625:
X605:
L1226:
	.dbline 3292
	.dbline 3293
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1227
X606:
	.dbline 3293
	.dbline 3294
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3295
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3296
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3297
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1231
X607:
	.dbline 3298
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1231:
	.dbline 3299
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1234
X608:
	.dbline 3300
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1234:
	.dbline 3301
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1237
X609:
	.dbline 3302
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1237:
	.dbline 3304
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3305
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3306
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3307
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3308
; 	   	  }
	xjmp L1224
L1227:
	.dbline 3309
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X626
	xjmp L1224
X626:
X610:
	.dbline 3309
	.dbline 3310
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3311
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3312
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3313
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1248
X611:
	.dbline 3314
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1248:
	.dbline 3315
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1251
X612:
	.dbline 3316
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1251:
	.dbline 3317
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1254
X613:
	.dbline 3318
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1254:
	.dbline 3320
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3321
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3322
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3323
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3324
; 	   	  }
	.dbline 3325
; 	}
	xjmp L1224
L1223:
	.dbline 3368
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	}
; //	else{
; //	   if (HD_SD == SD){
; //		  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   }
; //	}
;  
;  //else if (source == SET1_SDI34){
;  else if ((source == SET1_SDI34) || (source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,14
	breq L1264
X614:
	cpi R16,19
	breq L1264
X615:
	cpi R16,24
	breq X627
	xjmp L1261
X627:
X616:
L1264:
	.dbline 3368
	.dbline 3369
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1265
X617:
	.dbline 3369
	.dbline 3370
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3371
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3372
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3373
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1269
X618:
	.dbline 3374
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1269:
	.dbline 3375
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1272
X619:
	.dbline 3376
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1272:
	.dbline 3377
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1275
X620:
	.dbline 3378
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1275:
	.dbline 3380
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3381
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3382
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3383
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3384
; 	   	  }
	xjmp L1266
L1265:
	.dbline 3385
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1282
X621:
	.dbline 3385
	.dbline 3386
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3387
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3388
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3389
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1286
X622:
	.dbline 3390
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1286:
	.dbline 3391
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1289
X623:
	.dbline 3392
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1289:
	.dbline 3393
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1292
X624:
	.dbline 3394
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1292:
	.dbline 3396
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3397
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3398
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3399
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3400
; 	   	  }
L1282:
L1266:
	.dbline 3401
; 	}
L1261:
L1224:
L1205:
L1186:
L1167:
	.dbline -2
L1165:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_AUDIO_SOURCE _MODE5_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R22
	.even
_MODE5_AUDIO_SOURCE::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 3446
;  
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; // 	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   }
; //	else{
; //	   if (HD_SD == SD){
; //	   	  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	   	  *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   }
; //	}
; }
; /*************************************************************/
; void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 3470
;  unsigned char temp;
;  
;  //switch(audio_source2){
; /*	   	case ASSIGNS:
; 		 	  *(line2 + Audio_Offset) = chA;
; 			  *(line2 + Audio_Offset + 2) = SPACE;
; 			  input = preset_tally | SOURCE_CHANGE(assigns_input_source); // the input source has changed use analog information
; 			  
; 			  temp = input;
; 			  temp &= ~0xA9;
; 			  
; 			  if (temp == 0x02)
; 			  	 input_number = NO1;
; 			  else if (temp == 0x04)
; 			  	 input_number = NO2;
; 			  else if (temp == 0x10)
; 			  	 input_number = NO3;
; 			  else if (temp == 0x40)
; 			  	 input_number = NO4;
; 			  
; 			  PROCESS_ASSIGNS_OUTPUT();
; 			  break;*/
; 		
; 		input = preset_tally | MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
	lds R16,_mode5_input_source
	xcall _MODE5_SOURCE_CHANGE
	lds R2,_preset_tally
	or R2,R16
	sts _input,R2
	.dbline 3475
; 		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
; 			  
; 		
; 		//case ANALOG:
; 		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
	cpi R22,10
	breq L1303
X628:
	cpi R22,15
	breq L1303
X629:
	cpi R22,20
	breq X688
	xjmp L1300
X688:
X630:
L1303:
	.dbline 3475
	.dbline 3492
; 		  	 //if (mode5_setup == SET1)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 //else if (mode5_setup == SET2)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 //else if (mode5_setup == SET3)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			 
; 			 //*(line2 + Audio_Offset + 1) = SPACE;
; 			 //*(line2 + Audio_Offset + 2) = chA;
; 		  	 //*(line2 + Audio_Offset + 3) = chn;
; 		  	 //*(line2 + Audio_Offset + 4) = cha;
; 		  	 //*(line2 + Audio_Offset + 5) = chl;
; 		  	 //*(line2 + Audio_Offset + 6) = cho;
; 		  	 //*(line2 + Audio_Offset + 7) = chg;
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 			 
; 			 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3493
; 			 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3494
; 			 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3495
;  			 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1306
X631:
	.dbline 3496
; 	   		 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1306:
	.dbline 3497
; 			 if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1309
X632:
	.dbline 3498
; 	   		 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1309:
	.dbline 3499
; 			 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1312
X633:
	.dbline 3500
; 	   		 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1312:
	.dbline 3502
; 	
; 			 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3503
; 			 *(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3504
; 			 *(line2 + Audio_Offset + 6) = chN;
	ldi R24,78
	sts _line2+6,R24
	.dbline 3505
;  			 *(line2 + Audio_Offset + 7) = chL;
	ldi R24,76
	sts _line2+7,R24
	.dbline 3511
; 	
; 			 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3512
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3514
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1319
X634:
	.dbline 3515
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1301
L1319:
	.dbline 3516
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1321
X635:
	.dbline 3517
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1301
L1321:
	.dbline 3518
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1323
X636:
	.dbline 3519
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1301
L1323:
	.dbline 3520
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X689
	xjmp L1301
X689:
X637:
	.dbline 3521
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3522
; 			  }
	xjmp L1301
L1300:
	.dbline 3526
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	cpi R22,11
	breq L1330
X638:
	cpi R22,16
	breq L1330
X639:
	cpi R22,21
	breq X690
	xjmp L1327
X690:
X640:
L1330:
	.dbline 3526
	.dbline 3539
; 			  //if (mode5_setup == SET1)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			  //else if (mode5_setup == SET2)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			  //else if (mode5_setup == SET3)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  	 
; 			  //*(line2 + Audio_Offset + 1) = NO7;
; 			  //*(line2 + Audio_Offset + 2) = NO5;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3540
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3541
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3542
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1333
X641:
	.dbline 3543
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1333:
	.dbline 3544
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1336
X642:
	.dbline 3545
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1336:
	.dbline 3546
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1339
X643:
	.dbline 3547
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1339:
	.dbline 3549
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3550
; 			  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3551
; 			  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3552
;  			  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3577
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 0) = NO7;
; 			  //	 *(line2 + Audio_Offset + 1) = NO5;
; 			  //	 *(line2 + Audio_Offset + 2) = OMEGA;
; 			  //	 *(line2 + Audio_Offset + 3) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3578
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3580
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1346
X644:
	.dbline 3581
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1328
L1346:
	.dbline 3582
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1348
X645:
	.dbline 3583
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1328
L1348:
	.dbline 3584
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1350
X646:
	.dbline 3585
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1328
L1350:
	.dbline 3586
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X691
	xjmp L1328
X691:
X647:
	.dbline 3587
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3590
; 			  
; 			  //break;
; 			  }
	xjmp L1328
L1327:
	.dbline 3593
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	cpi R22,12
	breq L1357
X648:
	cpi R22,17
	breq L1357
X649:
	cpi R22,22
	breq X692
	xjmp L1354
X692:
X650:
L1357:
	.dbline 3593
	.dbline 3606
; 		 	  //if (mode5_setup == SET1)
; 			//	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 // 	 else if (mode5_setup == SET2)
; 			//	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 // 	 else if (mode5_setup == SET3)
; 			//	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  
; 			  //*(line2 + Audio_Offset + 1) = NO1;
; 			  //*(line2 + Audio_Offset + 2) = NO1;
; 			  //*(line2 + Audio_Offset + 3) = NO0;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3607
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3608
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3609
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1360
X651:
	.dbline 3610
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1360:
	.dbline 3611
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1363
X652:
	.dbline 3612
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1363:
	.dbline 3613
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1366
X653:
	.dbline 3614
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1366:
	.dbline 3616
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3617
; 			  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3618
; 			  *(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3619
;  			  *(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3637
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 4) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 5) = chL;
; 			  //	 *(line2 + Audio_Offset + 6) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 7) = chR;
; 			  //	 }
; 			  			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3638
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3640
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1373
X654:
	.dbline 3641
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1355
L1373:
	.dbline 3642
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1375
X655:
	.dbline 3643
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1355
L1375:
	.dbline 3644
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1377
X656:
	.dbline 3645
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1355
L1377:
	.dbline 3646
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X693
	xjmp L1355
X693:
X657:
	.dbline 3647
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3650
; 			  
; 			  //break;
; 			  }
	xjmp L1355
L1354:
	.dbline 3653
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	cpi R22,13
	breq L1384
X658:
	cpi R22,18
	breq L1384
X659:
	cpi R22,23
	breq X694
	xjmp L1381
X694:
X660:
L1384:
	.dbline 3653
	.dbline 3654
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1385
X661:
	.dbline 3654
	.dbline 3655
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3656
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3657
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3658
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1389
X662:
	.dbline 3659
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1390
L1389:
	.dbline 3660
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1392
X663:
	.dbline 3661
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1393
L1392:
	.dbline 3662
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1395
X664:
	.dbline 3663
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1395:
L1393:
L1390:
	.dbline 3664
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3665
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3666
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3667
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3668
; 			  	 }
	xjmp L1386
L1385:
	.dbline 3669
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1402
X665:
	.dbline 3669
	.dbline 3670
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3671
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3672
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3673
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1406
X666:
	.dbline 3674
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1407
L1406:
	.dbline 3675
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1409
X667:
	.dbline 3676
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1410
L1409:
	.dbline 3677
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1412
X668:
	.dbline 3678
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1412:
L1410:
L1407:
	.dbline 3680
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3681
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3682
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3683
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3684
; 				 }
L1402:
L1386:
	.dbline 3692
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
; //				 }
; 			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 3699
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3700
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3702
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1419
X669:
	.dbline 3703
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1382
L1419:
	.dbline 3704
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1421
X670:
	.dbline 3705
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1382
L1421:
	.dbline 3706
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1423
X671:
	.dbline 3707
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1382
L1423:
	.dbline 3708
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X695
	xjmp L1382
X695:
X672:
	.dbline 3709
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3712
; 			      
; 			  //break;
; 			  }
	xjmp L1382
L1381:
	.dbline 3715
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	cpi R22,14
	breq L1430
X673:
	cpi R22,19
	breq L1430
X674:
	cpi R22,24
	breq X696
	xjmp L1427
X696:
X675:
L1430:
	.dbline 3715
	.dbline 3716
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1431
X676:
	.dbline 3716
	.dbline 3717
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3718
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3719
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3720
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1435
X677:
	.dbline 3721
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1436
L1435:
	.dbline 3722
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1438
X678:
	.dbline 3723
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1439
L1438:
	.dbline 3724
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1441
X679:
	.dbline 3725
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1441:
L1439:
L1436:
	.dbline 3727
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3728
; 				 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3729
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3730
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3731
; 				 }
	xjmp L1432
L1431:
	.dbline 3732
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1448
X680:
	.dbline 3732
	.dbline 3733
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3734
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3735
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3736
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1452
X681:
	.dbline 3737
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1453
L1452:
	.dbline 3738
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1455
X682:
	.dbline 3739
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1456
L1455:
	.dbline 3740
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1458
X683:
	.dbline 3741
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1458:
L1456:
L1453:
	.dbline 3743
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3744
; 				 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3745
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3746
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3747
; 				 }
L1448:
L1432:
	.dbline 3755
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
; //				 }
;  			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 3762
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3763
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3765
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1465
X684:
	.dbline 3766
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1466
L1465:
	.dbline 3767
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1467
X685:
	.dbline 3768
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3769
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1469
X686:
	.dbline 3770
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1470
L1469:
	.dbline 3771
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1471
X687:
	.dbline 3772
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1471:
L1470:
L1468:
L1466:
	.dbline 3774
; 			     
; 			  }
L1427:
L1382:
L1355:
L1328:
L1301:
	.dbline -2
L1299:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 22 c
	.dbend
	.dbfunc e SAVE_MODE5_SOURCE _SAVE_MODE5_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE5_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 3779
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3782
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1474
X697:
	.dbline 3783
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1475
L1474:
	.dbline 3784
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1476
X698:
	.dbline 3785
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1477
L1476:
	.dbline 3786
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1478
X699:
	.dbline 3787
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1479
L1478:
	.dbline 3788
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1480
X700:
	.dbline 3789
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1480:
L1479:
L1477:
L1475:
	.dbline 3791
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1473:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE5_SOURCE_CHANGE _MODE5_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE5_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 3795
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3798
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1486
X701:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1487
X702:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1488
X703:
	xjmp L1483
L1486:
	.dbline 3800
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3801
; 			 break;
	xjmp L1484
L1487:
	.dbline 3803
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3804
; 			 break;
	xjmp L1484
L1488:
	.dbline 3806
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3807
; 			 break;
	xjmp L1484
L1483:
	.dbline 3809
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3810
; 			 }
L1484:
	.dbline 3811
;  return data;
	mov R16,R20
	.dbline -2
L1482:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
