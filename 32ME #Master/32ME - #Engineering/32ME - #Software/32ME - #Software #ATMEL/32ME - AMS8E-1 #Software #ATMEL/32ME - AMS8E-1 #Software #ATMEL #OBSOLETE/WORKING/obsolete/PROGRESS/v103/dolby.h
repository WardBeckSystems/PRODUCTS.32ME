#ifndef __DOLBY_H
#define __DOLBY_H

#define CAT1					BIT0
#define CAT2					BIT1
#define NO_CAT					0

#define ERROR				0
#define OK					1

#define DOLBY_INSTALLED	       	 		 PINE & BIT7
#define DOLBY_ERROR_COUNTER				 2000
#define DOLBY_AUDIO_CAT_ERROR_FLAG 		 PING & BIT1
#define DOLBY_CAT_AUDIO_ERROR_COUNTER	 10000
#define DOLBY_AUDIO_SILENCE_ERROR_FLAG 	 ALTERA18 & BIT5
#define DOLBY_RESET_CARD				 PORTE &= ~BIT2
#define DOLBY_UNRESET_CARD				 PORTE |= BIT2

extern unsigned char reset_552;
extern unsigned char Dolby_card_installed;
extern unsigned char dialnorm_enable, pdialnorm_enable;
extern unsigned char dialnorm_settings;
extern unsigned char pDolby_card_installed;
extern unsigned char prologic_disable;
extern unsigned char Dolby_card_stable;

extern unsigned char dolby_read;
extern unsigned char dolby_changed;
extern unsigned int  dolby_change_counter;

extern unsigned char dolby_audio_cat_error;
extern unsigned int dolby_audio_cat_error_counter;
extern unsigned char dolby_error_check_complete;
extern unsigned int dolby_audio_cat_not_error_counter;
extern unsigned char cat_error_counter;

extern void RESET_DOLBY(void);
extern void DOLBY_DECODER_STATUS(void);
extern void DOLBY_DECODER_STABILITY(void);
extern void timer3_init(void);
extern void init_DOLBY(void);
extern void DOLBY_CAT552_AUDIO_ERROR_CHECK(void);

#endif

