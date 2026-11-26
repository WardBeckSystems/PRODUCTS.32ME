#ifndef __CONTROL_H
#define __CONTROL_H

#include "common.h"

// Control register mappings
#define	 GROUPSELREGBIT		BIT0
#define	 SAMPLERATESELREGBIT	(BIT1 | BIT2)


extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
extern unsigned char sdi12_enabled, sdi34_enabled;
extern unsigned char inputs_enabled;
extern unsigned char refresh;
extern unsigned char screen, screen_display;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
extern unsigned char mode;
extern unsigned char mode5_setup;
extern unsigned char prologic;

void RETURN_FROM_INPUT_SCREEN(void);
void PROCESS_SOURCE_INCREMENT(void);
void PROCESS_SOURCE_DECREMENT(void);
extern void MODE5_SOURCE_INCREMENT(void);
extern void MODE5_SOURCE_DECREMENT(void);



#endif