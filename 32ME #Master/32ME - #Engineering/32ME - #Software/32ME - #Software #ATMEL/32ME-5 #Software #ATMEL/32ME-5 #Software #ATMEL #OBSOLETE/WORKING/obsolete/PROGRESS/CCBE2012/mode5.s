	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
_mode5_setup::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
	.dbsym e mode5_setup _mode5_setup c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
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
	.dbline 175
; #include "common.h"
; /*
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
; */
; 
; unsigned char SAVE_MODE5_SOURCE(unsigned char data);
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);
; unsigned char mode5_setup = SET1;
; unsigned char mode5_input_source;
; 
; /*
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
; 
; 
; 	 			
; /***************************************************************************/
; void MODE5_SOURCE_INCREMENT(void)
; {
	.dbline 176
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 178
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
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
	.dbline 178
L5:
	.dbline 180
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 180
	.dbline 181
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 182
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 183
; 			 }
	xjmp L3
L6:
	.dbline 184
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 184
	.dbline 185
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 186
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 187
; 			 }
	xjmp L3
L8:
	.dbline 188
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
X6:
	.dbline 188
	.dbline 189
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 190
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 191
; 			  }
	xjmp L3
L10:
	.dbline 192
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X8:
	.dbline 192
	.dbline 193
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 194
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 195
; 			  }
	xjmp L3
L12:
	.dbline 196
; 		 else{
	.dbline 197
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 198
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 199
; 			}
	.dbline 200
; 		 break;
	xjmp L3
L14:
	.dbline 203
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
X9:
	.dbline 203
	.dbline 204
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 205
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 206
; 			}
	xjmp L3
L15:
	.dbline 207
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
X11:
	.dbline 207
	.dbline 208
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 209
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 210
; 			 }
	xjmp L3
L17:
	.dbline 211
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
X12:
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
X13:
	.dbline 211
	.dbline 212
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 213
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 214
; 			 }
	xjmp L3
L19:
	.dbline 215
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_analog_available
	cpi R24,1
	brne L21
X15:
	.dbline 215
	.dbline 216
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 217
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 218
; 			 }
	xjmp L3
L21:
	.dbline 219
; 		 else{
	.dbline 220
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 221
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 222
; 			  }
	.dbline 223
; 		 break;
	xjmp L3
L23:
	.dbline 226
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
	.dbline 226
	.dbline 227
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 228
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 229
; 			  }
	xjmp L3
L24:
	.dbline 230
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
X18:
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
X19:
	.dbline 230
	.dbline 231
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 232
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 233
; 			  }
	xjmp L3
L26:
	.dbline 234
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
X20:
	lds R24,_analog_available
	cpi R24,1
	brne L28
X21:
	.dbline 234
	.dbline 235
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 236
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 237
; 			  }
	xjmp L3
L28:
	.dbline 238
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
X22:
	.dbline 238
	.dbline 239
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 240
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 241
; 			  }
	xjmp L3
L30:
	.dbline 242
; 		 else{
	.dbline 243
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 244
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 245
; 			 }
	.dbline 246
; 		 break;
	xjmp L3
L32:
	.dbline 249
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
	.dbline 249
	.dbline 250
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 251
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 252
; 			  }
	xjmp L3
L33:
	.dbline 253
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
X25:
	lds R24,_analog_available
	cpi R24,1
	brne L35
X26:
	.dbline 253
	.dbline 254
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 255
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 256
; 			  }
	xjmp L3
L35:
	.dbline 257
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
X27:
	.dbline 257
	.dbline 258
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 259
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 260
; 			 }
	xjmp L3
L37:
	.dbline 261
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
X28:
	.dbline 261
	.dbline 262
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 263
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 264
; 			  }
	xjmp L3
L39:
	.dbline 265
; 		 else{
	.dbline 266
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 267
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 268
; 			  }
	.dbline 269
; 		 break;
	xjmp L3
L41:
	.dbline 272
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
	.dbline 272
	.dbline 273
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 274
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 275
; 			  }
	xjmp L3
L42:
	.dbline 276
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
X31:
	.dbline 276
	.dbline 277
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 278
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 279
; 			 }
	xjmp L3
L44:
	.dbline 280
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
X32:
	.dbline 280
	.dbline 281
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 282
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 283
; 			  }
	xjmp L3
L46:
	.dbline 284
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
X33:
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
X34:
	.dbline 284
	.dbline 285
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 286
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 287
; 			  }
	xjmp L3
L48:
	.dbline 288
; 		 else{
	.dbline 289
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 290
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 291
; 			  }
	.dbline 292
; 		 break;
	xjmp L3
L50:
	.dbline 295
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
X35:
	.dbline 295
	.dbline 296
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 297
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 298
; 			 }
	xjmp L3
L51:
	.dbline 299
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
X36:
	.dbline 299
	.dbline 300
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 301
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 302
; 			  }			  
	xjmp L3
L53:
	.dbline 303
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
X37:
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
X38:
	.dbline 303
	.dbline 304
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 305
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 306
; 			  }
	xjmp L3
L55:
	.dbline 307
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
X39:
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
X40:
	.dbline 307
	.dbline 308
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 309
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 310
; 			  }
	xjmp L3
L57:
	.dbline 311
; 		 else{
	.dbline 312
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 313
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 314
; 			  }
	.dbline 315
; 		 break;
	xjmp L3
L59:
	.dbline 318
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
X41:
	.dbline 318
	.dbline 319
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 320
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 321
; 			 }
	xjmp L3
L60:
	.dbline 322
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
X42:
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
X43:
	.dbline 322
	.dbline 323
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 324
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 325
; 			  }
	xjmp L3
L62:
	.dbline 326
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
X44:
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
X45:
	.dbline 326
	.dbline 327
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 328
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 329
; 			  }
	xjmp L3
L64:
	.dbline 330
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
X46:
	lds R24,_analog_available
	cpi R24,1
	brne L66
X47:
	.dbline 330
	.dbline 331
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 332
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 333
; 			  }
	xjmp L3
L66:
	.dbline 334
; 		 else{
	.dbline 335
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 336
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 337
; 			  }
	.dbline 338
; 		 break;
	xjmp L3
L68:
	.dbline 341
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
	.dbline 341
	.dbline 342
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 343
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 344
; 			  }
	xjmp L3
L69:
	.dbline 345
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
X50:
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
X51:
	.dbline 345
	.dbline 346
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 347
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 348
; 			  }
	xjmp L3
L71:
	.dbline 349
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X52:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X53:
	.dbline 349
	.dbline 350
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 351
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 352
; 			  }
	xjmp L3
L73:
	.dbline 353
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X54:
	.dbline 353
	.dbline 354
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 355
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 356
; 			  }
	xjmp L3
L75:
	.dbline 357
; 		 else{
	.dbline 358
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 359
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 360
; 			 }
	.dbline 361
; 		 break;
	xjmp L3
L77:
	.dbline 365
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
	.dbline 365
	.dbline 366
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 367
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 368
; 			  }
	xjmp L3
L78:
	.dbline 369
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L80
X58:
	.dbline 369
	.dbline 370
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 371
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 372
; 			  }
	xjmp L3
L80:
	.dbline 373
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
X59:
	.dbline 373
	.dbline 374
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 375
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 376
; 			 }
	xjmp L3
L82:
	.dbline 377
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
X60:
	.dbline 377
	.dbline 378
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 379
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 380
; 			 }
	xjmp L3
L84:
	.dbline 381
; 		 else{
	.dbline 382
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 383
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 384
; 			  }
	.dbline 385
; 		 break;
	xjmp L3
L86:
	.dbline 388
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
	.dbline 388
	.dbline 389
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 390
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 391
; 			  }
	xjmp L3
L87:
	.dbline 392
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
X63:
	.dbline 392
	.dbline 393
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 394
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 395
; 			  }
	xjmp L3
L89:
	.dbline 396
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
X64:
	.dbline 396
	.dbline 397
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 398
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 399
; 			  }
	xjmp L3
L91:
	.dbline 400
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
X65:
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
X66:
	.dbline 400
	.dbline 401
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 402
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 403
; 			  }
	xjmp L3
L93:
	.dbline 404
; 		 else{
	.dbline 405
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 406
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 407
; 			  }
	.dbline 408
; 		 break;
	xjmp L3
L95:
	.dbline 411
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
X67:
	.dbline 411
	.dbline 412
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 413
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 414
; 			 }
	xjmp L3
L96:
	.dbline 415
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
X68:
	.dbline 415
	.dbline 416
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 417
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 418
; 			  }
	xjmp L3
L98:
	.dbline 419
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
X70:
	.dbline 419
	.dbline 420
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 421
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 422
; 			  }
	xjmp L3
L100:
	.dbline 423
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
X71:
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
X72:
	.dbline 423
	.dbline 424
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 425
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 426
; 			  }
	xjmp L3
L102:
	.dbline 427
; 		 else{
	.dbline 428
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 429
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 430
; 			  }
	.dbline 431
; 		 break;
	xjmp L3
L104:
	.dbline 434
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
X73:
	.dbline 434
	.dbline 435
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 436
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 437
; 			 }
	xjmp L3
L105:
	.dbline 438
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
X74:
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
X75:
	.dbline 438
	.dbline 439
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 440
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 441
; 			  }
	xjmp L3
L107:
	.dbline 442
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
X76:
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
X77:
	.dbline 442
	.dbline 443
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 444
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 445
; 			  }
	xjmp L3
L109:
	.dbline 446
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L111
X79:
	.dbline 446
	.dbline 447
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 448
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 449
; 			  }
	xjmp L3
L111:
	.dbline 450
; 		 else{
	.dbline 451
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 452
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 453
; 			  }
	.dbline 454
; 		 break;
	xjmp L3
L113:
	.dbline 457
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
	.dbline 457
	.dbline 458
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 459
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 460
; 			  }
	xjmp L3
L114:
	.dbline 461
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
X83:
	.dbline 461
	.dbline 462
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 463
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 464
; 			  }
	xjmp L3
L116:
	.dbline 465
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
X84:
	lds R24,_analog_available
	cpi R24,1
	brne L118
X85:
	.dbline 465
	.dbline 466
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 467
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 468
; 			  }
	xjmp L3
L118:
	.dbline 469
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
X86:
	.dbline 469
	.dbline 470
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 471
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 472
; 			 }
	xjmp L3
L120:
	.dbline 473
; 		 else{ 
	.dbline 474
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 475
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 476
; 			 }
	.dbline 477
; 		 break;
	xjmp L3
L122:
	.dbline 481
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
	.dbline 481
	.dbline 482
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 483
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 484
; 			  }
	xjmp L3
L123:
	.dbline 485
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
X89:
	lds R24,_analog_available
	cpi R24,1
	brne L125
X90:
	.dbline 485
	.dbline 486
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 487
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 488
; 			  }
	xjmp L3
L125:
	.dbline 489
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
X91:
	.dbline 489
	.dbline 490
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 491
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 492
; 			 }
	xjmp L3
L127:
	.dbline 493
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
X92:
	.dbline 493
	.dbline 494
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 495
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 496
; 			  }
	xjmp L3
L129:
	.dbline 497
; 		 else{
	.dbline 498
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 499
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 500
; 			  }
	.dbline 501
; 		 break;
	xjmp L3
L131:
	.dbline 504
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
	.dbline 504
	.dbline 505
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 506
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 507
; 			  }
	xjmp L3
L132:
	.dbline 508
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
X95:
	.dbline 508
	.dbline 509
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 510
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 511
; 			 }
	xjmp L3
L134:
	.dbline 512
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
X96:
	.dbline 512
	.dbline 513
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 514
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 515
; 			  }
	xjmp L3
L136:
	.dbline 516
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X97:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X98:
	.dbline 516
	.dbline 517
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 518
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 519
; 			  }
	xjmp L3
L138:
	.dbline 520
; 		 else{
	.dbline 521
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 522
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 523
; 			  }
	.dbline 524
; 		 break;
	xjmp L3
L2:
	.dbline 528
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 529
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
	.dbline 533
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 534
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 536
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
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
	.dbline 536
L145:
	.dbline 538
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
	.dbline 538
	.dbline 539
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 540
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 541
; 			  }
	xjmp L143
L146:
	.dbline 542
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X106:
	lds R24,_audio_source_max
	cpi R24,5
	brne L148
X107:
	.dbline 542
	.dbline 543
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 544
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 545
; 			  }
	xjmp L143
L148:
	.dbline 546
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L150
X108:
	.dbline 546
	.dbline 547
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 548
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 549
; 			  }
	xjmp L143
L150:
	.dbline 550
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L152
X109:
	.dbline 550
	.dbline 551
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 552
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 553
; 			 }
	xjmp L143
L152:
	.dbline 554
; 		 else{
	.dbline 555
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 556
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 557
; 			  }
	.dbline 558
; 		 break;
	xjmp L143
L154:
	.dbline 561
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
	.dbline 561
	.dbline 562
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 563
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 564
; 			  }
	xjmp L143
L155:
	.dbline 565
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L157
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
X113:
	.dbline 565
	.dbline 566
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 567
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 568
; 			  }
	xjmp L143
L157:
	.dbline 569
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L159
X115:
	.dbline 569
	.dbline 570
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 571
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 572
; 			  }
	xjmp L143
L159:
	.dbline 573
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L161
X116:
	.dbline 573
	.dbline 574
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 575
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 576
; 			  }
	xjmp L143
L161:
	.dbline 577
; 		 else{
	.dbline 578
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 579
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 580
; 			  }
	.dbline 581
; 		 break;
	xjmp L143
L163:
	.dbline 584
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L164
X117:
	.dbline 584
	.dbline 585
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 586
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 587
; 			  }
	xjmp L143
L164:
	.dbline 588
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L166
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L166
X119:
	.dbline 588
	.dbline 589
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 590
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 591
; 			  }
	xjmp L143
L166:
	.dbline 592
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
X120:
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
X121:
	.dbline 592
	.dbline 593
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 594
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 595
; 			  }
	xjmp L143
L168:
	.dbline 596
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X122:
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
X123:
	.dbline 596
	.dbline 597
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 598
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 599
; 			  }
	xjmp L143
L170:
	.dbline 600
; 		 else{
	.dbline 601
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 602
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 603
; 			 }
	.dbline 604
; 		 break;
	xjmp L143
L172:
	.dbline 607
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L173
X124:
	.dbline 607
	.dbline 608
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 609
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 610
; 			 }
	xjmp L143
L173:
	.dbline 611
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
X125:
	.dbline 611
	.dbline 612
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 613
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 614
; 			 }
	xjmp L143
L175:
	.dbline 615
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
X126:
	lds R24,_analog_available
	cpi R24,1
	brne L177
X127:
	.dbline 615
	.dbline 616
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 617
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 618
; 			  }
	xjmp L143
L177:
	.dbline 619
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L179
X128:
	lds R24,_audio_source_max
	cpi R24,5
	brne L179
X129:
	.dbline 619
	.dbline 620
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 621
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 622
; 			  }
	xjmp L143
L179:
	.dbline 623
; 		 else{
	.dbline 624
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 625
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 626
; 			  }
	.dbline 627
; 		 break;
	xjmp L143
L181:
	.dbline 630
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
	.dbline 630
	.dbline 631
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 632
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 633
; 			  }
	xjmp L143
L182:
	.dbline 634
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L184
X132:
	.dbline 634
	.dbline 635
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 636
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 637
; 			  }
	xjmp L143
L184:
	.dbline 638
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X133:
	.dbline 638
	.dbline 639
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 640
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 641
; 			 }
	xjmp L143
L186:
	.dbline 642
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L188
X134:
	lds R24,_analog_available
	cpi R24,1
	brne L188
X135:
	.dbline 642
	.dbline 643
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 644
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 645
; 			  }
	xjmp L143
L188:
	.dbline 646
; 		 else{
	.dbline 647
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 648
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 649
; 			  }
	.dbline 650
; 		 break;
	xjmp L143
L190:
	.dbline 653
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
	.dbline 653
	.dbline 654
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 655
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 656
; 			  }
	xjmp L143
L191:
	.dbline 657
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L193
X138:
	lds R24,_audio_source_max
	cpi R24,5
	brne L193
X139:
	.dbline 657
	.dbline 658
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 659
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 660
; 			  }
	xjmp L143
L193:
	.dbline 661
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L195
X140:
	.dbline 661
	.dbline 662
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 663
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 664
; 			  }
	xjmp L143
L195:
	.dbline 665
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L197
X141:
	.dbline 665
	.dbline 666
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 667
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 668
; 			  }
	xjmp L143
L197:
	.dbline 669
; 		 else{
	.dbline 670
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 671
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 672
; 			  }
	.dbline 673
; 		 break;
	xjmp L143
L199:
	.dbline 676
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
	.dbline 676
	.dbline 677
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 678
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 679
; 			  }
	xjmp L143
L200:
	.dbline 680
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L202
X144:
	lds R24,_audio_source_max
	cpi R24,5
	brne L202
X145:
	.dbline 680
	.dbline 681
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 682
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 683
; 			  }
	xjmp L143
L202:
	.dbline 684
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L204
X146:
	lds R24,_audio_source_max
	cpi R24,5
	brne L204
X147:
	.dbline 684
	.dbline 685
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 686
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 687
; 			  }
	xjmp L143
L204:
	.dbline 688
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L206
X148:
	.dbline 688
	.dbline 689
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 690
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 691
; 			  }
	xjmp L143
L206:
	.dbline 692
; 		 else{
	.dbline 693
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 694
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 695
; 			  }
	.dbline 696
; 		 break;
	xjmp L143
L208:
	.dbline 699
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L209
X149:
	.dbline 699
	.dbline 700
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 701
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 702
; 			  }
	xjmp L143
L209:
	.dbline 703
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X150:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X151:
	.dbline 703
	.dbline 704
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 705
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 706
; 			  }
	xjmp L143
L211:
	.dbline 707
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L213
X152:
	lds R24,_audio_source_max
	cpi R24,5
	brne L213
X153:
	.dbline 707
	.dbline 708
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 709
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 710
; 			  }
	xjmp L143
L213:
	.dbline 711
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L215
X154:
	lds R24,_audio_source_max
	cpi R24,5
	brne L215
X155:
	.dbline 711
	.dbline 712
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 713
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 714
; 			  }
	xjmp L143
L215:
	.dbline 715
; 		 else{
	.dbline 716
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 717
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 718
; 			 }
	.dbline 719
; 		 break;
	xjmp L143
L217:
	.dbline 723
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L218
X156:
	.dbline 723
	.dbline 724
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 725
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 726
; 			 }
	xjmp L143
L218:
	.dbline 727
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L220
X157:
	.dbline 727
	.dbline 728
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 729
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 730
; 			 }
	xjmp L143
L220:
	.dbline 731
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X158:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X159:
	.dbline 731
	.dbline 732
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 733
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 734
; 			  }
	xjmp L143
L222:
	.dbline 735
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L224
X160:
	lds R24,_audio_source_max
	cpi R24,5
	brne L224
X161:
	.dbline 735
	.dbline 736
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 737
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 738
; 			  }
	xjmp L143
L224:
	.dbline 739
; 		 else{
	.dbline 740
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 741
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 742
; 			  }
	.dbline 743
; 		 break;
	xjmp L143
L226:
	.dbline 746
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
	.dbline 746
	.dbline 747
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 748
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 749
; 			  }
	xjmp L143
L227:
	.dbline 750
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L229
X164:
	.dbline 750
	.dbline 751
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 752
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 753
; 			  }
	xjmp L143
L229:
	.dbline 754
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L231
X165:
	.dbline 754
	.dbline 755
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 756
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 757
; 			  }
	xjmp L143
L231:
	.dbline 758
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X167:
	.dbline 758
	.dbline 759
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 760
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 761
; 			  }
	xjmp L143
L233:
	.dbline 762
; 		 else{
	.dbline 763
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 764
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 765
; 			  }
	.dbline 766
; 		 break;
	xjmp L143
L235:
	.dbline 769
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
	.dbline 769
	.dbline 770
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 771
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 772
; 			  }
	xjmp L143
L236:
	.dbline 773
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L238
X170:
	lds R24,_audio_source_max
	cpi R24,5
	brne L238
X171:
	.dbline 773
	.dbline 774
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 775
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 776
; 			  }
	xjmp L143
L238:
	.dbline 777
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X172:
	.dbline 777
	.dbline 778
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 779
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 780
; 			  }
	xjmp L143
L240:
	.dbline 781
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L242
X173:
	.dbline 781
	.dbline 782
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 783
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 784
; 			  }
	xjmp L143
L242:
	.dbline 785
; 		 else{
	.dbline 786
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 787
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 788
; 			  }
	.dbline 789
; 		 break;
	xjmp L143
L244:
	.dbline 792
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
	.dbline 792
	.dbline 793
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 794
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 795
; 			  }
	xjmp L143
L245:
	.dbline 796
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L247
X176:
	lds R24,_audio_source_max
	cpi R24,5
	brne L247
X177:
	.dbline 796
	.dbline 797
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 798
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 799
; 			  }
	xjmp L143
L247:
	.dbline 800
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L249
X178:
	lds R24,_audio_source_max
	cpi R24,5
	brne L249
X179:
	.dbline 800
	.dbline 801
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 802
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 803
; 			  }
	xjmp L143
L249:
	.dbline 804
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L251
X180:
	.dbline 804
	.dbline 805
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 806
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 807
; 			  }
	xjmp L143
L251:
	.dbline 808
; 		 else{
	.dbline 809
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 810
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 811
; 			  } 
	.dbline 812
; 		 break;
	xjmp L143
L253:
	.dbline 815
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L254
X181:
	.dbline 815
	.dbline 816
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 817
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 818
; 			 }
	xjmp L143
L254:
	.dbline 819
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L256
X182:
	lds R24,_analog_available
	cpi R24,1
	brne L256
X183:
	.dbline 819
	.dbline 820
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 821
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 822
; 			  }
	xjmp L143
L256:
	.dbline 823
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L258
X184:
	lds R24,_audio_source_max
	cpi R24,5
	brne L258
X185:
	.dbline 823
	.dbline 824
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 825
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 826
; 			  }
	xjmp L143
L258:
	.dbline 827
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L260
X186:
	lds R24,_audio_source_max
	cpi R24,5
	brne L260
X187:
	.dbline 827
	.dbline 828
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 829
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 830
; 			  }
	xjmp L143
L260:
	.dbline 831
; 		 else{ 
	.dbline 832
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 833
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 834
; 			   }
	.dbline 835
; 		 break;
	xjmp L143
L262:
	.dbline 839
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L263
X188:
	.dbline 839
	.dbline 840
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 841
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 842
; 			 }
	xjmp L143
L263:
	.dbline 843
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L265
X189:
	.dbline 843
	.dbline 844
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 845
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 846
; 			 }
	xjmp L143
L265:
	.dbline 847
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L267
X190:
	lds R24,_analog_available
	cpi R24,1
	brne L267
X191:
	.dbline 847
	.dbline 848
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 849
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 850
; 			  }
	xjmp L143
L267:
	.dbline 851
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L269
X192:
	lds R24,_audio_source_max
	cpi R24,5
	brne L269
X193:
	.dbline 851
	.dbline 852
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 853
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 854
; 			  }
	xjmp L143
L269:
	.dbline 855
; 		 else{
	.dbline 856
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 857
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 858
; 			  }
	.dbline 859
; 		 break;
	xjmp L143
L271:
	.dbline 862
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
	.dbline 862
	.dbline 863
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 864
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 865
; 			  }
	xjmp L143
L272:
	.dbline 866
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L274
X196:
	.dbline 866
	.dbline 867
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 868
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 869
; 			  }
	xjmp L143
L274:
	.dbline 870
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L276
X197:
	.dbline 870
	.dbline 871
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 872
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 873
; 			 }
	xjmp L143
L276:
	.dbline 874
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L278
X198:
	lds R24,_analog_available
	cpi R24,1
	brne L278
X199:
	.dbline 874
	.dbline 875
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 876
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 877
; 			  }
	xjmp L143
L278:
	.dbline 878
; 		 else{
	.dbline 879
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 880
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 881
; 			  }
	.dbline 882
; 		 break;
	xjmp L143
L142:
	.dbline 886
; 		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 887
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
	.dbline 891
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 892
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
	.dbline 892
	.dbline 893
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X468
	xjmp L283
X468:
X204:
	.dbline 893
	.dbline 894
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
	.dbline 896
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 898
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 900
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L291
X215:
	.dbline 900
	.dbline 901
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 903
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 904
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 905
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 907
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L293
X216:
	.dbline 907
	.dbline 908
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 909
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 910
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 911
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 915
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L293:
	.dbline 916
; 		 }
L291:
	.dbline 918
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L295
X217:
	.dbline 918
	.dbline 919
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 921
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 922
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 923
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 925
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L297
X218:
	.dbline 925
	.dbline 926
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 927
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 928
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 929
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 933
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L297:
	.dbline 934
; 		  }
L295:
	.dbline 936
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L299
X219:
	.dbline 936
	.dbline 937
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 939
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 940
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 941
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 943
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L301
X220:
	.dbline 943
	.dbline 944
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 945
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 946
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 947
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 949
; 			   
; 			}
L301:
	.dbline 950
; 		 }
L299:
	.dbline 952
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L303
X221:
	.dbline 952
	.dbline 953
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 955
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 956
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 957
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 959
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L305
X222:
	.dbline 959
	.dbline 960
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 961
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 962
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 963
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 964
; 			}
L305:
	.dbline 965
; 		 }
L303:
	.dbline 969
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
	.dbline 969
	.dbline 970
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L309
X224:
	.dbline 970
	.dbline 971
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 972
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 973
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 975
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 977
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L311
X225:
	.dbline 977
	.dbline 978
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 979
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 980
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 981
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 982
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 983
; 			   	  }
L311:
	.dbline 984
; 		 	}
L309:
	.dbline 986
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L313
X226:
	.dbline 986
	.dbline 987
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 988
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 990
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 992
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 994
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L315
X227:
	.dbline 994
	.dbline 995
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 996
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 997
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 998
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 999
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1000
; 			   	  }
L315:
	.dbline 1001
; 		 	}
L313:
	.dbline 1003
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L317
X228:
	.dbline 1003
	.dbline 1004
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1005
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1007
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1009
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1011
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L319
X229:
	.dbline 1011
	.dbline 1012
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1013
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1014
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1015
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1016
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1017
; 			   	  }
L319:
	.dbline 1018
; 		 	}
L317:
	.dbline 1020
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L321
X230:
	.dbline 1020
	.dbline 1021
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1022
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1024
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1026
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1028
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L323
X231:
	.dbline 1028
	.dbline 1029
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1030
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1031
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1032
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1033
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1034
; 			   	  }
L323:
	.dbline 1035
; 		    }
L321:
	.dbline 1036
; 		   }
L307:
	.dbline 1038
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1039
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1041
; 		 
; 		 break;
	xjmp L288
L325:
	.dbline 1044
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1045
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1048
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1049
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1051
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L326
X232:
	.dbline 1051
	.dbline 1052
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1053
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1054
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1055
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L328
X233:
	lds R2,_preset_selector
	tst R2
	brne L328
X234:
	.dbline 1055
	.dbline 1056
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1057
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1058
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1059
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1060
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1061
; 			   	  }
	xjmp L329
L328:
	.dbline 1062
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
X235:
	lds R24,_preset_selector
	cpi R24,1
	brne L330
X236:
	.dbline 1062
	.dbline 1063
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1064
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1065
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1066
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1067
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1068
; 			 	  }
	xjmp L331
L330:
	.dbline 1069
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
X237:
	lds R24,_preset_selector
	cpi R24,2
	brne L332
X238:
	.dbline 1069
	.dbline 1070
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1071
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1072
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1073
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1074
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1075
; 			 	  }
	xjmp L333
L332:
	.dbline 1076
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
X239:
	lds R24,_preset_selector
	cpi R24,3
	brne L334
X240:
	.dbline 1076
	.dbline 1077
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1078
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1079
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1080
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1081
; 			   	  }
	xjmp L335
L334:
	.dbline 1082
; 			   else{
	.dbline 1083
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1084
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1085
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1086
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1087
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1088
; 			   	  }
L335:
L333:
L331:
L329:
	.dbline 1089
; 		 	}
L326:
	.dbline 1090
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L336
X241:
	.dbline 1090
	.dbline 1091
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1092
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1093
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1095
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
	.dbline 1095
	.dbline 1096
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1097
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1098
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1099
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1100
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1101
; 			   	  }
	xjmp L339
L338:
	.dbline 1102
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
X244:
	lds R24,_preset_selector
	cpi R24,1
	brne L340
X245:
	.dbline 1102
	.dbline 1103
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1104
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1105
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1106
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1107
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1108
; 			   	  }
	xjmp L341
L340:
	.dbline 1109
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
X246:
	lds R24,_preset_selector
	cpi R24,2
	brne L342
X247:
	.dbline 1109
	.dbline 1110
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1111
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1112
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1113
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1114
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1115
; 			   	  }
	xjmp L343
L342:
	.dbline 1116
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
X248:
	lds R24,_preset_selector
	cpi R24,3
	brne L344
X249:
	.dbline 1116
	.dbline 1117
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1118
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1119
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1120
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1121
; 			   	  }
	xjmp L345
L344:
	.dbline 1122
; 			   else{
	.dbline 1123
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1124
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1125
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1126
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1127
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1128
; 			   	  }
L345:
L343:
L341:
L339:
	.dbline 1129
; 		 	}
L336:
	.dbline 1130
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L346
X250:
	.dbline 1130
	.dbline 1131
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1132
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1133
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1135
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
	.dbline 1135
	.dbline 1136
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1137
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1138
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1139
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1140
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1141
; 			   	  }
	xjmp L349
L348:
	.dbline 1142
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
X253:
	lds R24,_preset_selector
	cpi R24,1
	brne L350
X254:
	.dbline 1142
	.dbline 1143
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1144
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1145
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1146
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1147
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1148
; 			   	  }
	xjmp L351
L350:
	.dbline 1149
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
X255:
	lds R24,_preset_selector
	cpi R24,2
	brne L352
X256:
	.dbline 1149
	.dbline 1150
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1151
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1152
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1153
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1154
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1155
; 			   	  }
	xjmp L353
L352:
	.dbline 1156
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
X257:
	lds R24,_preset_selector
	cpi R24,3
	brne L354
X258:
	.dbline 1156
	.dbline 1157
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1158
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1159
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1160
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1161
; 			   	  }
	xjmp L355
L354:
	.dbline 1162
; 			   else{
	.dbline 1163
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1164
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1165
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1166
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1167
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1168
; 			   	  }
L355:
L353:
L351:
L349:
	.dbline 1169
; 		 	}
L346:
	.dbline 1170
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L356
X259:
	.dbline 1170
	.dbline 1171
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1172
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1173
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1175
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
	.dbline 1175
	.dbline 1176
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1177
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1178
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1179
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1180
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1181
; 			   	  }
	xjmp L359
L358:
	.dbline 1182
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
X262:
	lds R24,_preset_selector
	cpi R24,1
	brne L360
X263:
	.dbline 1182
	.dbline 1183
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1184
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1185
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1186
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1187
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1188
; 			   	  }
	xjmp L361
L360:
	.dbline 1189
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
X264:
	lds R24,_preset_selector
	cpi R24,2
	brne L362
X265:
	.dbline 1189
	.dbline 1190
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1191
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1192
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1193
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1194
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1195
; 			   	  }
	xjmp L363
L362:
	.dbline 1196
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
X266:
	lds R24,_preset_selector
	cpi R24,3
	brne L364
X267:
	.dbline 1196
	.dbline 1197
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1198
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1199
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1200
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1201
; 			   	  }
	xjmp L365
L364:
	.dbline 1202
; 			   else{
	.dbline 1203
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1204
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1205
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1206
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1207
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1208
; 			   	  }
L365:
L363:
L361:
L359:
	.dbline 1209
; 		    }
L356:
	.dbline 1213
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L366
X268:
	.dbline 1213
	.dbline 1215
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1216
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1217
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1218
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1219
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1220
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1222
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1224
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L368
X269:
	.dbline 1224
	.dbline 1225
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1226
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1227
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1228
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1229
; 			   }
L368:
	.dbline 1230
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1231
; 		 }
L366:
	.dbline 1232
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L370
X270:
	.dbline 1232
	.dbline 1234
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1235
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1236
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1237
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1238
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1239
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1241
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1243
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L372
X271:
	.dbline 1243
	.dbline 1244
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1245
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1246
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1247
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1248
; 			   }
L372:
	.dbline 1249
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1250
; 		 }
L370:
	.dbline 1251
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L374
X272:
	.dbline 1251
	.dbline 1253
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1254
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1255
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1256
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1257
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1258
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1260
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1262
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L376
X273:
	.dbline 1262
	.dbline 1263
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1264
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1265
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1266
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1267
; 			   }
L376:
	.dbline 1268
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1269
; 		 }
L374:
	.dbline 1270
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L378
X274:
	.dbline 1270
	.dbline 1272
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1273
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1274
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1275
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1276
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1277
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1279
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1281
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L380
X275:
	.dbline 1281
	.dbline 1282
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1283
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1284
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1285
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1286
; 			   }
L380:
	.dbline 1287
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1288
; 		 }
L378:
	.dbline 1289
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1290
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1292
; 		 
; 		 break;
	xjmp L288
L382:
	.dbline 1295
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1297
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1299
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L383
X276:
	.dbline 1299
	.dbline 1300
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1301
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1302
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1303
; 			}
L383:
	.dbline 1305
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L385
X277:
	.dbline 1305
	.dbline 1306
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1307
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1308
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1309
; 			}
L385:
	.dbline 1311
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L387
X278:
	.dbline 1311
	.dbline 1312
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1313
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1314
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1315
; 			}
L387:
	.dbline 1317
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L389
X279:
	.dbline 1317
	.dbline 1318
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1319
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1320
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1321
; 			}
L389:
	.dbline 1323
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1325
; 		 		  
; 		 break;
	xjmp L288
L396:
	.dbline 1348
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
	.dbline 1350
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1352
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L397
X280:
	.dbline 1352
	.dbline 1353
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1354
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1355
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1356
; 			}
L397:
	.dbline 1357
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L399
X281:
	.dbline 1357
	.dbline 1358
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1359
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1360
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1361
; 			}
L399:
	.dbline 1362
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L401
X282:
	.dbline 1362
	.dbline 1363
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1364
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1365
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1366
; 			}
L401:
	.dbline 1367
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L403
X283:
	.dbline 1367
	.dbline 1368
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1369
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1370
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1371
; 			}
L403:
	.dbline 1373
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1375
; 		 		  
; 		 break;
	xjmp L288
L287:
	.dbline 1379
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1380
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1382
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1384
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X478
	xjmp L405
X478:
X284:
	.dbline 1384
	.dbline 1385
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L407
X285:
	.dbline 1385
	.dbline 1386
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1387
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1389
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1391
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1392
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L409
X286:
	.dbline 1392
	.dbline 1393
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1394
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1395
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1396
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1397
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1398
; 			   	  }
L409:
	.dbline 1399
; 		 	}
L407:
	.dbline 1400
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L411
X287:
	.dbline 1400
	.dbline 1401
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1402
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1405
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1407
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1408
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L413
X288:
	.dbline 1408
	.dbline 1409
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1410
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1411
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1412
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1413
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1414
; 			   	  }
L413:
	.dbline 1415
; 		 	}
L411:
	.dbline 1416
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L415
X289:
	.dbline 1416
	.dbline 1417
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1418
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1421
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1423
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1424
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L417
X290:
	.dbline 1424
	.dbline 1425
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1426
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1427
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1428
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1429
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1430
; 			   	  }
L417:
	.dbline 1431
; 		 	}
L415:
	.dbline 1432
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L419
X291:
	.dbline 1432
	.dbline 1433
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1434
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1437
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1439
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1440
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L421
X292:
	.dbline 1440
	.dbline 1441
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1442
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1443
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1444
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1445
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1446
; 			   	  }
L421:
	.dbline 1447
; 		    }
L419:
	.dbline 1448
;  		  }
L405:
	.dbline 1450
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L423
X293:
	.dbline 1450
	.dbline 1451
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1454
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1455
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1456
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1457
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1459
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1461
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L425
X294:
	.dbline 1461
	.dbline 1462
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1463
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1464
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1465
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1466
; 			   }
L425:
	.dbline 1467
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1468
; 		 }
L423:
	.dbline 1469
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L427
X295:
	.dbline 1469
	.dbline 1470
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1472
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1476
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1477
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1478
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1479
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1480
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L429
X296:
	.dbline 1480
	.dbline 1481
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1482
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1483
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1484
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1485
; 			   }
L429:
	.dbline 1486
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1487
; 		 }
L427:
	.dbline 1488
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L431
X297:
	.dbline 1488
	.dbline 1489
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1491
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1495
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1496
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1497
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1498
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1499
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L433
X298:
	.dbline 1499
	.dbline 1500
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1501
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1502
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1503
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1504
; 			   }
L433:
	.dbline 1505
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1506
; 		 }
L431:
	.dbline 1507
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L435
X299:
	.dbline 1507
	.dbline 1508
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1510
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1514
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1515
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1516
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1517
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1518
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L437
X300:
	.dbline 1518
	.dbline 1519
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1520
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1521
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1522
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1523
; 			   }
L437:
	.dbline 1524
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1525
; 		 }
L435:
	.dbline 1526
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1527
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1528
; 	  }
L288:
	.dbline 1529
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 1530
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1531
;  	 }
	.dbline 1532
;    }
	xjmp L283
L282:
	.dbline 1534
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X479
	xjmp L441
X479:
X301:
	.dbline 1534
	.dbline 1535
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X480
	xjmp L443
X480:
X302:
	.dbline 1535
	.dbline 1536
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
	.dbline 1539
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1541
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1543
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L449
X313:
	.dbline 1543
	.dbline 1544
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1545
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1546
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1548
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L451
X314:
	.dbline 1548
	.dbline 1549
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1550
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1551
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1552
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1556
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L451:
	.dbline 1557
; 		 }
L449:
	.dbline 1558
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L453
X315:
	.dbline 1558
	.dbline 1559
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1560
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1561
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1563
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L455
X316:
	.dbline 1563
	.dbline 1564
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1565
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1566
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1567
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1571
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L455:
	.dbline 1572
; 		  }
L453:
	.dbline 1573
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L457
X317:
	.dbline 1573
	.dbline 1574
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1575
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1576
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1578
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L459
X318:
	.dbline 1578
	.dbline 1579
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1580
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1581
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1582
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1583
; 			}
L459:
	.dbline 1584
; 		 }
L457:
	.dbline 1585
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L461
X319:
	.dbline 1585
	.dbline 1586
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1587
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1588
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1590
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L463
X320:
	.dbline 1590
	.dbline 1591
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1592
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1593
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1594
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1595
; 			}
L463:
	.dbline 1596
; 		 }
L461:
	.dbline 1602
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L465
X321:
	.dbline 1602
	.dbline 1603
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1604
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1607
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1609
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L467
X322:
	.dbline 1609
	.dbline 1610
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1611
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1612
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1613
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1614
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1615
; 			   	  }
	xjmp L468
L467:
	.dbline 1616
; 			   else{
	.dbline 1617
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1618
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1619
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1620
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1621
; 			   	  }
L468:
	.dbline 1622
; 		 	}
L465:
	.dbline 1623
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L469
X323:
	.dbline 1623
	.dbline 1624
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1625
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1628
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1630
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L471
X324:
	.dbline 1630
	.dbline 1631
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1632
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1633
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1634
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1635
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1636
; 			   	  }
	xjmp L472
L471:
	.dbline 1637
; 			   else{
	.dbline 1638
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1639
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1640
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1641
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1642
; 			   	  }
L472:
	.dbline 1643
; 		 	}
L469:
	.dbline 1644
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L473
X325:
	.dbline 1644
	.dbline 1645
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1646
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1649
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1651
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L475
X326:
	.dbline 1651
	.dbline 1652
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1653
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1654
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1655
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1656
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1657
; 			   	  }
	xjmp L476
L475:
	.dbline 1658
; 			   else{
	.dbline 1659
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1660
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1661
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1662
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1663
; 			   	  }
L476:
	.dbline 1664
; 		 	}
L473:
	.dbline 1665
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L477
X327:
	.dbline 1665
	.dbline 1666
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1667
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1670
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1672
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L479
X328:
	.dbline 1672
	.dbline 1673
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1674
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1675
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1676
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1677
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1678
; 			   	  }
	xjmp L480
L479:
	.dbline 1679
; 			   else{
	.dbline 1680
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1681
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1682
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1683
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1684
; 			   	  }
L480:
	.dbline 1685
; 		    }
L477:
	.dbline 1687
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1688
; 		 break;
	xjmp L446
L481:
	.dbline 1691
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1692
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1696
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1697
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1699
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L482
X329:
	.dbline 1699
	.dbline 1700
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1701
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L484
X330:
	.dbline 1701
	.dbline 1702
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1703
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1704
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1705
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1706
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1707
; 			   }
	xjmp L485
L484:
	.dbline 1708
; 			else{
	.dbline 1709
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1710
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1711
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1712
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1713
; 			   }
L485:
	.dbline 1714
; 		 }
L482:
	.dbline 1715
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L486
X331:
	.dbline 1715
	.dbline 1716
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1717
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L488
X332:
	.dbline 1717
	.dbline 1718
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1719
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1720
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1721
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1722
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1723
; 			   }
	xjmp L489
L488:
	.dbline 1724
; 			else{
	.dbline 1725
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1726
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1727
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1728
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1729
; 			   }
L489:
	.dbline 1730
; 		 }
L486:
	.dbline 1731
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L490
X333:
	.dbline 1731
	.dbline 1732
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1733
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L492
X334:
	.dbline 1733
	.dbline 1734
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1735
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1736
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1737
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1738
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1739
; 			   }
	xjmp L493
L492:
	.dbline 1740
; 			else{
	.dbline 1741
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1742
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1743
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1744
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1745
; 			   }
L493:
	.dbline 1746
; 		 }
L490:
	.dbline 1747
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L494
X335:
	.dbline 1747
	.dbline 1748
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1749
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L496
X336:
	.dbline 1749
	.dbline 1750
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1751
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1752
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1753
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1754
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1755
; 			   }
	xjmp L497
L496:
	.dbline 1756
; 			else{
	.dbline 1757
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1758
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1759
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1760
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1761
; 			   }
L497:
	.dbline 1762
; 		 }
L494:
	.dbline 1766
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L498
X337:
	.dbline 1766
	.dbline 1768
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1770
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1772
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1774
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L500
X338:
	.dbline 1774
	.dbline 1775
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1776
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1777
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1778
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1782
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L500:
	.dbline 1783
; 		 }
L498:
	.dbline 1784
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L502
X339:
	.dbline 1784
	.dbline 1786
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1788
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1791
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1792
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L504
X340:
	.dbline 1792
	.dbline 1793
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1794
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1795
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1796
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1800
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L504:
	.dbline 1801
; 		  }
L502:
	.dbline 1802
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L506
X341:
	.dbline 1802
	.dbline 1804
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1806
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1809
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1810
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L508
X342:
	.dbline 1810
	.dbline 1811
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1812
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1813
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1814
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1815
; 			   }
L508:
	.dbline 1816
; 		 }
L506:
	.dbline 1817
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L510
X343:
	.dbline 1817
	.dbline 1819
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1821
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1824
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1825
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L512
X344:
	.dbline 1825
	.dbline 1826
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1827
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1828
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1829
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1830
; 			   }
L512:
	.dbline 1831
; 		 }
L510:
	.dbline 1832
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1833
; 		 break;
	xjmp L446
L514:
	.dbline 1836
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1838
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1840
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L515
X345:
	.dbline 1840
	.dbline 1841
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1842
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1843
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1844
; 			}
L515:
	.dbline 1846
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L517
X346:
	.dbline 1846
	.dbline 1847
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1848
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1849
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1850
; 			}
L517:
	.dbline 1852
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L519
X347:
	.dbline 1852
	.dbline 1853
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1854
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1855
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1856
; 			}
L519:
	.dbline 1858
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L521
X348:
	.dbline 1858
	.dbline 1859
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1860
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1861
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1862
; 			}
L521:
	.dbline 1864
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1866
; 		 		  
; 		 break;
	xjmp L446
L528:
	.dbline 1889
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
	.dbline 1891
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1893
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L529
X349:
	.dbline 1893
	.dbline 1894
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1895
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1896
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1897
; 			}
L529:
	.dbline 1898
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L531
X350:
	.dbline 1898
	.dbline 1899
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1900
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1901
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1902
; 			}
L531:
	.dbline 1903
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L533
X351:
	.dbline 1903
	.dbline 1904
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1905
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1906
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1907
; 			}
L533:
	.dbline 1908
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L535
X352:
	.dbline 1908
	.dbline 1909
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1910
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1911
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1912
; 			}
L535:
	.dbline 1914
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1916
; 		 		  
; 		 break;
	xjmp L446
L445:
	.dbline 1920
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1921
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1923
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1927
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L537
X353:
	.dbline 1927
	.dbline 1928
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1929
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1931
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1933
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1934
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1936
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L539
X354:
	.dbline 1936
	.dbline 1937
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1938
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1939
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1940
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1941
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1943
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1944
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1945
; 				  }
	xjmp L540
L539:
	.dbline 1946
; 			   else{
	.dbline 1947
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1948
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1949
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1950
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1951
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1953
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1955
; 		 
; 				  }
L540:
	.dbline 1956
; 		 	}
L537:
	.dbline 1957
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L541
X355:
	.dbline 1957
	.dbline 1958
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1959
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1960
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1961
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1963
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1964
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 1966
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L543
X356:
	.dbline 1966
	.dbline 1967
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1968
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1969
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1970
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1971
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1973
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1974
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1975
; 				  }
	xjmp L544
L543:
	.dbline 1976
; 			   else{
	.dbline 1977
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1978
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1979
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1980
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1981
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1983
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1985
; 		 	   
; 				  }
L544:
	.dbline 1986
; 		 	}
L541:
	.dbline 1987
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L545
X357:
	.dbline 1987
	.dbline 1988
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1989
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1990
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1991
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1993
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1994
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 1996
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L547
X358:
	.dbline 1996
	.dbline 1997
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1998
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1999
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2000
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2001
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2003
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2004
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2005
; 				  }
	xjmp L548
L547:
	.dbline 2006
; 			   else{
	.dbline 2007
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2008
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2009
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2010
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2011
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2013
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2015
; 		 	   
; 				  }
L548:
	.dbline 2016
; 		 	}
L545:
	.dbline 2017
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L549
X359:
	.dbline 2017
	.dbline 2018
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2019
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2020
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2021
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2023
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2024
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2026
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L551
X360:
	.dbline 2026
	.dbline 2027
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2028
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2029
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2030
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2031
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2033
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2034
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2035
; 				  }
	xjmp L552
L551:
	.dbline 2036
; 			   else{
	.dbline 2037
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2038
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2039
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2040
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2041
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2043
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2045
; 		 	   
; 				  }
L552:
	.dbline 2046
; 		    }
L549:
	.dbline 2048
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L553
X361:
	.dbline 2048
	.dbline 2049
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2050
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2051
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2052
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2053
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2055
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2057
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L555
X362:
	.dbline 2057
	.dbline 2058
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2059
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2060
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2061
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2065
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L555:
	.dbline 2066
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2067
; 		 }
L553:
	.dbline 2068
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L557
X363:
	.dbline 2068
	.dbline 2069
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2071
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2073
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2074
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2075
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2076
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2078
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L559
X364:
	.dbline 2078
	.dbline 2079
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2080
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2081
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2082
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2086
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L559:
	.dbline 2087
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2088
; 		 }
L557:
	.dbline 2089
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L561
X365:
	.dbline 2089
	.dbline 2090
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2092
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2094
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2095
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2096
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2097
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2099
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L563
X366:
	.dbline 2099
	.dbline 2100
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2101
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2102
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2103
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2104
; 			   }
L563:
	.dbline 2105
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2106
; 		 }
L561:
	.dbline 2107
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L565
X367:
	.dbline 2107
	.dbline 2108
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2110
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2112
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2113
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2114
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2115
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2117
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L567
X368:
	.dbline 2117
	.dbline 2118
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2119
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2120
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2121
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2122
; 			   }
L567:
	.dbline 2123
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2124
; 		 }
L565:
	.dbline 2125
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R20,_screen
	cpi R20,11
	breq L569
X369:
	cpi R20,12
	breq L569
X370:
	.dbline 2126
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L569:
	.dbline 2127
; 	  }
L446:
	.dbline 2128
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R12,R16
	out 0x1b,R16
	.dbline 2129
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2130
;      }
L443:
	.dbline 2131
;    }
L441:
L283:
	.dbline 2133
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X489
	xjmp L573
X489:
X371:
	.dbline 2133
	.dbline 2134
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X490
	xjmp L575
X490:
X372:
	.dbline 2134
	.dbline 2135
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
	.dbline 2137
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2139
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2141
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L581
X383:
	.dbline 2141
	.dbline 2142
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2144
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2145
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2146
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2148
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L583
X384:
	.dbline 2148
	.dbline 2149
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2150
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2151
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2152
; 			}
L583:
	.dbline 2153
; 		 }
L581:
	.dbline 2155
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L585
X385:
	.dbline 2155
	.dbline 2156
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2158
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2159
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2160
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2162
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L587
X386:
	.dbline 2162
	.dbline 2163
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2164
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2165
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2166
; 			}
L587:
	.dbline 2167
; 		  }
L585:
	.dbline 2169
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L589
X387:
	.dbline 2169
	.dbline 2170
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2172
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2173
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2174
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2176
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L591
X388:
	.dbline 2176
	.dbline 2177
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2178
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2179
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2180
; 			}
L591:
	.dbline 2181
; 		 }
L589:
	.dbline 2183
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L593
X389:
	.dbline 2183
	.dbline 2184
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2186
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2187
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2188
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2190
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L595
X390:
	.dbline 2190
	.dbline 2191
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2192
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2193
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2194
; 			}
L595:
	.dbline 2195
; 		 }
L593:
	.dbline 2201
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L597
X391:
	.dbline 2201
	.dbline 2202
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2203
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2204
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2206
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2208
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L599
X392:
	.dbline 2208
	.dbline 2209
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2210
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2211
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2212
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2213
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2214
; 			   	  }
L599:
	.dbline 2215
; 		 	}
L597:
	.dbline 2217
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L601
X393:
	.dbline 2217
	.dbline 2218
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2219
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2221
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2223
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2225
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L603
X394:
	.dbline 2225
	.dbline 2226
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2227
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2228
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2229
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2230
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2231
; 			   	  }
L603:
	.dbline 2232
; 		 	}
L601:
	.dbline 2234
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L605
X395:
	.dbline 2234
	.dbline 2235
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2236
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2238
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2240
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2242
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L607
X396:
	.dbline 2242
	.dbline 2243
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2244
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2245
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2246
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2247
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2248
; 			   	  }
L607:
	.dbline 2249
; 		 	}
L605:
	.dbline 2251
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L609
X397:
	.dbline 2251
	.dbline 2252
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2253
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2255
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2257
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2259
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L611
X398:
	.dbline 2259
	.dbline 2260
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2261
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2262
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2263
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2264
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2265
; 			   	  }
L611:
	.dbline 2266
; 		    }
L609:
	.dbline 2268
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2269
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2271
; 		 
; 		 break;
	xjmp L578
L613:
	.dbline 2274
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2275
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2278
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2279
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2281
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L614
X399:
	.dbline 2281
	.dbline 2282
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2283
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2284
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2285
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L616
X400:
	lds R2,_preset_selector
	tst R2
	brne L616
X401:
	.dbline 2285
	.dbline 2286
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2287
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2288
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2289
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2290
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2291
; 			   	  }
	xjmp L617
L616:
	.dbline 2292
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
X402:
	lds R24,_preset_selector
	cpi R24,1
	brne L618
X403:
	.dbline 2292
	.dbline 2293
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2294
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2295
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2296
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2297
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2298
; 			 	  }
	xjmp L619
L618:
	.dbline 2299
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
X404:
	lds R24,_preset_selector
	cpi R24,2
	brne L620
X405:
	.dbline 2299
	.dbline 2300
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2301
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2302
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2303
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2304
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2305
; 			 	  }
	xjmp L621
L620:
	.dbline 2306
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
X406:
	lds R24,_preset_selector
	cpi R24,3
	brne L622
X407:
	.dbline 2306
	.dbline 2307
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2308
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2309
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2310
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2311
; 			   	  }
	xjmp L623
L622:
	.dbline 2312
; 			   else{
	.dbline 2313
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2314
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2315
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2316
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2317
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2318
; 			   	  }
L623:
L621:
L619:
L617:
	.dbline 2319
; 		 	}
L614:
	.dbline 2320
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L624
X408:
	.dbline 2320
	.dbline 2321
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2322
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2323
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2325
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
	.dbline 2325
	.dbline 2326
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2327
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2328
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2329
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2330
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2331
; 			   	  }
	xjmp L627
L626:
	.dbline 2332
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
X411:
	lds R24,_preset_selector
	cpi R24,1
	brne L628
X412:
	.dbline 2332
	.dbline 2333
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2334
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2335
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2336
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2337
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2338
; 			   	  }
	xjmp L629
L628:
	.dbline 2339
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
X413:
	lds R24,_preset_selector
	cpi R24,2
	brne L630
X414:
	.dbline 2339
	.dbline 2340
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2341
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2342
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2343
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2344
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2345
; 			   	  }
	xjmp L631
L630:
	.dbline 2346
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
X415:
	lds R24,_preset_selector
	cpi R24,3
	brne L632
X416:
	.dbline 2346
	.dbline 2347
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2348
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2349
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2350
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2351
; 			   	  }
	xjmp L633
L632:
	.dbline 2352
; 			   else{
	.dbline 2353
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2354
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2355
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2356
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2357
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2358
; 			   	  }
L633:
L631:
L629:
L627:
	.dbline 2359
; 		 	}
L624:
	.dbline 2360
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L634
X417:
	.dbline 2360
	.dbline 2361
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2362
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2363
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2365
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
	.dbline 2365
	.dbline 2366
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2367
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2368
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2369
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2370
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2371
; 			   	  }
	xjmp L637
L636:
	.dbline 2372
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
X420:
	lds R24,_preset_selector
	cpi R24,1
	brne L638
X421:
	.dbline 2372
	.dbline 2373
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2374
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2375
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2376
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2377
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2378
; 			   	  }
	xjmp L639
L638:
	.dbline 2379
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
X422:
	lds R24,_preset_selector
	cpi R24,2
	brne L640
X423:
	.dbline 2379
	.dbline 2380
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2381
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2382
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2383
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2384
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2385
; 			   	  }
	xjmp L641
L640:
	.dbline 2386
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
X424:
	lds R24,_preset_selector
	cpi R24,3
	brne L642
X425:
	.dbline 2386
	.dbline 2387
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2388
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2389
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2390
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2391
; 			   	  }
	xjmp L643
L642:
	.dbline 2392
; 			   else{
	.dbline 2393
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2394
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2395
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2396
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2397
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2398
; 			   	  }
L643:
L641:
L639:
L637:
	.dbline 2399
; 		 	}
L634:
	.dbline 2400
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L644
X426:
	.dbline 2400
	.dbline 2401
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2402
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2403
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2405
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
	.dbline 2405
	.dbline 2406
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2407
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2408
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2409
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2410
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2411
; 			   	  }
	xjmp L647
L646:
	.dbline 2412
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
X429:
	lds R24,_preset_selector
	cpi R24,1
	brne L648
X430:
	.dbline 2412
	.dbline 2413
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2414
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2415
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2416
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2417
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2418
; 			   	  }
	xjmp L649
L648:
	.dbline 2419
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
X431:
	lds R24,_preset_selector
	cpi R24,2
	brne L650
X432:
	.dbline 2419
	.dbline 2420
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2421
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2422
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2423
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2424
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2425
; 			   	  }
	xjmp L651
L650:
	.dbline 2426
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
X433:
	lds R24,_preset_selector
	cpi R24,3
	brne L652
X434:
	.dbline 2426
	.dbline 2427
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2428
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2429
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2430
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2431
; 			   	  }
	xjmp L653
L652:
	.dbline 2432
; 			   else{
	.dbline 2433
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2434
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2435
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2436
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2437
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2438
; 			   	  }
L653:
L651:
L649:
L647:
	.dbline 2439
; 		    }
L644:
	.dbline 2443
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L654
X435:
	.dbline 2443
	.dbline 2445
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2446
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2447
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2448
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2449
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2450
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2452
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2454
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L656
X436:
	.dbline 2454
	.dbline 2455
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2456
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2457
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2458
; 			   }
L656:
	.dbline 2459
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2460
; 		 }
L654:
	.dbline 2461
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L658
X437:
	.dbline 2461
	.dbline 2463
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2464
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2465
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2466
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2467
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2468
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2470
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2472
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L660
X438:
	.dbline 2472
	.dbline 2473
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2474
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2475
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2476
; 			   }
L660:
	.dbline 2477
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2478
; 		 }
L658:
	.dbline 2479
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L662
X439:
	.dbline 2479
	.dbline 2481
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2482
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2483
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2484
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2485
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2486
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2488
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2490
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L664
X440:
	.dbline 2490
	.dbline 2491
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2492
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2493
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2494
; 			   }
L664:
	.dbline 2495
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2496
; 		 }
L662:
	.dbline 2497
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L666
X441:
	.dbline 2497
	.dbline 2499
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2500
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2501
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2502
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2503
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2504
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2506
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2508
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L668
X442:
	.dbline 2508
	.dbline 2509
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2510
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2511
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2512
; 			   }
L668:
	.dbline 2513
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2514
; 		 }
L666:
	.dbline 2515
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2516
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2518
; 		 
; 		 break;
	xjmp L578
L670:
	.dbline 2521
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2523
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2525
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L671
X443:
	.dbline 2525
	.dbline 2526
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2527
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2528
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2529
; 			}
L671:
	.dbline 2531
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L673
X444:
	.dbline 2531
	.dbline 2532
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2533
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2534
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2535
; 			}
L673:
	.dbline 2537
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L675
X445:
	.dbline 2537
	.dbline 2538
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2539
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2540
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2541
; 			}
L675:
	.dbline 2543
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L677
X446:
	.dbline 2543
	.dbline 2544
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2545
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2546
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2547
; 			}
L677:
	.dbline 2549
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2551
; 		 		  
; 		 break;
	xjmp L578
L684:
	.dbline 2574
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
	.dbline 2576
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2578
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L685
X447:
	.dbline 2578
	.dbline 2579
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2580
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2581
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2582
; 			}
L685:
	.dbline 2583
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L687
X448:
	.dbline 2583
	.dbline 2584
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2585
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2586
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2587
; 			}
L687:
	.dbline 2588
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L689
X449:
	.dbline 2588
	.dbline 2589
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2590
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2591
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2592
; 			}
L689:
	.dbline 2593
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L691
X450:
	.dbline 2593
	.dbline 2594
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2595
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2596
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2597
; 			}
L691:
	.dbline 2599
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2601
; 		 		  
; 		 break;
	xjmp L578
L577:
	.dbline 2605
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2606
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2608
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2612
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L693
X451:
	.dbline 2612
	.dbline 2613
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2614
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2616
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2618
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2619
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L695
X452:
	.dbline 2619
	.dbline 2620
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2621
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2622
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2623
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2624
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2625
; 			   	  }
L695:
	.dbline 2626
; 		 	}
L693:
	.dbline 2627
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L697
X453:
	.dbline 2627
	.dbline 2628
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2629
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2632
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2634
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2635
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L699
X454:
	.dbline 2635
	.dbline 2636
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2637
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2638
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2639
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2640
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2641
; 			   	  }
L699:
	.dbline 2642
; 		 	}
L697:
	.dbline 2643
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L701
X455:
	.dbline 2643
	.dbline 2644
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2645
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2648
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2650
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2651
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L703
X456:
	.dbline 2651
	.dbline 2652
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2653
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2654
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2655
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2656
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2657
; 			   	  }
L703:
	.dbline 2658
; 		 	}
L701:
	.dbline 2659
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L705
X457:
	.dbline 2659
	.dbline 2660
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2661
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2664
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2666
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2667
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L707
X458:
	.dbline 2667
	.dbline 2668
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2669
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2670
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2671
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2672
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2673
; 			   	  }
L707:
	.dbline 2674
; 		    }
L705:
	.dbline 2676
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L709
X459:
	.dbline 2676
	.dbline 2677
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2680
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2681
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2682
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2683
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2685
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2687
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L711
X460:
	.dbline 2687
	.dbline 2688
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2689
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2690
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2691
; 			   }
L711:
	.dbline 2692
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2693
; 		 }
L709:
	.dbline 2694
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L713
X461:
	.dbline 2694
	.dbline 2695
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2697
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2701
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2702
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2703
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2704
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2705
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L715
X462:
	.dbline 2705
	.dbline 2706
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2707
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2708
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2709
; 			   }
L715:
	.dbline 2710
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2711
; 		 }
L713:
	.dbline 2712
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L717
X463:
	.dbline 2712
	.dbline 2713
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2715
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2719
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2720
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2721
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2722
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2723
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L719
X464:
	.dbline 2723
	.dbline 2724
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2725
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2726
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2727
; 			   }
L719:
	.dbline 2728
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2729
; 		 }
L717:
	.dbline 2730
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L721
X465:
	.dbline 2730
	.dbline 2731
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2733
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2737
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2738
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2739
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2740
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2741
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L723
X466:
	.dbline 2741
	.dbline 2742
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2743
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2744
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2745
; 			   }
L723:
	.dbline 2746
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2747
; 		 }
L721:
	.dbline 2748
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2749
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2750
; 	  }
L578:
	.dbline 2751
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R10,R16
	out 0x1b,R16
	.dbline 2752
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2753
;  	 }
L575:
	.dbline 2754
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
	.dbline 2758
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2759
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L728
X499:
	.dbline 2759
	.dbline 2760
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2761
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2762
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2763
; 	   }
	xjmp L729
L728:
	.dbline 2764
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L736
X500:
	.dbline 2764
	.dbline 2765
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2766
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2767
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2768
; 	   }
	xjmp L737
L736:
	.dbline 2769
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L744
X501:
	.dbline 2769
	.dbline 2770
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2771
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2772
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2773
; 	   }
	xjmp L745
L744:
	.dbline 2774
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L752
X502:
	.dbline 2774
	.dbline 2775
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2776
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2777
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2778
; 	   }
L752:
L745:
L737:
L729:
	.dbline 2780
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X576
	xjmp L760
X576:
X503:
	.dbline 2780
	.dbline 2781
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2782
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2783
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2784
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2785
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2788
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
	.dbline 2788
	.dbline 2789
;  	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2790
; 	   	  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2791
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2792
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L777
X507:
	.dbline 2793
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L777:
	.dbline 2794
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L780
X508:
	.dbline 2795
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L780:
	.dbline 2796
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L783
X509:
	.dbline 2797
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L783:
	.dbline 2799
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2800
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 2801
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 2802
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 2803
; 	   	  }
	xjmp L761
L771:
	.dbline 2805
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
	.dbline 2805
	.dbline 2806
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L793
X512:
	.dbline 2807
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L794
L793:
	.dbline 2808
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L795
X513:
	.dbline 2809
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L795:
L794:
	.dbline 2810
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2811
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2812
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2814
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2815
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2816
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2817
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2818
; 	      }
	xjmp L761
L790:
	.dbline 2819
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L806
X514:
	cpi R16,24
	brne L804
X515:
L806:
	.dbline 2819
	.dbline 2820
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L807
X516:
	.dbline 2821
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L808
L807:
	.dbline 2822
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L809
X517:
	.dbline 2823
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L809:
L808:
	.dbline 2824
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2825
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2826
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2828
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 2829
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 2830
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 2831
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 2832
; 	   	  }
	xjmp L761
L804:
	.dbline 2834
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
	.dbline 2834
	.dbline 2835
;  	   		*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2836
; 	   		*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 2837
; 	   		*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 2838
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L824
X521:
	.dbline 2839
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L824:
	.dbline 2840
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L827
X522:
	.dbline 2841
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L827:
	.dbline 2842
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L830
X523:
	.dbline 2843
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L830:
	.dbline 2845
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 2846
; 	   		*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2847
; 	   		*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 2848
; 	   		*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 2849
; 	   		}
	.dbline 2859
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
	.dbline 2860
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X578
	xjmp L837
X578:
X524:
	.dbline 2860
	.dbline 2862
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
	.dbline 2862
	.dbline 2863
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2864
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2865
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2866
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2867
; 		  }
	xjmp L840
L839:
	.dbline 2868
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L847
X527:
	cpi R16,22
	brne L845
X528:
L847:
	.dbline 2868
	.dbline 2869
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2870
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2871
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2872
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2873
; 		  }
	xjmp L846
L845:
	.dbline 2874
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L853
X529:
	cpi R16,23
	brne L851
X530:
L853:
	.dbline 2874
	.dbline 2875
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2876
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2877
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2878
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2879
; 	      }
	xjmp L852
L851:
	.dbline 2881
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
	.dbline 2881
	.dbline 2882
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2883
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2884
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2885
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2886
; 	   	  }
L857:
L852:
L846:
L840:
	.dbline 2888
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L863
X533:
	.dbline 2888
	.dbline 2889
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2890
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2891
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2892
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2893
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2895
; 	   
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2896
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2897
; 	   	  *(line2 + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _line2+7,R24
	.dbline 2898
; 	   	  }
	xjmp L838
L863:
	.dbline 2900
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L877
X534:
	.dbline 2900
	.dbline 2901
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2902
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2903
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2904
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2905
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2907
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2908
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2909
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2910
; 	   	  }
	xjmp L838
L877:
	.dbline 2911
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L891
X535:
	.dbline 2911
	.dbline 2912
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2913
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2914
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2915
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2916
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2918
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2919
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2920
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2921
; 	   	  }
	xjmp L838
L891:
	.dbline 2922
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X579
	xjmp L838
X579:
X536:
	.dbline 2922
	.dbline 2923
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2924
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2925
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2926
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2927
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2929
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 2930
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 2931
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 2932
; 	   	  }
	.dbline 2933
; 	   }
	xjmp L838
L837:
	.dbline 2934
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X580
	xjmp L919
X580:
X537:
	.dbline 2934
	.dbline 2935
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L923
X538:
	cpi R16,21
	brne L921
X539:
L923:
	.dbline 2935
	.dbline 2936
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 2937
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 2938
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 2939
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2940
; 		  }
	xjmp L922
L921:
	.dbline 2941
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L929
X540:
	cpi R16,22
	brne L927
X541:
L929:
	.dbline 2941
	.dbline 2942
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 2943
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 2944
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 2945
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 2946
; 		  }
	xjmp L928
L927:
	.dbline 2947
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L935
X542:
	cpi R16,23
	brne L933
X543:
L935:
	.dbline 2947
	.dbline 2948
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2949
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 2950
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 2951
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2952
; 	      }
	xjmp L934
L933:
	.dbline 2953
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L941
X544:
	cpi R16,24
	brne L939
X545:
L941:
	.dbline 2953
	.dbline 2954
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 2955
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 2956
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 2957
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 2958
; 	   	  }
L939:
L934:
L928:
L922:
	.dbline 2960
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L945
X546:
	.dbline 2960
	.dbline 2961
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2962
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2963
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2964
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 2965
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2967
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2968
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2969
; 	   	  *(line2 + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _line2+7,R24
	.dbline 2970
; 	   	  }
	xjmp L920
L945:
	.dbline 2971
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L959
X547:
	.dbline 2971
	.dbline 2972
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2973
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2974
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2975
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2976
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2978
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 2979
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 2980
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2981
; 	   	  }
	xjmp L920
L959:
	.dbline 2982
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L973
X548:
	.dbline 2982
	.dbline 2983
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2984
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2985
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2986
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2987
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2989
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 2990
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 2991
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 2992
; 	   	  }
	xjmp L920
L973:
	.dbline 2993
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X581
	xjmp L920
X581:
X549:
	.dbline 2993
	.dbline 2994
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2995
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 2996
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2997
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 2998
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3000
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3001
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3002
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3003
; 	   	  }  
	.dbline 3004
; 	   }
	xjmp L920
L919:
	.dbline 3005
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X582
	xjmp L1001
X582:
X550:
	.dbline 3005
	.dbline 3006
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1005
X551:
	cpi R16,21
	brne L1003
X552:
L1005:
	.dbline 3006
	.dbline 3007
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3008
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3009
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3010
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3011
; 		  }
	xjmp L1004
L1003:
	.dbline 3012
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1011
X553:
	cpi R16,22
	brne L1009
X554:
L1011:
	.dbline 3012
	.dbline 3013
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3014
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3015
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3016
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3017
; 		  }
	xjmp L1010
L1009:
	.dbline 3018
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1017
X555:
	cpi R16,23
	brne L1015
X556:
L1017:
	.dbline 3018
	.dbline 3019
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3020
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3021
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3022
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3023
; 	      }
	xjmp L1016
L1015:
	.dbline 3024
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1023
X557:
	cpi R16,24
	brne L1021
X558:
L1023:
	.dbline 3024
	.dbline 3025
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3026
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3027
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3028
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3029
; 	   	  }
L1021:
L1016:
L1010:
L1004:
	.dbline 3031
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1027
X559:
	.dbline 3031
	.dbline 3032
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3033
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3034
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3035
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3036
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3038
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3039
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3040
; 	   	  *(line2 + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _line2+7,R24
	.dbline 3041
; 	   	  }
	xjmp L1002
L1027:
	.dbline 3042
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1041
X560:
	.dbline 3042
	.dbline 3043
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3044
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3045
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3046
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3047
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3049
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3050
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3051
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3052
; 	   	  }
	xjmp L1002
L1041:
	.dbline 3053
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1055
X561:
	.dbline 3053
	.dbline 3054
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3055
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3056
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3057
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3058
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3060
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3061
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3062
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3063
; 	   	  }
	xjmp L1002
L1055:
	.dbline 3064
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X583
	xjmp L1002
X583:
X562:
	.dbline 3064
	.dbline 3065
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3066
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3067
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3068
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3069
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3071
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3072
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3073
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3074
; 	   	  }
	.dbline 3075
; 		}
	xjmp L1002
L1001:
	.dbline 3076
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X584
	xjmp L1083
X584:
X563:
	.dbline 3076
	.dbline 3077
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,16
	breq L1087
X564:
	cpi R16,21
	brne L1085
X565:
L1087:
	.dbline 3077
	.dbline 3078
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3079
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3080
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3081
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3082
; 		  }
	xjmp L1086
L1085:
	.dbline 3083
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,17
	breq L1093
X566:
	cpi R16,22
	brne L1091
X567:
L1093:
	.dbline 3083
	.dbline 3084
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3085
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3086
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3087
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3088
; 		  }
	xjmp L1092
L1091:
	.dbline 3089
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,18
	breq L1099
X568:
	cpi R16,23
	brne L1097
X569:
L1099:
	.dbline 3089
	.dbline 3090
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3091
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3092
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3093
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3094
; 	      }
	xjmp L1098
L1097:
	.dbline 3095
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,19
	breq L1105
X570:
	cpi R16,24
	brne L1103
X571:
L1105:
	.dbline 3095
	.dbline 3096
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3097
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3098
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3099
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3100
; 	   	  }
L1103:
L1098:
L1092:
L1086:
	.dbline 3102
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1109
X572:
	.dbline 3102
	.dbline 3103
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3104
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3105
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3106
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3107
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3109
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3110
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3111
; 	   	  *(line2 + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _line2+7,R24
	.dbline 3112
; 	   	  }
L1109:
	.dbline 3113
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1123
X573:
	.dbline 3113
	.dbline 3114
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3115
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3116
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3117
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3118
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3120
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3121
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3122
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3123
; 	   	  }
L1123:
	.dbline 3124
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1137
X574:
	.dbline 3124
	.dbline 3125
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3126
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3127
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3128
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3129
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3131
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3132
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3133
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3134
; 	   	  }
L1137:
	.dbline 3135
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1151
X575:
	.dbline 3135
	.dbline 3136
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3137
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3138
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3139
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3140
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3142
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3143
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3144
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3145
; 	   	  }
L1151:
	.dbline 3146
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
	.dbline 3151
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3153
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
	.dbline 3153
	.dbline 3154
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3155
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3156
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3157
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1172
X588:
	.dbline 3158
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1172:
	.dbline 3159
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1175
X589:
	.dbline 3160
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1175:
	.dbline 3161
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1178
X590:
	.dbline 3162
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1178:
	.dbline 3164
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3165
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3166
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3167
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3168
; 	}
	xjmp L1167
L1166:
	.dbline 3182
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
	.dbline 3182
	.dbline 3183
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3184
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3185
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3186
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1191
X594:
	.dbline 3187
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1191:
	.dbline 3188
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1194
X595:
	.dbline 3189
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1194:
	.dbline 3190
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1197
X596:
	.dbline 3191
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1197:
	.dbline 3193
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3194
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3195
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3196
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3197
; 	}
	xjmp L1186
L1185:
	.dbline 3212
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
	.dbline 3212
	.dbline 3213
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3214
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3215
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3216
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1210
X600:
	.dbline 3217
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1210:
	.dbline 3218
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1213
X601:
	.dbline 3219
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1213:
	.dbline 3220
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1216
X602:
	.dbline 3221
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1216:
	.dbline 3223
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3224
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3225
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3226
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3227
; 	}
	xjmp L1205
L1204:
	.dbline 3242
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
	.dbline 3242
	.dbline 3243
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1227
X606:
	.dbline 3243
	.dbline 3244
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3245
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3246
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3247
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1231
X607:
	.dbline 3248
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1231:
	.dbline 3249
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1234
X608:
	.dbline 3250
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1234:
	.dbline 3251
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1237
X609:
	.dbline 3252
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1237:
	.dbline 3254
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3255
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3256
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3257
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3258
; 	   	  }
	xjmp L1224
L1227:
	.dbline 3259
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X626
	xjmp L1224
X626:
X610:
	.dbline 3259
	.dbline 3260
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3261
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3262
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3263
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1248
X611:
	.dbline 3264
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1248:
	.dbline 3265
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1251
X612:
	.dbline 3266
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1251:
	.dbline 3267
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1254
X613:
	.dbline 3268
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1254:
	.dbline 3270
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3271
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3272
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3273
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3274
; 	   	  }
	.dbline 3275
; 	}
	xjmp L1224
L1223:
	.dbline 3318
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
	.dbline 3318
	.dbline 3319
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1265
X617:
	.dbline 3319
	.dbline 3320
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3321
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3322
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3323
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1269
X618:
	.dbline 3324
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1269:
	.dbline 3325
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1272
X619:
	.dbline 3326
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1272:
	.dbline 3327
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1275
X620:
	.dbline 3328
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1275:
	.dbline 3330
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3331
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3332
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3333
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3334
; 	   	  }
	xjmp L1266
L1265:
	.dbline 3335
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1282
X621:
	.dbline 3335
	.dbline 3336
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3337
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3338
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3339
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1286
X622:
	.dbline 3340
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1286:
	.dbline 3341
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1289
X623:
	.dbline 3342
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1289:
	.dbline 3343
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1292
X624:
	.dbline 3344
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1292:
	.dbline 3346
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3347
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3348
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3349
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3350
; 	   	  }
L1282:
L1266:
	.dbline 3351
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
	.dbline 3396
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
	.dbline 3420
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
	.dbline 3425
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
	.dbline 3425
	.dbline 3442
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
	.dbline 3443
; 			 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3444
; 			 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3445
;  			 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1306
X631:
	.dbline 3446
; 	   		 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1306:
	.dbline 3447
; 			 if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1309
X632:
	.dbline 3448
; 	   		 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1309:
	.dbline 3449
; 			 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1312
X633:
	.dbline 3450
; 	   		 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1312:
	.dbline 3452
; 	
; 			 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3453
; 			 *(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3454
; 			 *(line2 + Audio_Offset + 6) = chN;
	ldi R24,78
	sts _line2+6,R24
	.dbline 3455
;  			 *(line2 + Audio_Offset + 7) = chL;
	ldi R24,76
	sts _line2+7,R24
	.dbline 3461
; 	
; 			 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3462
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3464
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1319
X634:
	.dbline 3465
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1301
L1319:
	.dbline 3466
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1321
X635:
	.dbline 3467
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1301
L1321:
	.dbline 3468
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1323
X636:
	.dbline 3469
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1301
L1323:
	.dbline 3470
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X689
	xjmp L1301
X689:
X637:
	.dbline 3471
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3472
; 			  }
	xjmp L1301
L1300:
	.dbline 3476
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
	.dbline 3476
	.dbline 3489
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
	.dbline 3490
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3491
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3492
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1333
X641:
	.dbline 3493
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1333:
	.dbline 3494
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1336
X642:
	.dbline 3495
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1336:
	.dbline 3496
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1339
X643:
	.dbline 3497
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1339:
	.dbline 3499
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3500
; 			  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3501
; 			  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3502
;  			  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3527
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
	.dbline 3528
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3530
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1346
X644:
	.dbline 3531
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1328
L1346:
	.dbline 3532
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1348
X645:
	.dbline 3533
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1328
L1348:
	.dbline 3534
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1350
X646:
	.dbline 3535
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1328
L1350:
	.dbline 3536
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X691
	xjmp L1328
X691:
X647:
	.dbline 3537
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3540
; 			  
; 			  //break;
; 			  }
	xjmp L1328
L1327:
	.dbline 3543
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
	.dbline 3543
	.dbline 3556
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
	.dbline 3557
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3558
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3559
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1360
X651:
	.dbline 3560
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1360:
	.dbline 3561
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1363
X652:
	.dbline 3562
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1363:
	.dbline 3563
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1366
X653:
	.dbline 3564
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1366:
	.dbline 3566
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3567
; 			  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3568
; 			  *(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3569
;  			  *(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3587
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
	.dbline 3588
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3590
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1373
X654:
	.dbline 3591
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1355
L1373:
	.dbline 3592
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1375
X655:
	.dbline 3593
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1355
L1375:
	.dbline 3594
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1377
X656:
	.dbline 3595
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1355
L1377:
	.dbline 3596
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X693
	xjmp L1355
X693:
X657:
	.dbline 3597
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3600
; 			  
; 			  //break;
; 			  }
	xjmp L1355
L1354:
	.dbline 3603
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
	.dbline 3603
	.dbline 3604
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1385
X661:
	.dbline 3604
	.dbline 3605
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3606
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3607
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3608
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1389
X662:
	.dbline 3609
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1390
L1389:
	.dbline 3610
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1392
X663:
	.dbline 3611
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1393
L1392:
	.dbline 3612
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1395
X664:
	.dbline 3613
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1395:
L1393:
L1390:
	.dbline 3614
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3615
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3616
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3617
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3618
; 			  	 }
	xjmp L1386
L1385:
	.dbline 3619
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1402
X665:
	.dbline 3619
	.dbline 3620
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3621
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3622
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3623
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1406
X666:
	.dbline 3624
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1407
L1406:
	.dbline 3625
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1409
X667:
	.dbline 3626
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1410
L1409:
	.dbline 3627
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1412
X668:
	.dbline 3628
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1412:
L1410:
L1407:
	.dbline 3630
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3631
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3632
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3633
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3634
; 				 }
L1402:
L1386:
	.dbline 3642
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
	.dbline 3649
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3650
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3652
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1419
X669:
	.dbline 3653
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1382
L1419:
	.dbline 3654
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1421
X670:
	.dbline 3655
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1382
L1421:
	.dbline 3656
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1423
X671:
	.dbline 3657
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1382
L1423:
	.dbline 3658
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X695
	xjmp L1382
X695:
X672:
	.dbline 3659
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3662
; 			      
; 			  //break;
; 			  }
	xjmp L1382
L1381:
	.dbline 3665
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
	.dbline 3665
	.dbline 3666
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1431
X676:
	.dbline 3666
	.dbline 3667
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3668
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3669
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3670
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1435
X677:
	.dbline 3671
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1436
L1435:
	.dbline 3672
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1438
X678:
	.dbline 3673
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1439
L1438:
	.dbline 3674
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1441
X679:
	.dbline 3675
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1441:
L1439:
L1436:
	.dbline 3677
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3678
; 				 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3679
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3680
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3681
; 				 }
	xjmp L1432
L1431:
	.dbline 3682
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1448
X680:
	.dbline 3682
	.dbline 3683
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3684
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3685
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3686
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1452
X681:
	.dbline 3687
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1453
L1452:
	.dbline 3688
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1455
X682:
	.dbline 3689
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1456
L1455:
	.dbline 3690
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1458
X683:
	.dbline 3691
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1458:
L1456:
L1453:
	.dbline 3693
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3694
; 				 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3695
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 3696
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3697
; 				 }
L1448:
L1432:
	.dbline 3705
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
	.dbline 3712
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3713
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3715
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1465
X684:
	.dbline 3716
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1466
L1465:
	.dbline 3717
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1467
X685:
	.dbline 3718
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3719
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1469
X686:
	.dbline 3720
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1470
L1469:
	.dbline 3721
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1471
X687:
	.dbline 3722
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1471:
L1470:
L1468:
L1466:
	.dbline 3724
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
	.dbline 3729
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3732
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1474
X697:
	.dbline 3733
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1475
L1474:
	.dbline 3734
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1476
X698:
	.dbline 3735
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1477
L1476:
	.dbline 3736
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1478
X699:
	.dbline 3737
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1479
L1478:
	.dbline 3738
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1480
X700:
	.dbline 3739
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1480:
L1479:
L1477:
L1475:
	.dbline 3741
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
	.dbline 3745
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3748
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
	.dbline 3750
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3751
; 			 break;
	xjmp L1484
L1487:
	.dbline 3753
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3754
; 			 break;
	xjmp L1484
L1488:
	.dbline 3756
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3757
; 			 break;
	xjmp L1484
L1483:
	.dbline 3759
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3760
; 			 }
L1484:
	.dbline 3761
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
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.c
_mode5_input_source::
	.blkb 1
	.dbsym e mode5_input_source _mode5_input_source c
; }
