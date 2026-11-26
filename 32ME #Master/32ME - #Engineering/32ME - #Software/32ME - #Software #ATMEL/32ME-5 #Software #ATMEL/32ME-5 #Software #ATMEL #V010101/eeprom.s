	.module eeprom.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\eeprom.c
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
	clr R19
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
	ldi R30,0
	cpc R17,R30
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
	ldi R19,0
	ldi R16,230
	ldi R17,0
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L10
X2:
	.dbline 76
; 	
; 	/*WDR();
;  	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
; 	WDR();
; 	SAVE_DATA(OUTPUT_ADDRESS, output);
; 	WDR();
; 	SAVE_DATA(SPEAKER_ADDRESS, speaker);
; 	WDR();
; 	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
; 	WDR();
; 	SAVE_DATA(AES75_ENABLED_ADDRESS, aes75_enabled);
; 	WDR();
; 	SAVE_DATA(REFERENCE_ADDRESS, reference);
; 	WDR();
; 	SAVE_DATA(MULTI_ADDRESS, multi);
; 	WDR();
; 	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
; 	WDR();
; 	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
; 	WDR();
; 	SAVE_DATA(MONITOR_MODE_ADDRESS, monitor_mode_output);
; 	WDR();
; 	SAVE_DATA(SOURCE_ADDRESS, source);
; 	WDR();
; 	SAVE_DATA(ANALOG_ADDRESS, analog_input_source);
; 	WDR();
; 	SAVE_DATA(AES75_ADDRESS, aes75_input_source);
; 	WDR();
; 	SAVE_DATA(AES110_ADDRESS, aes110_input_source);
; 	WDR();
; 	SAVE_DATA(SDI12_ADDRESS, sdi12_input_source);
; 	WDR();
; 	SAVE_DATA(SDI34_ADDRESS, sdi34_input_source);
; 	*/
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
	brne L14
X3:
	.dbline 86
	.dbline 87
;  	/*WDR();
L14:
	.dbline -2
L13:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbend
	.dbfunc e RECALL2 _RECALL2 fc
;           data -> R10
;        address -> R10
	.even
_RECALL2::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 132
; 	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
; 	volume = volume_setup_level;
; 	ext_volume = volume;
; 	WDR();
; 	output = EEPROMread(OUTPUT_ADDRESS);
; 	WDR();
; 	speaker = EEPROMread(SPEAKER_ADDRESS);
; 	WDR();
; 	cal_level = EEPROMread(CALIBRATION_ADDRESS);
; 	WDR();
; 	aes75_enabled = EEPROMread(AES75_ENABLED_ADDRESS);
; 	WDR();
; 	reference = EEPROMread(REFERENCE_ADDRESS);
; 	WDR();
; 	multi = EEPROMread(MULTI_ADDRESS) & 0x3F;
; 	WDR();
; 	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
; 	WDR();
; 	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
; 	WDR();
; 	monitor_mode_output = EEPROMread(MONITOR_MODE_ADDRESS);
; 	WDR();
; 	source = EEPROMread(SOURCE_ADDRESS);
; 	WDR();
; 	analog_input_source = EEPROMread(ANALOG_ADDRESS);
; 	WDR();
; 	aes75_input_source = EEPROMread(AES75_ADDRESS);
; 	WDR();
; 	aes110_input_source = EEPROMread(AES110_ADDRESS);
; 	WDR();
; 	sdi12_input_source = EEPROMread(SDI12_ADDRESS);
; 	WDR();
; 	sdi34_input_source = EEPROMread(SDI34_ADDRESS);
; 	}
;  else{
;     analog_input_source = 1;
; 	aes75_input_source = 1;
; 	aes110_input_source = 1;
; 	sdi12_input_source = 1;
; 	sdi34_input_source = 1;
; 	*/}
; }
; /*************************************************************/
; unsigned char RECALL2(unsigned char address)
; {
	.dbline 135
;  	unsigned char data;
; 	
; 	data = EEPROMread(address);
	mov R16,R10
	clr R17
	xcall _EEPROMread
	mov R10,R16
	.dbline 139
; 	
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 141
; 
;  	return data;
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r address 10 c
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
	.dbline 145
; }
; 
; unsigned char RECALL(unsigned char offset)
; {
	.dbline 146
;  unsigned char index = offset, array_index = 0;
	mov R10,R20
	.dbline 146
	clr R12
	xjmp L19
L18:
	.dbline 149
;  unsigned char data1[CHANNELS];
;  
;  while (index < (offset + 8)){
	.dbline 150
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
	.dbline 151
; 	index++;
	inc R10
	.dbline 152
; 	array_index++;
	inc R12
	.dbline 155
; 	
; 	// clear watchdog timer, just in case
; 	WDR();
	wdr
	.dbline 156
; 	}
L19:
	.dbline 149
	mov R24,R20
	subi R24,248    ; addi 8
	cp R10,R24
	brlo L18
X4:
	.dbline 158
; 
;  return data1[CHANNELS];
	ldd R16,y+8
	.dbline -2
L17:
	.dbline 0 ; func end
	adiw R28,8
	xjmp pop_xgset303C
	.dbsym l data1 0 A[8:8]c
	.dbsym r array_index 12 c
	.dbsym r index 10 c
	.dbsym r offset 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\eeprom.c
_time:
	.blkb 1
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; }
; /*
; void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4)
; {
;  int index = 0;
;  
;  
;  while (index < 8){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data1))
; 		WDR();
; 		
; 	// clear watchdog timer, just in case
;  	WDR();
;  
; 	index++;
; 	data1++;
; 	}
;  
;  while (index < 16){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data2))
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
; 	
; 	index++;
; 	data2++;
; 	}
;  
;  while (index < 24){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data3))
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
; 	
; 	index++;
; 	data3++;
; 	}
;  
;  while (index < 32){
;  	while (EEPROMwrite((preset_index*32)+index+1, *data4))
; 		WDR();
; 	 
; 	// clear watchdog timer, just in case
; 	WDR();
; 	
; 	index++;
; 	data4++;
; 	}
;  
; }*/
