//AMS8-5 

#ifndef __AMS85_H
#define __AMS85_H

#include <macros.h>
#include "common.h"
#include "Atmega128Driver.h"
#include "RotaryEncoder.h"
#include "control.h"

//shift leds
#define SHIFT_STROBE_LOW			PORTA &= ~BIT2
#define SHIFT_STROBE_HIGH			PORTA |= BIT2
#define SHIFT_CLOCK_LOW				PORTA &= ~BIT0
#define SHIFT_CLOCK_HIGH			PORTA |= BIT0
#define SHIFT_DATA_WRITE_LOW		PORTA &= ~BIT1
#define SHIFT_DATA_WRITE_HIGH		PORTA |= BIT1
#define BIT_COUNTER					8

// 32 Selector
#define SEL64PORT					PORTC
#define SEL64PIN					1
#define	SEL64DDR					DDRC

#define SEL32PORT   				PORTC
#define SEL32PIN					0
#define SEL32DDR					DDRC


// global variables
//extern unsigned char thirtyTwoMEAudioStatus;


void SHIFT_OUT(unsigned char data_out);

/*====== 1-32, 33-64 selector function prototype -=========*/
void AMS8Init32SelectorIO(void);
unsigned int AMS8ToggleSelector(void);
static void AMS832SelectorOn(void);
static void AMS832SelectorOff(void);
static void AMS864SelectorOn(void);
static void AMS864SelectorOff(void);

void ACTIVITY_MONITOR(void);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
//unsigned char INVERT_DATA(unsigned char data);
void TRANSLATE_PUSHBUTTONS(unsigned char data);
void UPDATE_DISPLAY(void);
void DEBOUNCE_PUSHBUTTONS(void);
void TRANSLATE_SWITCHES(unsigned char data);
void PROCESS_PUSHBUTTONS(void);
extern unsigned char SOURCE_CHANGE(unsigned char input_source);
extern unsigned char SAVE_SOURCE(unsigned char data);
void SAVE_INPUT_SOURCE_INFORMATION(void);
extern void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1);
void PROCESS_EXT_VOLUME_INFORMATION(unsigned char volume_level1);
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
void LEFT_ENCODER_UPDATE(void);
void RIGHT_ENCODER_UPDATE(void);
void PROCESS_METADATA_INFORMATION(void);
void PROCESS_DOLBYDIGITAL_INFORMATION(void);
void PROCESS_DOLBYE_INFORMATION(void);
void PROCESS_DD_CONFIGURATION_INFORMATION(void);
void PROCESS_DE_CONFIGURATION_INFORMATION(void);
void PROCESS_DIALNORM_INFORMATION(unsigned char ProgramN);
void PROCESS_MIXLEVEL_INFORMATION(unsigned char ProgramN);
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data);
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
void PROCESS_REFERENCE_SOURCE(void);
void PROCESS_PRESET_SOURCES(void);

void ams8FunctionalStateMachine(unsigned char encoderActionx);

#endif
