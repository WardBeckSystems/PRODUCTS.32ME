	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\eeprom.c
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 11
; #include "common.h"
; #include "eeprom.h"
; //void EEPROM_initialization(void);
; //void SAVE_DATA(unsigned char address1, unsigned char data1);
; unsigned char READ_BOARD_ISSUE(unsigned char address);
; 
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 13
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 14
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L1:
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
	.dbline 18
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L4
L3:
	.dbline 20
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L4:
	.dbline 19
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e READ_BOARD_ISSUE _READ_BOARD_ISSUE fc
;         result -> R10
;        address -> R12
	.even
_READ_BOARD_ISSUE::
	st -y,R10
	st -y,R12
	mov R12,R16
	.dbline -1
	.dbline 24
; }
; /*************************************************************/
; unsigned char READ_BOARD_ISSUE(unsigned char address)
; {
	.dbline 25
;  unsigned char result = 0;
	clr R10
	.dbline 27
;  
;  if (EEPROMread(0x01) == 0xAA){
	ldi R16,1
	ldi R17,0
	xcall _EEPROMread
	cpi R16,170
	brne L7
X1:
	.dbline 27
	.dbline 28
;  	result = EEPROMread(address);		// check if valid data has been stored in EEPROM
	mov R16,R12
	clr R17
	xcall _EEPROMread
	mov R10,R16
	.dbline 29
;     }
L7:
	.dbline 31
;  
;  return result;
	mov R16,R10
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r result 10 c
	.dbsym r address 12 c
	.dbend
	.dbfunc e SAVE_MODE_IN_EEPROM _SAVE_MODE_IN_EEPROM fV
	.even
_SAVE_MODE_IN_EEPROM::
	.dbline -1
	.dbline 36
; }
; 
; /*************************************************************/
; void SAVE_MODE_IN_EEPROM(void)
; {
	.dbline 37
;  CLI();
	cli
	xjmp L11
L10:
	.dbline 41
;  
;  // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
;    	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
; 		WDR();
	wdr
L11:
	.dbline 40
	ldi R18,170
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L10
X2:
	.dbline 43
; 	
; 	WDR();
	wdr
	.dbline 44
;  	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
	lds R18,_volume_setup_level
	ldi R16,214
	xcall _SAVE_DATA
	.dbline 45
; 	WDR();
	wdr
	.dbline 46
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
	lds R18,_output
	ldi R16,228
	xcall _SAVE_DATA
	.dbline 47
; 	WDR();
	wdr
	.dbline 48
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	lds R18,_speaker
	ldi R16,226
	xcall _SAVE_DATA
	.dbline 49
; 	WDR();
	wdr
	.dbline 50
; 	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
	lds R18,_cal_level
	ldi R16,223
	xcall _SAVE_DATA
	.dbline 51
; 	WDR();
	wdr
	.dbline 52
; 	SAVE_DATA(AES75_ENABLED_ADDRESS, aes75_enabled);
	lds R18,_aes75_enabled
	ldi R16,227
	xcall _SAVE_DATA
	.dbline 53
; 	WDR();
	wdr
	.dbline 54
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
	lds R18,_reference
	ldi R16,224
	xcall _SAVE_DATA
	.dbline 55
; 	WDR();
	wdr
	.dbline 56
; 	SAVE_DATA(MULTI_ADDRESS, multi);
	lds R18,_multi
	ldi R16,229
	xcall _SAVE_DATA
	.dbline 57
; 	WDR();
	wdr
	.dbline 58
; 	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
	lds R18,_dialnorm_settings
	ldi R16,222
	xcall _SAVE_DATA
	.dbline 59
; 	WDR();
	wdr
	.dbline 60
; 	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	lds R18,_output4_settings
	ldi R16,225
	xcall _SAVE_DATA
	.dbline 61
; 	WDR();
	wdr
	.dbline 62
; 	SAVE_DATA(MONITOR_MODE_ADDRESS, monitor_mode_output);
	lds R18,_monitor_mode_output
	ldi R16,213
	xcall _SAVE_DATA
	.dbline 63
; 	WDR();
	wdr
	.dbline 64
; 	SAVE_DATA(SOURCE_ADDRESS, source);
	lds R18,_source
	ldi R16,221
	xcall _SAVE_DATA
	.dbline 65
; 	WDR();
	wdr
	.dbline 66
; 	SAVE_DATA(ANALOG_ADDRESS, analog_input_source);
	lds R18,_analog_input_source
	ldi R16,219
	xcall _SAVE_DATA
	.dbline 67
; 	WDR();
	wdr
	.dbline 68
; 	SAVE_DATA(AES75_ADDRESS, aes75_input_source);
	lds R18,_aes75_input_source
	ldi R16,218
	xcall _SAVE_DATA
	.dbline 69
; 	WDR();
	wdr
	.dbline 70
; 	SAVE_DATA(AES110_ADDRESS, aes110_input_source);
	lds R18,_aes110_input_source
	ldi R16,217
	xcall _SAVE_DATA
	.dbline 71
; 	WDR();
	wdr
	.dbline 72
; 	SAVE_DATA(SDI12_ADDRESS, sdi12_input_source);
	lds R18,_sdi12_input_source
	ldi R16,216
	xcall _SAVE_DATA
	.dbline 73
; 	WDR();
	wdr
	.dbline 74
; 	SAVE_DATA(SDI34_ADDRESS, sdi34_input_source);
	lds R18,_sdi34_input_source
	ldi R16,215
	xcall _SAVE_DATA
	.dbline 76
; 	
;  SEI();
	sei
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RECALL_MODE_FROM_EEPROM _RECALL_MODE_FROM_EEPROM fV
;           data -> R20
	.even
_RECALL_MODE_FROM_EEPROM::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 81
;  
; }
; /*************************************************************/
; void RECALL_MODE_FROM_EEPROM(void)
; {
	.dbline 84
;  unsigned char data;
;  
;  data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
	ldi R16,230
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	.dbline 86
;  
;  if (data == KEY){
	cpi R16,170
	breq X4
	xjmp L14
X4:
X3:
	.dbline 86
	.dbline 87
;  	WDR();
	wdr
	.dbline 88
; 	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
	ldi R16,214
	ldi R17,0
	xcall _EEPROMread
	sts _volume_setup_level,R16
	.dbline 89
; 	volume = volume_setup_level;
	mov R2,R16
	sts _volume,R2
	.dbline 90
; 	ext_volume = volume;
	sts _ext_volume,R2
	.dbline 91
; 	WDR();
	wdr
	.dbline 92
; 	output = EEPROMread(OUTPUT_ADDRESS);
	ldi R16,228
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _output,R10
	.dbline 93
; 	WDR();
	wdr
	.dbline 94
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
	ldi R16,226
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _speaker,R10
	.dbline 95
; 	WDR();
	wdr
	.dbline 96
; 	cal_level = EEPROMread(CALIBRATION_ADDRESS);
	ldi R16,223
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _cal_level,R10
	.dbline 97
; 	WDR();
	wdr
	.dbline 98
; 	aes75_enabled = EEPROMread(AES75_ENABLED_ADDRESS);
	ldi R16,227
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _aes75_enabled,R10
	.dbline 99
; 	WDR();
	wdr
	.dbline 100
; 	reference = EEPROMread(REFERENCE_ADDRESS);
	ldi R16,224
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _reference,R10
	.dbline 101
; 	WDR();
	wdr
	.dbline 102
; 	multi = EEPROMread(MULTI_ADDRESS) & 0x3F;
	ldi R16,229
	ldi R17,0
	xcall _EEPROMread
	mov R20,R16
	mov R24,R20
	andi R24,63
	sts _multi,R24
	.dbline 103
; 	WDR();
	wdr
	.dbline 104
; 	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
	ldi R16,222
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _dialnorm_settings,R10
	.dbline 105
; 	WDR();
	wdr
	.dbline 106
; 	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	ldi R16,225
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _output4_settings,R10
	.dbline 107
; 	WDR();
	wdr
	.dbline 108
; 	monitor_mode_output = EEPROMread(MONITOR_MODE_ADDRESS);
	ldi R16,213
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _monitor_mode_output,R10
	.dbline 109
; 	WDR();
	wdr
	.dbline 110
; 	source = EEPROMread(SOURCE_ADDRESS);
	ldi R16,221
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _source,R10
	.dbline 111
; 	WDR();
	wdr
	.dbline 112
; 	analog_input_source = EEPROMread(ANALOG_ADDRESS);
	ldi R16,219
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _analog_input_source,R10
	.dbline 113
; 	WDR();
	wdr
	.dbline 114
; 	aes75_input_source = EEPROMread(AES75_ADDRESS);
	ldi R16,218
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _aes75_input_source,R10
	.dbline 115
; 	WDR();
	wdr
	.dbline 116
; 	aes110_input_source = EEPROMread(AES110_ADDRESS);
	ldi R16,217
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _aes110_input_source,R10
	.dbline 117
; 	WDR();
	wdr
	.dbline 118
; 	sdi12_input_source = EEPROMread(SDI12_ADDRESS);
	ldi R16,216
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _sdi12_input_source,R10
	.dbline 119
; 	WDR();
	wdr
	.dbline 120
; 	sdi34_input_source = EEPROMread(SDI34_ADDRESS);
	ldi R16,215
	ldi R17,0
	xcall _EEPROMread
	mov R10,R16
	sts _sdi34_input_source,R10
	.dbline 121
; 	}
	xjmp L15
L14:
	.dbline 122
;  else{
	.dbline 123
;     analog_input_source = 1;
	ldi R24,1
	sts _analog_input_source,R24
	.dbline 124
; 	aes75_input_source = 1;
	sts _aes75_input_source,R24
	.dbline 125
; 	aes110_input_source = 1;
	sts _aes110_input_source,R24
	.dbline 126
; 	sdi12_input_source = 1;
	sts _sdi12_input_source,R24
	.dbline 127
; 	sdi34_input_source = 1;
	sts _sdi34_input_source,R24
	.dbline 128
; 	}
L15:
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e RECALL _RECALL fc
;          data1 -> y+0
;    array_index -> R12
;          index -> R10
;         offset -> R20
	.even
_RECALL::
	xcall push_xgset303C
	mov R20,R16
	sbiw R28,8
	.dbline -1
	.dbline 132
; }
; /*************************************************************/
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 133
;  unsigned char index = offset, array_index = 0;
	mov R10,R20
	.dbline 133
	clr R12
	xjmp L18
L17:
	.dbline 136
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	.dbline 137
;  	data1[array_index] = EEPROMread(offset+index);
	mov R2,R10
	clr R3
	mov R16,R20
	clr R17
	add R16,R2
	adc R17,R3
	xcall _EEPROMread
	movw R24,R28
	mov R30,R12
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 138
; 	index++;
	inc R10
	.dbline 139
; 	array_index++;
	inc R12
	.dbline 142
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 143
; 	}
L18:
	.dbline 136
	mov R24,R20
	subi R24,248    ; addi 8
	cp R10,R24
	brlo L17
X5:
	.dbline 145
; 
;  return data1[CHANNELS];
	ldd R16,y+8
	.dbline -2
L16:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l data1 0 A[8:8]c
	.dbsym r array_index 12 c
	.dbsym r index 10 c
	.dbsym r offset 20 c
	.dbend
	.dbfunc e SAVE _SAVE fV
;          index -> R20,R21
;          data4 -> R22,R23
;          data3 -> R10,R11
;          data2 -> R12,R13
;          data1 -> R14,R15
	.even
_SAVE::
	xcall push_xgsetF0FC
	movw R12,R18
	movw R14,R16
	ldd R10,y+10
	ldd R11,y+11
	ldd R22,y+12
	ldd R23,y+13
	.dbline -1
	.dbline 149
; }
; 
; void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4)
; {
	.dbline 150
;  int index = 0;
	clr R20
	clr R21
	xjmp L23
L25:
	.dbline 155
;  
;  
;  while (index < 8){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data1))
; 		WDR();
	wdr
L26:
	.dbline 154
	movw R30,R14
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,32
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L25
X6:
	.dbline 158
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
	wdr
	.dbline 160
;  
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 161
; 	data1++;
	movw R24,R14
	adiw R24,1
	movw R14,R24
	.dbline 162
; 	}
L23:
	.dbline 153
	cpi R20,8
	ldi R30,0
	cpc R21,R30
	brlt L26
X7:
	xjmp L29
L31:
	.dbline 166
;  
;  while (index < 16){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data2))
; 		WDR();
	wdr
L32:
	.dbline 165
	movw R30,R12
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,32
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L31
X8:
	.dbline 169
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 171
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 172
; 	data2++;
	movw R24,R12
	adiw R24,1
	movw R12,R24
	.dbline 173
; 	}
L29:
	.dbline 164
	cpi R20,16
	ldi R30,0
	cpc R21,R30
	brlt L32
X9:
	xjmp L35
L37:
	.dbline 177
;  
;  while (index < 24){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data3))
; 		WDR();
	wdr
L38:
	.dbline 176
	movw R30,R10
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,32
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	movw R12,R16
	cpi R16,0
	cpc R16,R17
	brne L37
X10:
	.dbline 180
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 182
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 183
; 	data3++;
	movw R24,R10
	adiw R24,1
	movw R10,R24
	.dbline 184
; 	}
L35:
	.dbline 175
	cpi R20,24
	ldi R30,0
	cpc R21,R30
	brlt L38
X11:
	xjmp L41
L43:
	.dbline 188
;  
;  while (index < 32){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data4))
; 		WDR();
	wdr
L44:
	.dbline 187
	movw R30,R22
	ldd R18,z+0
	lds R2,_preset_index
	ldi R24,32
	mul R24,R2
	movw R16,R0
	add R16,R20
	adc R17,R21
	subi R16,255  ; offset = 1
	sbci R17,255
	xcall _EEPROMwrite
	movw R10,R16
	cpi R16,0
	cpc R16,R17
	brne L43
X12:
	.dbline 191
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 193
; 	
; 	index++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 194
; 	data4++;
	subi R22,255  ; offset = 1
	sbci R23,255
	.dbline 195
; 	}
L41:
	.dbline 186
	cpi R20,32
	ldi R30,0
	cpc R21,R30
	brlt L44
X13:
	.dbline -2
L21:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r index 20 I
	.dbsym r data4 22 pc
	.dbsym r data3 10 pc
	.dbsym r data2 12 pc
	.dbsym r data1 14 pc
	.dbend
;  
; }
