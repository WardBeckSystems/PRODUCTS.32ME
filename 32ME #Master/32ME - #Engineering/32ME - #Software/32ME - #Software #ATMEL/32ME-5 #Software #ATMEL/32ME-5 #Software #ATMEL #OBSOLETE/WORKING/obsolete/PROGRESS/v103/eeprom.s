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
; }
;  
