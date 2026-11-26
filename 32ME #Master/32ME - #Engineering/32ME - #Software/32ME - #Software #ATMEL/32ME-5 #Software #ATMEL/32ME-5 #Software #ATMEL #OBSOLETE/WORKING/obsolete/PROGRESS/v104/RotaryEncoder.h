#ifndef __ROTARYENCODER_H
#define __ROTARYENCODER_H

#include "Main.h"
#include "common.h"
#include "SIEMENS83.h"
#include "eeprom.h"

unsigned char RENCAppendStatusBit(int bit_position, unsigned int status, unsigned char data);
void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);
void SWITCH_ENCODER1(void);
void SHAFT_ENCODER1(void);

unsigned char READ_ENCODER1(void);
unsigned char READ_ENCODER2(void);
unsigned char READ_SHAFT_ENCODER1(void);
unsigned char READ_SHAFT_ENCODER2(void);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
void SWITCH_ENCODER2(void);
void SHAFT_ENCODER2(void);
void DEBOUNCE_ENCODER1(void);
void DEBOUNCE_ENCODER2(void);

#endif