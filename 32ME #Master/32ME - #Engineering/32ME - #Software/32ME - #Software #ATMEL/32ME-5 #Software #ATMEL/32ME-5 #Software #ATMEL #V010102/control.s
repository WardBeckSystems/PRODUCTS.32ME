	.module control.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 28
; 
; 
; /*#include "common.h"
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
; */
; 
; #include "control.h"
; 
; /*************************************************************/
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 29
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
	.dbline 31
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X51
	xjmp L3
X51:
X5:
	.dbline 31
	.dbline 32
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 33
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 34
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 35
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X6:
	.dbline 35
	.dbline 36
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 37
; 			   }
	xjmp L3
L8:
	.dbline 38
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X7:
	.dbline 38
	.dbline 39
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 40
; 				 }
	xjmp L3
L10:
	.dbline 41
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X8:
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
X9:
	.dbline 41
	.dbline 42
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 43
; 			  	 }
	xjmp L3
L12:
	.dbline 44
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X10:
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
X11:
	.dbline 44
	.dbline 45
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 46
; 			  	 }
	xjmp L3
L14:
	.dbline 47
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X52
	xjmp L3
X52:
X12:
	.dbline 47
	.dbline 48
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 49
; 			  	 }
	.dbline 50
; 			}
	.dbline 51
; 		 break;
	xjmp L3
L18:
	.dbline 54
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X53
	xjmp L3
X53:
X13:
	.dbline 54
	.dbline 55
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 56
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 57
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 58
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
X14:
	.dbline 58
	.dbline 59
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 60
; 			   }
	xjmp L3
L21:
	.dbline 61
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
X15:
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
X16:
	.dbline 61
	.dbline 62
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 63
; 			  	 }
	xjmp L3
L23:
	.dbline 64
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
X17:
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
X18:
	.dbline 64
	.dbline 65
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 66
; 			  	 }
	xjmp L3
L25:
	.dbline 67
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
X19:
	.dbline 67
	.dbline 68
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 69
; 			  	 }
	xjmp L3
L27:
	.dbline 70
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
	.dbline 70
	.dbline 71
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 72
; 			  	 }
	.dbline 73
; 		    }
	.dbline 74
; 		 break;
	xjmp L3
L31:
	.dbline 77
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X56
	xjmp L3
X56:
X22:
	.dbline 77
	.dbline 78
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 79
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 80
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 81
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
X23:
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
X24:
	.dbline 81
	.dbline 82
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 83
; 			   }
	xjmp L3
L34:
	.dbline 84
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
X25:
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
X26:
	.dbline 84
	.dbline 85
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 86
; 			  	 }
	xjmp L3
L36:
	.dbline 87
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
X27:
	.dbline 87
	.dbline 88
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 89
; 			  	 }
	xjmp L3
L38:
	.dbline 90
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X28:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X29:
	.dbline 90
	.dbline 91
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 92
; 			  	 }
	xjmp L3
L40:
	.dbline 93
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X57
	xjmp L3
X57:
X30:
	.dbline 93
	.dbline 94
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 95
; 			 	 }
	.dbline 96
; 		 	}
	.dbline 97
; 		 break;
	xjmp L3
L44:
	.dbline 100
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X58
	xjmp L3
X58:
X31:
	.dbline 100
	.dbline 101
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 102
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 103
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 104
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
X32:
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
X33:
	.dbline 104
	.dbline 105
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 106
; 			   }
	xjmp L3
L47:
	.dbline 107
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
X34:
	.dbline 107
	.dbline 108
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 109
; 			  	 }
	xjmp L3
L49:
	.dbline 110
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X35:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X36:
	.dbline 110
	.dbline 111
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 112
; 			  	 }
	xjmp L3
L51:
	.dbline 113
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X37:
	.dbline 113
	.dbline 114
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 115
; 			 	 }
	xjmp L3
L53:
	.dbline 116
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X59
	xjmp L3
X59:
X38:
	.dbline 116
	.dbline 117
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 118
; 				 }
	.dbline 119
; 		    }
	.dbline 120
; 		 break;
	xjmp L3
L57:
	.dbline 123
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
X39:
	.dbline 123
	.dbline 124
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 125
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 126
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 127
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
X40:
	.dbline 127
	.dbline 128
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 129
; 			   }
	xjmp L3
L60:
	.dbline 130
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X42:
	.dbline 130
	.dbline 131
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 132
; 			  	 }
	xjmp L3
L62:
	.dbline 133
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X43:
	.dbline 133
	.dbline 134
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 135
; 			 	 }
	xjmp L3
L64:
	.dbline 136
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X44:
	.dbline 136
	.dbline 137
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 138
; 				 }
	xjmp L3
L66:
	.dbline 139
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
X45:
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
X46:
	.dbline 139
	.dbline 140
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 141
; 			  	 }
	.dbline 142
; 		 	}
	.dbline 143
; 		 break;
	xjmp L3
L2:
	.dbline 146
; 
; 	default:
; 			NOP();
	nop
	.dbline 147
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
	.dbline 152
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 153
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
	.dbline 155
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X65:
	.dbline 155
	.dbline 156
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 157
; 			}
	xjmp L72
L75:
	.dbline 158
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L77
X66:
	.dbline 158
	.dbline 159
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 160
; 			}
	xjmp L72
L77:
	.dbline 161
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L79
X67:
	lds R24,_audio_source_max
	cpi R24,5
	brne L79
X68:
	.dbline 161
	.dbline 162
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 163
; 			  }
	xjmp L72
L79:
	.dbline 164
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L81
X69:
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
X70:
	.dbline 164
	.dbline 165
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 166
; 			  }
	xjmp L72
L81:
	.dbline 167
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L83
X71:
	.dbline 167
	.dbline 168
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 169
; 			  }
	xjmp L72
L83:
	.dbline 171
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 172
; 		 break;
	xjmp L72
L85:
	.dbline 175
; 
; 	 case AES75:
; 		 if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L86
X72:
	.dbline 175
	.dbline 176
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 177
; 			}
	xjmp L72
L86:
	.dbline 178
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L88
X73:
	lds R24,_audio_source_max
	cpi R24,5
	brne L88
X74:
	.dbline 178
	.dbline 179
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 180
; 			  }
	xjmp L72
L88:
	.dbline 181
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L90
X75:
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
X76:
	.dbline 181
	.dbline 182
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 183
; 			  }
	xjmp L72
L90:
	.dbline 184
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L92
X77:
	.dbline 184
	.dbline 185
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 186
; 			  }
	xjmp L72
L92:
	.dbline 187
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L94
X78:
	lds R24,_analog_available
	cpi R24,1
	brne L94
X79:
	.dbline 187
	.dbline 188
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 189
; 			  }
	xjmp L72
L94:
	.dbline 191
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 192
; 		 break;
	xjmp L72
L96:
	.dbline 195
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
	.dbline 195
	.dbline 196
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 197
; 			  }
	xjmp L72
L97:
	.dbline 198
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L99
X82:
	lds R24,_audio_source_max
	cpi R24,5
	brne L99
X83:
	.dbline 198
	.dbline 199
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 200
; 			  }
	xjmp L72
L99:
	.dbline 201
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L101
X84:
	.dbline 201
	.dbline 202
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 203
; 			  }
	xjmp L72
L101:
	.dbline 204
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L103
X85:
	lds R24,_analog_available
	cpi R24,1
	brne L103
X86:
	.dbline 204
	.dbline 205
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 206
; 			  }
	xjmp L72
L103:
	.dbline 207
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L105
X87:
	.dbline 207
	.dbline 208
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 209
; 			 }
	xjmp L72
L105:
	.dbline 211
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 212
; 		 break;
	xjmp L72
L107:
	.dbline 215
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
	.dbline 215
	.dbline 216
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 217
; 			  }
	xjmp L72
L108:
	.dbline 218
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L110
X90:
	.dbline 218
	.dbline 219
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 220
; 			  }
	xjmp L72
L110:
	.dbline 221
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L112
X91:
	lds R24,_analog_available
	cpi R24,1
	brne L112
X92:
	.dbline 221
	.dbline 222
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 223
; 			  }
	xjmp L72
L112:
	.dbline 224
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L114
X93:
	.dbline 224
	.dbline 225
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 226
; 			 }
	xjmp L72
L114:
	.dbline 227
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L116
X94:
	.dbline 227
	.dbline 228
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 229
; 			}
	xjmp L72
L116:
	.dbline 231
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 232
; 		 break;
	xjmp L72
L118:
	.dbline 235
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L119
X95:
	.dbline 235
	.dbline 236
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 237
; 			  }
	xjmp L72
L119:
	.dbline 238
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L121
X96:
	lds R24,_analog_available
	cpi R24,1
	brne L121
X97:
	.dbline 238
	.dbline 239
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 240
; 			  }
	xjmp L72
L121:
	.dbline 241
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L123
X98:
	.dbline 241
	.dbline 242
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 243
; 			 }
	xjmp L72
L123:
	.dbline 244
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L125
X99:
	.dbline 244
	.dbline 245
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 246
; 			}
	xjmp L72
L125:
	.dbline 247
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L127
X100:
	lds R24,_audio_source_max
	cpi R24,5
	brne L127
X101:
	.dbline 247
	.dbline 248
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 249
; 			  }
	xjmp L72
L127:
	.dbline 251
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 252
; 		 break;
	xjmp L72
L71:
	.dbline 255
; 
; 	 default:
; 			NOP();
	nop
	.dbline 256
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
	.dbline 260
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 261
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
	.dbline 263
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L134
X111:
	.dbline 263
	.dbline 264
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 265
; 			  }
	xjmp L131
L134:
	.dbline 266
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L136
X112:
	lds R24,_audio_source_max
	cpi R24,5
	brne L136
X113:
	.dbline 266
	.dbline 267
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 268
; 			  }
	xjmp L131
L136:
	.dbline 269
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
X114:
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
X115:
	.dbline 269
	.dbline 270
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 271
; 			  }
	xjmp L131
L138:
	.dbline 272
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L140
X116:
	.dbline 272
	.dbline 273
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 274
; 			}
	xjmp L131
L140:
	.dbline 275
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L142
X117:
	.dbline 275
	.dbline 276
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 277
; 			}
	xjmp L131
L142:
	.dbline 279
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 280
; 		 break;
	xjmp L131
L144:
	.dbline 283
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
	.dbline 283
	.dbline 284
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 285
; 			  }
	xjmp L131
L145:
	.dbline 286
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L147
X120:
	.dbline 286
	.dbline 287
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 288
; 			  }
	xjmp L131
L147:
	.dbline 289
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L149
X121:
	lds R24,_audio_source_max
	cpi R24,5
	brne L149
X122:
	.dbline 289
	.dbline 290
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 291
; 			  }
	xjmp L131
L149:
	.dbline 292
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L151
X123:
	lds R24,_audio_source_max
	cpi R24,5
	brne L151
X124:
	.dbline 292
	.dbline 293
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 294
; 			  }
	xjmp L131
L151:
	.dbline 295
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L153
X125:
	.dbline 295
	.dbline 296
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 297
; 			}
	xjmp L131
L153:
	.dbline 299
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 300
; 		 break;
	xjmp L131
L155:
	.dbline 303
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L156
X126:
	.dbline 303
	.dbline 304
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 305
; 			 }
	xjmp L131
L156:
	.dbline 306
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L158
X127:
	lds R24,_analog_available
	cpi R24,1
	brne L158
X128:
	.dbline 306
	.dbline 307
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 308
; 			  }
	xjmp L131
L158:
	.dbline 309
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L160
X129:
	.dbline 309
	.dbline 310
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 311
; 			  }
	xjmp L131
L160:
	.dbline 312
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L162
X130:
	lds R24,_audio_source_max
	cpi R24,5
	brne L162
X131:
	.dbline 312
	.dbline 313
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 314
; 			  }
	xjmp L131
L162:
	.dbline 315
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L164
X132:
	lds R24,_audio_source_max
	cpi R24,5
	brne L164
X133:
	.dbline 315
	.dbline 316
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 317
; 			  }
	xjmp L131
L164:
	.dbline 319
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 320
; 		 break;
	xjmp L131
L166:
	.dbline 323
; 
; 	case SDI12:
; 		 if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L167
X134:
	.dbline 323
	.dbline 324
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 325
; 			}
	xjmp L131
L167:
	.dbline 326
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L169
X135:
	.dbline 326
	.dbline 327
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 328
; 			 }
	xjmp L131
L169:
	.dbline 329
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L171
X136:
	lds R24,_analog_available
	cpi R24,1
	brne L171
X137:
	.dbline 329
	.dbline 330
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 331
; 			  }
	xjmp L131
L171:
	.dbline 332
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L173
X138:
	.dbline 332
	.dbline 333
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 334
; 			  }
	xjmp L131
L173:
	.dbline 335
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L175
X139:
	lds R24,_audio_source_max
	cpi R24,5
	brne L175
X140:
	.dbline 335
	.dbline 336
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 337
; 			  }
	xjmp L131
L175:
	.dbline 339
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 340
; 		 break;
	xjmp L131
L177:
	.dbline 343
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
	.dbline 343
	.dbline 344
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 345
; 			  }
	xjmp L131
L178:
	.dbline 346
; 		 else if (aes75_enabled != YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq L180
X143:
	.dbline 346
	.dbline 347
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 348
; 			}
	xjmp L131
L180:
	.dbline 349
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L182
X144:
	.dbline 349
	.dbline 350
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 351
; 			 }
	xjmp L131
L182:
	.dbline 352
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X145:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X146:
	.dbline 352
	.dbline 353
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 354
; 			  }
	xjmp L131
L184:
	.dbline 355
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L186
X147:
	.dbline 355
	.dbline 356
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 357
; 			  }
	xjmp L131
L186:
	.dbline 359
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 360
; 		 break;
	xjmp L131
L130:
	.dbline 364
; 
; 	 
; 	default:
; 			NOP();
	nop
	.dbline 365
; 			}
L131:
	.dbline -2
L129:
	.dbline 0 ; func end
	ret
	.dbend
; 
; }
