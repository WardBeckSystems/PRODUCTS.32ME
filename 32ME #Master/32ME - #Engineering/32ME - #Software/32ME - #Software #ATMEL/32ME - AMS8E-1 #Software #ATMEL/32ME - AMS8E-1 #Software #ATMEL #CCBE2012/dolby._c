
#include "common.h"

unsigned char reset_552 = 0xFF;
unsigned char Dolby_card_installed = NO;
unsigned char Dolby_card_status = NO;
unsigned int dolby_counter = 0;
unsigned char pDolby_card_installed = 0xFF;
unsigned char cat_error_counter = 0;

//unsigned char dialnorm_enable = NO, pdialnorm_enable = 0xFF;
//unsigned char dialnorm_settings = 0xFF;
//unsigned char prologic_disable = YES;
unsigned char Dolby_card_stable = NO;

unsigned char dolby_read = NO;
unsigned char dolby_changed = NO;
unsigned int  dolby_change_counter = 0;

unsigned char dolby_audio_cat_error = NO;
unsigned int dolby_audio_cat_error_counter = 0;
unsigned char dolby_error_check_complete = NO;
unsigned int dolby_audio_cat_not_error_counter = 0;

void RESET_DOLBY(void);
void DOLBY_DECODER_STATUS(void);
void DOLBY_DECODER_STABILITY(void);
void init_DOLBY(void);
void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);
extern RESET_SHARC(void);

/******************************************
void init_DOLBY(void)
{

 timer3_init();
}
 
/******************************************/
void RESET_DOLBY(void)
{
 if (Dolby_card_status == ERROR){ 
    if (dolby_counter <= (DOLBY_ERROR_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   dolby_counter++;			  // increment counter
	else{
    	Dolby_card_installed = NO;	  	  // decoder error has occurred
		dolby_counter = 0;
		//reboot_device = YES;
		
		Dolby_card_status = OK;			  //reset counters and status
		//reset_enable = YES;
		//reset_counter = RESET_VECTOR_CONSTANT;
		//clocks_stable = NO;
		//reset_552 = 0x00;
		PORTE &= ~BIT2;
		RESET_SHARC();
		PORTE |= BIT2;
			
		}
	}
 
 else if (Dolby_card_status == OK){ 
 	  Dolby_card_installed = YES;	  	 //decoder is functioning ok
	  dolby_counter = 0;
 	  }

 else{ 
  	Dolby_card_installed = YES;	  	// decoder is functioning ok
	dolby_counter = 0;	  		//restart counter
	}	
}
/*******************************************/
void DOLBY_DECODER_STATUS(void)
{
 if ((DOLBY_INSTALLED) == 0)
   Dolby_card_status = ERROR;
 else
   Dolby_card_status = OK;
 
 RESET_DOLBY();
}
/*******************************************/
void DOLBY_CAT552_AUDIO_ERROR_CHECK(void)
{
 if (dolby_error_check_complete == NO){
  if ((DOLBY_AUDIO_CAT_ERROR_FLAG) != NO){
	 dolby_audio_cat_not_error_counter = 0;
	 if (dolby_audio_cat_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	dolby_audio_cat_error_counter++;
	 else{
	 	 dolby_audio_cat_error = YES;
		 dolby_audio_cat_error_counter = 0;
		 dolby_error_check_complete = YES;
		 //ERROR_LED_ON;
		 cat_error_counter = YES;
		 
		 PORTE &= ~BIT2;
		 //RESET_SHARC();
		 wait_ms(500);
		 PORTE |= BIT2;
		
		 }
	 }
  else{
 	 dolby_audio_cat_error_counter = 0;
	 if (dolby_audio_cat_not_error_counter <= DOLBY_CAT_AUDIO_ERROR_COUNTER)
	 	dolby_audio_cat_not_error_counter++;
	 else{
	 	 dolby_audio_cat_error = NO;
		 dolby_audio_cat_not_error_counter = 0;
		 dolby_error_check_complete = YES;
		 }
	 }
   }
}
/**************************************************
//TIMER3 initialize - prescale:64
// WGM: 0) Normal, TOP=0xFFFF
// desired value: 33mSec
// actual value: 32.992mSec (0.0%)
void timer3_init(void)
{
 TCCR3B = 0x00; //stop
 TCNT3H = 0xEF; //setup
 TCNT3L = 0xE4;
 OCR3AH = 0x00;
 OCR3AL = 0x0C;
 OCR3BH = 0x00;
 OCR3BL = 0x0C;
 OCR3CH = 0x00;
 OCR3CL = 0x0C;
 ICR3H  = 0x00;
 ICR3L  = 0x0C;
 TCCR3A = 0x00;
 TCCR3B = 0x03; //start Timer
 TIMSK3 = BIT0; //enable timer3 overflow interrupt
}

#define TIME_CONSTANT	1
/*********************************************************
#pragma interrupt_handler timer3_ovf_isr:iv_TIMER3_OVF
void timer3_ovf_isr(void)
{
 if (dolby_read == YES){
	 if (dolby_change_counter <= TIME_CONSTANT)
	 	dolby_change_counter++;
	 else{
	 	 dolby_changed = YES;
		 dolby_change_counter = 0;
		 }
	 }
 
 //if (reset_enable == YES)
 //	reset_interrupt_enable = YES;
	
 //for 33 ms use below
 TCNT3H = 0xEF; //reload counter high value
 TCNT3L = 0xE4; //reload counter low value
}
*****************************************************/
   