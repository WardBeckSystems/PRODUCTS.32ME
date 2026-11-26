	.module dolby.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
_reset_552::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e reset_552 _reset_552 c
_Dolby_card_installed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e Dolby_card_installed _Dolby_card_installed c
_Dolby_card_status::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e Dolby_card_status _Dolby_card_status c
_dolby_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_counter _dolby_counter i
_pDolby_card_installed::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e pDolby_card_installed _pDolby_card_installed c
_cat_error_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e cat_error_counter _cat_error_counter c
_prologic_disable::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e prologic_disable _prologic_disable c
_Dolby_card_stable::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e Dolby_card_stable _Dolby_card_stable c
_dolby_read::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_read _dolby_read c
_dolby_changed::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_changed _dolby_changed c
_dolby_change_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_change_counter _dolby_change_counter i
_dolby_audio_cat_error::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_audio_cat_error _dolby_audio_cat_error c
_dolby_audio_cat_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_audio_cat_error_counter _dolby_audio_cat_error_counter i
_dolby_error_check_complete::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_error_check_complete _dolby_error_check_complete c
_dolby_audio_cat_not_error_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbsym e dolby_audio_cat_not_error_counter _dolby_audio_cat_not_error_counter i
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	.dbfunc e RESET_DOLBY _RESET_DOLBY fV
	.even
_RESET_DOLBY::
	.dbline -1
	.dbline 41
; 
; #include "common.h"
; 
; unsigned char reset_552 = 0xFF;
; unsigned char Dolby_card_installed = NO;
; unsigned char Dolby_card_status = NO;
; unsigned int dolby_counter = 0;
; unsigned char pDolby_card_installed = 0xFF;
; unsigned char cat_error_counter = 0;
; 
; //unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
; //unsigned char dialnorm_settings = 0xFF;
; unsigned char prologic_disable = YES;
; unsigned char Dolby_card_stable = NO;
; 
; unsigned char dolby_read = NO;
; unsigned char dolby_changed = NO;
; unsigned int  dolby_change_counter = 0;
; 
; unsigned char dolby_audio_cat_error = NO;
; unsigned int dolby_audio_cat_error_counter = 0;
; unsigned char dolby_error_check_complete = NO;
; unsigned int dolby_audio_cat_not_error_counter = 0;
; 
; void RESET_DOLBY(void);
; void DOLBY_DECODER_STATUS(void);
; void DOLBY_DECODER_STABILITY(void);
; void init_DOLBY(void);
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
; extern RESET_SHARC(void);
; 
; /******************************************
; void init_DOLBY(void)
; {
; 
;  timer3_init();
; }
;  
; /******************************************/
; void RESET_DOLBY(void)
; {
	.dbline 42
;  if (Dolby_card_status == ERROR){ 
	lds R2,_Dolby_card_status
	tst R2
	brne L2
X0:
	.dbline 42
	.dbline 43
;     if (dolby_counter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	ldi R24,2000
	ldi R25,7
	lds R2,_dolby_counter
	lds R3,_dolby_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L4
X1:
	.dbline 44
; 	   dolby_counter++;			  // increment counter
	movw R24,R2
	adiw R24,1
	sts _dolby_counter+1,R25
	sts _dolby_counter,R24
	xjmp L3
L4:
	.dbline 45
; 	else{
	.dbline 46
;     	Dolby_card_installed = NO;	  	  // decoder error has occurred
	clr R2
	sts _Dolby_card_installed,R2
	.dbline 47
; 		dolby_counter = 0;
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 50
; 		//reboot_device = YES;
; 		
; 		Dolby_card_status = OK;			  //reset counters and status
	ldi R24,1
	sts _Dolby_card_status,R24
	.dbline 55
; 		//reset_enable = YES;
; 		//reset_counter = RESET_VECTOR_CONSTANT;
; 		//clocks_stable = NO;
; 		//reset_552 = 0x00;
; 		PORTE &= ~BIT2;
	cbi 0x3,2
	.dbline 56
; 		RESET_SHARC();
	xcall _RESET_SHARC
	.dbline 57
; 		PORTE |= BIT2;
	sbi 0x3,2
	.dbline 59
; 			
; 		}
	.dbline 60
; 	}
	xjmp L3
L2:
	.dbline 62
;  
;  else if (Dolby_card_status == OK){ 
	lds R24,_Dolby_card_status
	cpi R24,1
	brne L6
X2:
	.dbline 62
	.dbline 63
;  	  Dolby_card_installed = YES;	  	 //decoder is functioning ok
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 64
; 	  dolby_counter = 0;
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 65
;  	  }
	xjmp L7
L6:
	.dbline 67
; 
;  else{ 
	.dbline 68
;   	Dolby_card_installed = YES;	  	// decoder is functioning ok
	ldi R24,1
	sts _Dolby_card_installed,R24
	.dbline 69
; 	dolby_counter = 0;	  		//restart counter
	clr R2
	clr R3
	sts _dolby_counter+1,R3
	sts _dolby_counter,R2
	.dbline 70
; 	}	
L7:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_DECODER_STATUS _DOLBY_DECODER_STATUS fV
	.even
_DOLBY_DECODER_STATUS::
	.dbline -1
	.dbline 74
; }
; /*******************************************/
; void DOLBY_DECODER_STATUS(void)
; {
	.dbline 75
;  if ((DOLBY_INSTALLED) == 0)
	sbic 0x1,7
	rjmp L9
X3:
	.dbline 76
;    Dolby_card_status = ERROR;
	clr R2
	sts _Dolby_card_status,R2
	xjmp L10
L9:
	.dbline 78
;  else
;    Dolby_card_status = OK;
	ldi R24,1
	sts _Dolby_card_status,R24
L10:
	.dbline 80
;  
;  RESET_DOLBY();
	xcall _RESET_DOLBY
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e DOLBY_CAT552_AUDIO_ERROR_CHECK _DOLBY_CAT552_AUDIO_ERROR_CHECK fV
	.even
_DOLBY_CAT552_AUDIO_ERROR_CHECK::
	.dbline -1
	.dbline 84
; }
; /*******************************************/
; void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
; {
	.dbline 85
;  if (dolby_error_check_complete == NO){
	lds R2,_dolby_error_check_complete
	tst R2
	breq X8
	xjmp L12
X8:
X4:
	.dbline 85
	.dbline 86
;   if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO){
	lds R2,99
	sbrs R2,1
	rjmp L14
X5:
	.dbline 86
	.dbline 87
; 	 dolby_audio_cat_not_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 88
; 	 if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_dolby_audio_cat_error_counter
	lds R3,_dolby_audio_cat_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L16
X6:
	.dbline 89
; 	 	dolby_audio_cat_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_error_counter+1,R25
	sts _dolby_audio_cat_error_counter,R24
	xjmp L15
L16:
	.dbline 90
; 	 else{
	.dbline 91
; 	 	 dolby_audio_cat_error = YES;
	ldi R24,1
	sts _dolby_audio_cat_error,R24
	.dbline 92
; 		 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 93
; 		 dolby_error_check_complete = YES;
	sts _dolby_error_check_complete,R24
	.dbline 95
; 		 //ERROR_LED_ON;
; 		 cat_error_counter = YES;
	sts _cat_error_counter,R24
	.dbline 97
; 		 
; 		 PORTE &= ~BIT2;
	cbi 0x3,2
	.dbline 99
; 		 //RESET_SHARC();
; 		 wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 100
; 		 PORTE |= BIT2;
	sbi 0x3,2
	.dbline 102
; 		
; 		 }
	.dbline 103
; 	 }
	xjmp L15
L14:
	.dbline 104
;   else{
	.dbline 105
;  	 dolby_audio_cat_error_counter = 0;
	clr R2
	clr R3
	sts _dolby_audio_cat_error_counter+1,R3
	sts _dolby_audio_cat_error_counter,R2
	.dbline 106
; 	 if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	ldi R24,10000
	ldi R25,39
	lds R2,_dolby_audio_cat_not_error_counter
	lds R3,_dolby_audio_cat_not_error_counter+1
	cp R24,R2
	cpc R25,R3
	brlo L18
X7:
	.dbline 107
; 	 	dolby_audio_cat_not_error_counter++;
	movw R24,R2
	adiw R24,1
	sts _dolby_audio_cat_not_error_counter+1,R25
	sts _dolby_audio_cat_not_error_counter,R24
	xjmp L19
L18:
	.dbline 108
; 	 else{
	.dbline 109
; 	 	 dolby_audio_cat_error = NO;
	clr R2
	sts _dolby_audio_cat_error,R2
	.dbline 110
; 		 dolby_audio_cat_not_error_counter = 0;
	clr R3
	sts _dolby_audio_cat_not_error_counter+1,R3
	sts _dolby_audio_cat_not_error_counter,R2
	.dbline 111
; 		 dolby_error_check_complete = YES;
	ldi R24,1
	sts _dolby_error_check_complete,R24
	.dbline 112
; 		 }
L19:
	.dbline 113
; 	 }
L15:
	.dbline 114
;    }
L12:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbend
; }
; /**************************************************
; //TIMER3 initialize - prescale:64
; // WGM: 0) Normal, TOP=0xFFFF
; // desired value: 33mSec
; // actual value: 32.992mSec (0.0%)
; void timer3_init(void)
; {
;  TCCR3B = 0x00; //stop
;  TCNT3H = 0xEF; //setup
;  TCNT3L = 0xE4;
;  OCR3AH = 0x00;
;  OCR3AL = 0x0C;
;  OCR3BH = 0x00;
;  OCR3BL = 0x0C;
;  OCR3CH = 0x00;
;  OCR3CL = 0x0C;
;  ICR3H  = 0x00;
;  ICR3L  = 0x0C;
;  TCCR3A = 0x00;
;  TCCR3B = 0x03; //start Timer
;  TIMSK3 = BIT0; //enable timer3 overflow interrupt
; }
; 
; #define TIME_CONSTANT	1
; /*********************************************************
; #pragma interrupt_handler timer3_ovf_isr:iv_TIMER3_OVF
; void timer3_ovf_isr(void)
; {
;  if (dolby_read == YES){
; 	 if (dolby_change_counter <= TIME_CONSTANT)
; 	 	dolby_change_counter++;
; 	 else{
; 	 	 dolby_changed = YES;
; 		 dolby_change_counter = 0;
; 		 }
; 	 }
;  
;  //if (reset_enable == YES)
;  //	reset_interrupt_enable = YES;
; 	
;  //for 33 ms use below
;  TCNT3H = 0xEF; //reload counter high value
;  TCNT3L = 0xE4; //reload counter low value
; }
; *****************************************************/
;    
