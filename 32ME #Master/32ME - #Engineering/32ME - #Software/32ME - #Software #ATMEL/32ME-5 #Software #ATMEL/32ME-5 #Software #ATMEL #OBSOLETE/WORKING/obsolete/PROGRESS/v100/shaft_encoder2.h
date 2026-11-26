#ifndef __SHAFT_ENCODER2_H
#define __SHAFT_ENCODER2_H

extern unsigned char switch2, release2, encoder2_data;
extern signed char encoder_action2;

extern void SWITCH_ENCODER2(void);
extern unsigned char READ_ENCODER2(void);
extern void DEBOUNCE_ENCODER2(void);
extern void SHAFT_ENCODER2(void);
extern unsigned char READ_SHAFT_ENCODER2(void);
extern void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
extern void PROCESS_SHAFT_ENCODER2(unsigned char shaft);

#endif
