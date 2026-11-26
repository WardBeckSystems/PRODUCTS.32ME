#ifndef __SHAFT_ENCODER1_H
#define __SHAFT_ENCODER1_H

extern unsigned char switch1, release1, encoder1_data;
extern signed char encoder_action1;

extern void SWITCH_ENCODER1(void);
extern unsigned char READ_ENCODER1(void);
extern void DEBOUNCE_ENCODER1(void);
extern void SHAFT_ENCODER1(void);
extern unsigned char READ_SHAFT_ENCODER1(void);
extern void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
extern void PROCESS_SHAFT_ENCODER1(unsigned char shaft);

#endif
