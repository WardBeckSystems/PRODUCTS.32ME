	.module control.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 68
; /*#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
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
; 
; #define NO							0
; #define YES							1
; 
; #define SET1_ANALOG					0
; #define SET1_AES75					1
; #define SET1_AES110					2
; #define SET1_SDI12					3
; #define SET1_SDI34					4
; #define SET2_ANALOG					5
; #define SET2_AES75					6
; #define SET2_AES110					7
; #define SET2_SDI12					8
; #define SET2_SDI34					9
; #define SET3_ANALOG					10
; #define SET3_AES75					11
; #define SET3_AES110					12
; #define SET3_SDI12					13
; #define SET3_SDI34					14
; 
; #define SOURCE_SCREEN				1
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; */
; 
; #include "common.h"
; 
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
; extern unsigned char prologic;
; 
; void RETURN_FROM_INPUT_SCREEN(void);
; void PROCESS_SOURCE_INCREMENT(void);
; void PROCESS_SOURCE_DECREMENT(void);
; extern void MODE5_SOURCE_INCREMENT(void);
; extern void MODE5_SOURCE_DECREMENT(void);
; 
; /*************************************************************/
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 69
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X47
	xjmp L18
X47:
X0:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X48
	xjmp L31
X48:
X1:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L5
X2:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X49
	xjmp L44
X49:
X3:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X50
	xjmp L57
X50:
X4:
	xjmp L2
L5:
	.dbline 71
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X51
	xjmp L3
X51:
X5:
	.dbline 71
	.dbline 72
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 73
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 74
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 75
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X6:
	.dbline 75
	.dbline 76
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 77
; 			   }
	xjmp L3
L8:
	.dbline 78
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X7:
	.dbline 78
	.dbline 79
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 80
; 				 }
	xjmp L3
L10:
	.dbline 81
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X8:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X9:
	.dbline 81
	.dbline 82
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 83
; 			  	 }
	xjmp L3
L12:
	.dbline 84
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
X11:
	.dbline 84
	.dbline 85
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 86
; 			  	 }
	xjmp L3
L14:
	.dbline 87
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X52
	xjmp L3
X52:
X12:
	.dbline 87
	.dbline 88
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 89
; 			  	 }
	.dbline 90
; 			}
	.dbline 91
; 		 break;
	xjmp L3
L18:
	.dbline 94
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X53
	xjmp L3
X53:
X13:
	.dbline 94
	.dbline 95
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 96
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 97
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 98
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X14:
	.dbline 98
	.dbline 99
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 100
; 			   }
	xjmp L3
L21:
	.dbline 101
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X15:
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
X16:
	.dbline 101
	.dbline 102
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 103
; 			  	 }
	xjmp L3
L23:
	.dbline 104
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
X17:
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
X18:
	.dbline 104
	.dbline 105
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 106
; 			  	 }
	xjmp L3
L25:
	.dbline 107
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
X19:
	.dbline 107
	.dbline 108
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 109
; 			  	 }
	xjmp L3
L27:
	.dbline 110
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	breq X54
	xjmp L3
X54:
X20:
	lds R24,_analog_available
	cpi R24,1
	breq X55
	xjmp L3
X55:
X21:
	.dbline 110
	.dbline 111
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 112
; 			  	 }
	.dbline 113
; 		    }
	.dbline 114
; 		 break;
	xjmp L3
L31:
	.dbline 117
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X56
	xjmp L3
X56:
X22:
	.dbline 117
	.dbline 118
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 119
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 120
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 121
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
X24:
	.dbline 121
	.dbline 122
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 123
; 			   }
	xjmp L3
L34:
	.dbline 124
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
X25:
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
X26:
	.dbline 124
	.dbline 125
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 126
; 			  	 }
	xjmp L3
L36:
	.dbline 127
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
X27:
	.dbline 127
	.dbline 128
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 129
; 			  	 }
	xjmp L3
L38:
	.dbline 130
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X28:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X29:
	.dbline 130
	.dbline 131
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 132
; 			  	 }
	xjmp L3
L40:
	.dbline 133
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X57
	xjmp L3
X57:
X30:
	.dbline 133
	.dbline 134
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 135
; 			 	 }
	.dbline 136
; 		 	}
	.dbline 137
; 		 break;
	xjmp L3
L44:
	.dbline 140
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X58
	xjmp L3
X58:
X31:
	.dbline 140
	.dbline 141
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 142
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 143
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 144
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
X32:
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
X33:
	.dbline 144
	.dbline 145
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 146
; 			   }
	xjmp L3
L47:
	.dbline 147
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
X34:
	.dbline 147
	.dbline 148
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 149
; 			  	 }
	xjmp L3
L49:
	.dbline 150
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X35:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X36:
	.dbline 150
	.dbline 151
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 152
; 			  	 }
	xjmp L3
L51:
	.dbline 153
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X37:
	.dbline 153
	.dbline 154
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 155
; 			 	 }
	xjmp L3
L53:
	.dbline 156
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X59
	xjmp L3
X59:
X38:
	.dbline 156
	.dbline 157
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 158
; 				 }
	.dbline 159
; 		    }
	.dbline 160
; 		 break;
	xjmp L3
L57:
	.dbline 163
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
X39:
	.dbline 163
	.dbline 164
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 165
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 166
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 167
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
X40:
	.dbline 167
	.dbline 168
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 169
; 			   }
	xjmp L3
L60:
	.dbline 170
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X42:
	.dbline 170
	.dbline 171
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 172
; 			  	 }
	xjmp L3
L62:
	.dbline 173
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X43:
	.dbline 173
	.dbline 174
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 175
; 			 	 }
	xjmp L3
L64:
	.dbline 176
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X44:
	.dbline 176
	.dbline 177
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 178
; 				 }
	xjmp L3
L66:
	.dbline 179
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
X45:
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
X46:
	.dbline 179
	.dbline 180
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 181
; 			  	 }
	.dbline 182
; 		 	}
	.dbline 183
; 		 break;
	xjmp L3
L2:
	.dbline 186
; 
; 	default:
; 			NOP();
	nop
	.dbline 187
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_INCREMENT _PROCESS_SOURCE_INCREMENT fV
	.even
_PROCESS_SOURCE_INCREMENT::
	.dbline -1
	.dbline 192
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 193
;  	switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X102
	xjmp L85
X102:
X60:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X103
	xjmp L96
X103:
X61:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L74
X62:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X104
	xjmp L107
X104:
X63:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X105
	xjmp L118
X105:
X64:
	xjmp L71
L74:
	.dbline 195
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X65:
	.dbline 195
	.dbline 196
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 197
; 			}
	xjmp L72
L75:
	.dbline 198
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L77
X66:
	.dbline 198
	.dbline 199
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 200
; 			}
	xjmp L72
L77:
	.dbline 201
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L79
X67:
	lds R24,_audio_source_max
	cpi R24,5
	brne L79
X68:
	.dbline 201
	.dbline 202
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 203
; 			  }
	xjmp L72
L79:
	.dbline 204
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L81
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
X70:
	.dbline 204
	.dbline 205
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 206
; 			  }
	xjmp L72
L81:
	.dbline 207
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L83
X71:
	.dbline 207
	.dbline 208
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 209
; 			  }
	xjmp L72
L83:
	.dbline 211
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 212
; 		 break;
	xjmp L72
L85:
	.dbline 215
; 
; 	 case AES75:
; 		 if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L86
X72:
	.dbline 215
	.dbline 216
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 217
; 			}
	xjmp L72
L86:
	.dbline 218
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L88
X73:
	lds R24,_audio_source_max
	cpi R24,5
	brne L88
X74:
	.dbline 218
	.dbline 219
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 220
; 			  }
	xjmp L72
L88:
	.dbline 221
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L90
X75:
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
X76:
	.dbline 221
	.dbline 222
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 223
; 			  }
	xjmp L72
L90:
	.dbline 224
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L92
X77:
	.dbline 224
	.dbline 225
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 226
; 			  }
	xjmp L72
L92:
	.dbline 227
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L94
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L94
X79:
	.dbline 227
	.dbline 228
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 229
; 			  }
	xjmp L72
L94:
	.dbline 231
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 232
; 		 break;
	xjmp L72
L96:
	.dbline 235
; 	
; 	 case AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L97
X80:
	lds R24,_audio_source_max
	cpi R24,5
	brne L97
X81:
	.dbline 235
	.dbline 236
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 237
; 			  }
	xjmp L72
L97:
	.dbline 238
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L99
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L99
X83:
	.dbline 238
	.dbline 239
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 240
; 			  }
	xjmp L72
L99:
	.dbline 241
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L101
X84:
	.dbline 241
	.dbline 242
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 243
; 			  }
	xjmp L72
L101:
	.dbline 244
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L103
X85:
	lds R24,_analog_available
	cpi R24,1
	brne L103
X86:
	.dbline 244
	.dbline 245
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 246
; 			  }
	xjmp L72
L103:
	.dbline 247
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L105
X87:
	.dbline 247
	.dbline 248
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 249
; 			 }
	xjmp L72
L105:
	.dbline 251
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 252
; 		 break;
	xjmp L72
L107:
	.dbline 255
; 
; 	 case SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L108
X88:
	lds R24,_audio_source_max
	cpi R24,5
	brne L108
X89:
	.dbline 255
	.dbline 256
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 257
; 			  }
	xjmp L72
L108:
	.dbline 258
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L110
X90:
	.dbline 258
	.dbline 259
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 260
; 			  }
	xjmp L72
L110:
	.dbline 261
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L112
X91:
	lds R24,_analog_available
	cpi R24,1
	brne L112
X92:
	.dbline 261
	.dbline 262
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 263
; 			  }
	xjmp L72
L112:
	.dbline 264
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L114
X93:
	.dbline 264
	.dbline 265
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 266
; 			 }
	xjmp L72
L114:
	.dbline 267
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L116
X94:
	.dbline 267
	.dbline 268
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 269
; 			}
	xjmp L72
L116:
	.dbline 271
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 272
; 		 break;
	xjmp L72
L118:
	.dbline 275
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L119
X95:
	.dbline 275
	.dbline 276
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 277
; 			  }
	xjmp L72
L119:
	.dbline 278
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L121
X96:
	lds R24,_analog_available
	cpi R24,1
	brne L121
X97:
	.dbline 278
	.dbline 279
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 280
; 			  }
	xjmp L72
L121:
	.dbline 281
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L123
X98:
	.dbline 281
	.dbline 282
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 283
; 			 }
	xjmp L72
L123:
	.dbline 284
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L125
X99:
	.dbline 284
	.dbline 285
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 286
; 			}
	xjmp L72
L125:
	.dbline 287
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L127
X100:
	lds R24,_audio_source_max
	cpi R24,5
	brne L127
X101:
	.dbline 287
	.dbline 288
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 289
; 			  }
	xjmp L72
L127:
	.dbline 291
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 292
; 		 break;
	xjmp L72
L71:
	.dbline 295
; 
; 	 default:
; 			NOP();
	nop
	.dbline 296
; 			}
L72:
	.dbline -2
L70:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_DECREMENT _PROCESS_SOURCE_DECREMENT fV
	.even
_PROCESS_SOURCE_DECREMENT::
	.dbline -1
	.dbline 300
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 301
;   switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X148
	xjmp L144
X148:
X106:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X149
	xjmp L155
X149:
X107:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L133
X108:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X150
	xjmp L166
X150:
X109:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X151
	xjmp L177
X151:
X110:
	xjmp L130
L133:
	.dbline 303
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L134
X111:
	.dbline 303
	.dbline 304
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 305
; 			  }
	xjmp L131
L134:
	.dbline 306
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L136
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L136
X113:
	.dbline 306
	.dbline 307
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 308
; 			  }
	xjmp L131
L136:
	.dbline 309
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X115:
	.dbline 309
	.dbline 310
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 311
; 			  }
	xjmp L131
L138:
	.dbline 312
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L140
X116:
	.dbline 312
	.dbline 313
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 314
; 			}
	xjmp L131
L140:
	.dbline 315
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L142
X117:
	.dbline 315
	.dbline 316
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 317
; 			}
	xjmp L131
L142:
	.dbline 319
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 320
; 		 break;
	xjmp L131
L144:
	.dbline 323
; 
; 	case AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L145
X118:
	lds R24,_analog_available
	cpi R24,1
	brne L145
X119:
	.dbline 323
	.dbline 324
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 325
; 			  }
	xjmp L131
L145:
	.dbline 326
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L147
X120:
	.dbline 326
	.dbline 327
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 328
; 			  }
	xjmp L131
L147:
	.dbline 329
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L149
X121:
	lds R24,_audio_source_max
	cpi R24,5
	brne L149
X122:
	.dbline 329
	.dbline 330
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 331
; 			  }
	xjmp L131
L149:
	.dbline 332
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L151
X123:
	lds R24,_audio_source_max
	cpi R24,5
	brne L151
X124:
	.dbline 332
	.dbline 333
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 334
; 			  }
	xjmp L131
L151:
	.dbline 335
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L153
X125:
	.dbline 335
	.dbline 336
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 337
; 			}
	xjmp L131
L153:
	.dbline 339
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 340
; 		 break;
	xjmp L131
L155:
	.dbline 343
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L156
X126:
	.dbline 343
	.dbline 344
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 345
; 			 }
	xjmp L131
L156:
	.dbline 346
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L158
X127:
	lds R24,_analog_available
	cpi R24,1
	brne L158
X128:
	.dbline 346
	.dbline 347
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 348
; 			  }
	xjmp L131
L158:
	.dbline 349
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L160
X129:
	.dbline 349
	.dbline 350
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 351
; 			  }
	xjmp L131
L160:
	.dbline 352
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L162
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L162
X131:
	.dbline 352
	.dbline 353
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 354
; 			  }
	xjmp L131
L162:
	.dbline 355
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L164
X132:
	lds R24,_audio_source_max
	cpi R24,5
	brne L164
X133:
	.dbline 355
	.dbline 356
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 357
; 			  }
	xjmp L131
L164:
	.dbline 359
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 360
; 		 break;
	xjmp L131
L166:
	.dbline 363
; 
; 	case SDI12:
; 		 if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L167
X134:
	.dbline 363
	.dbline 364
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 365
; 			}
	xjmp L131
L167:
	.dbline 366
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L169
X135:
	.dbline 366
	.dbline 367
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 368
; 			 }
	xjmp L131
L169:
	.dbline 369
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L171
X136:
	lds R24,_analog_available
	cpi R24,1
	brne L171
X137:
	.dbline 369
	.dbline 370
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 371
; 			  }
	xjmp L131
L171:
	.dbline 372
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L173
X138:
	.dbline 372
	.dbline 373
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 374
; 			  }
	xjmp L131
L173:
	.dbline 375
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L175
X139:
	lds R24,_audio_source_max
	cpi R24,5
	brne L175
X140:
	.dbline 375
	.dbline 376
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 377
; 			  }
	xjmp L131
L175:
	.dbline 379
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 380
; 		 break;
	xjmp L131
L177:
	.dbline 383
; 
; 	case SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L178
X141:
	lds R24,_audio_source_max
	cpi R24,5
	brne L178
X142:
	.dbline 383
	.dbline 384
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 385
; 			  }
	xjmp L131
L178:
	.dbline 386
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L180
X143:
	.dbline 386
	.dbline 387
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 388
; 			}
	xjmp L131
L180:
	.dbline 389
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L182
X144:
	.dbline 389
	.dbline 390
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 391
; 			 }
	xjmp L131
L182:
	.dbline 392
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X145:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X146:
	.dbline 392
	.dbline 393
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 394
; 			  }
	xjmp L131
L184:
	.dbline 395
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L186
X147:
	.dbline 395
	.dbline 396
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 397
; 			  }
	xjmp L131
L186:
	.dbline 399
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 400
; 		 break;
	xjmp L131
L130:
	.dbline 404
; 
; 	 
; 	default:
; 			NOP();
	nop
	.dbline 405
; 			}
L131:
	.dbline -2
L129:
	.dbline 0 ; func end
	ret
	.dbend
; 
; }
