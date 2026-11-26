#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 33 "C:\iccv7avr\include\eeprom.h"
int EEPROMwrite( int location, unsigned char);
unsigned char EEPROMread( int);

void EEPROMReadBytes(int addr, void *ptr, int size);
void EEPROMWriteBytes(int addr, void *ptr, int size);

#line 475 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\common.h"
extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
extern unsigned char inputs_enabled;
extern unsigned char screen_display;
extern unsigned char audio_source;
extern unsigned char refresh;
extern unsigned char screen;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
extern unsigned char volume_setup_level, volume_setup_hundreds, volume_setup_tens, volume_setup_ones;
extern char volume_setup[9];

extern unsigned int switch1, switch2; 
extern unsigned char encoder1_data, encoder2_data; 
extern unsigned char shaft_encoder1, shaft_encoder2; 
extern signed char encoder_action1, encoder_action2; 
extern unsigned char encoder_state1; 
extern unsigned char encoder_state2, encoder_state2_large, encoder_state2_fine; 
extern unsigned char counter, LARGE_change, FINE_change; 
extern unsigned char FINE_counter; 
extern unsigned char release1, switch1_counter;
extern unsigned char release2, switch2_counter;

extern unsigned char preset;
extern unsigned char input;
extern unsigned char preset_tally;
extern unsigned char input_refresh;
extern unsigned int activity_counter;
extern unsigned char communication_mode;
extern unsigned char input_number;
extern unsigned char s_input_number;
extern unsigned char preset_selector;
extern unsigned int communication_monitor_counter;
extern unsigned char preset_index;
extern unsigned char command1, command2;
extern unsigned char mix_channelsA_Ldata;
extern unsigned char mix_channelsB_Ldata;
extern unsigned char mix_channelsC_Ldata;
extern unsigned char mix_channelsD_Ldata;
extern unsigned char mix_channelsA_Rdata;
extern unsigned char mix_channelsB_Rdata;
extern unsigned char mix_channelsC_Rdata;
extern unsigned char mix_channelsD_Rdata;
extern unsigned char user_change;
extern unsigned char information_refresh;
extern unsigned char communication_refresh;
extern char presets[];
extern char InputSources[];
extern char line2[];
extern unsigned char HD_SD;
extern unsigned char mode;
extern unsigned char multi;

extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);

extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);

extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);

extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);

extern void SAVE_INPUT_SOURCE_INFORMATION(void);
extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
extern void PROCESS_PRESET_SOURCES(void);
extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);

extern void wait(int time);
extern unsigned char INVERT_DATA(unsigned char data);
#line 25 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\Atmega128Driver.h"
void atmelWrite(volatile unsigned char *port, int pin, int data );
int atmelReadPin(volatile unsigned char *port, int pin);
void atmelIOPortInit(volatile unsigned char *setPort, int setPin, volatile unsigned char *setDDR, int setDirection, int setPullDirection);
unsigned char atmelReadPinUC(volatile unsigned char *port, int pin);
#line 13 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\TimerLib.h"
static unsigned char timerSel;
static unsigned char time;





























































void timerReset(char timerSelx);
void timerOn(unsigned char timerSelx);
void timerInit(unsigned char timerSelx, unsigned char durationx);
void timerOff(unsigned char timerSelx);

#line 52 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\ExternalInterrupt.h"
void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger);
void interruptTriggerSetup(int intPin, int intTrigger);
void interruptEnable(int intPin);


#line 69 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\RotaryEncoder.h"
extern unsigned int rotaryEncoder_currentstate; 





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





void switchExternalInterrupt_isr(void); 
void pushbuttonOverflow_isr(void);
void rotEncInit(volatile unsigned char *upPortx, int upPinx, volatile unsigned char *downPortx, int downPinx, volatile unsigned char *switchPortx, int switchPinx);
unsigned char rotEncReadAndTranslate(void);
void rotEncUsingInterruptsInit(unsigned char timerSelectx, volatile unsigned char *upPortx, int upBitx, volatile unsigned char *upDDRx, volatile unsigned char *downPortx, int downBitx, volatile unsigned char *downPinx, volatile unsigned char *downDDRx, volatile unsigned char *switchPortx, int switchBitx, volatile unsigned char *switchPinx, volatile unsigned char *switchDDRx);
void rotEncDebug (void);
void rotaryEncoderStateMachine(unsigned int pushbuttonCounterx);
void rotEncSwitchSetState (unsigned char switchHoldTimex, unsigned char switchTimeOutx );
unsigned char rotEncGetCurrentState (void);
unsigned char rotEncGetRotation(void);
unsigned char rotEncGetLevel(void);
unsigned char rotEncGetPair(void);
unsigned char rotEncGetGroup(void);
unsigned char rotEncGetSampleRate(void);
void rotEncLevelInit (unsigned char levelMaxx, unsigned char levelMinx, unsigned char levelStartUpx);


#line 11 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\control.h"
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



#line 35 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.h"
void SHIFT_OUT(unsigned char data_out);


void AMS8Init32SelectorIO(void);
unsigned int AMS8ToggleSelector(void);
static void AMS832SelectorOn(void);
static void AMS832SelectorOff(void);
static void AMS864SelectorOn(void);
static void AMS864SelectorOff(void);

void ACTIVITY_MONITOR(void);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);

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

#line 5 "H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\AMS8-5.c"
extern unsigned char thirtyTwoMEAudioStatus; 

extern char Volume[]; 
extern char PairSel[]; 
extern char Sel3264[]; 
extern char sampleRateScreen[]; 

extern char line4[]; 
extern char line5[]; 
extern unsigned char pairSelect;




static unsigned int selectorToggle = 0; 


void SHIFT_OUT(unsigned char data_out)
{
 unsigned char i;

 (*(volatile unsigned char *)0x3B) &= ~0x04;
 (*(volatile unsigned char *)0x3B) &= ~0x01; 

 for (i=0;i<8;i++) 
 {
 if ((data_out & 0x80) == 0)
 (*(volatile unsigned char *)0x3B) &= ~0x02; 
 else
 (*(volatile unsigned char *)0x3B) |= 0x02; 

 data_out = data_out << 1; 

 (*(volatile unsigned char *)0x3B) |= 0x01;
 (*(volatile unsigned char *)0x3B) &= ~0x01;
 }

 (*(volatile unsigned char *)0x3B) |= 0x04;
}










void ams8FunctionalStateMachine(unsigned char encoderActionx)
{
 switch (rotaryEncoder_currentstate)
 {
 case 1:

 screen = 101;
 setup = 242;
 communication_mode = 101;
 screen_display = 10;
 if (encoderActionx == 1)
 {
 if (volume_setup_level >= 76)
 volume_setup_level = 76; 
 else
 volume_setup_level++; 
 }
 else if (encoderActionx == 2)
 {
 if (volume_setup_level <= 0)
 volume_setup_level = 0; 
 else
 volume_setup_level--; 
 }
 PROCESS_VOLUME_INFORMATION(volume_setup_level);
 SIEMENS8_lcd_display(line5);

 break;

 case 2:

 screen_display = 10;
 SIEMENS8_lcd_display(PairSel);

 if (encoderActionx == 1)
 { 
 if ((0x7F & pairSelect) == PAIR_SELECT_MAX)
 {
 pairSelect = pairSelect - PAIR_SELECT_MAX;
 }
 else 
 { 
 pairSelect = pairSelect + 2;
 }

 } 

 else if (encoder_action2 == 2)
 {
 if ((0x7F & pairSelect) == PAIR_SELECT_MIN)
 {
 pairSelect = pairSelect + PAIR_SELECT_MAX;

 }
 else
 { 
 pairSelect = pairSelect - 2;

 }


 }
 else
 {
 asm("nop"); 
 }
 break;

 case 3:

 thirtyTwoMEAudioStatus = 0;
 screen_display = 10;

 ams8ToggleBit(thirtyTwoMEAudioStatus, 0x01);

 SIEMENS8_lcd_display(Sel3264);



 break;

 case 4:

 screen_display = 10;
 SIEMENS8_lcd_display(sampleRateScreen);



 break;

 default: 

 break;

 }

 encoder_action2 = 0;

}

unsigned char ams8ToggleBit(unsigned char bytex, unsigned char bitx)
{
 unsigned char tempByte;


 tempByte = bytex;
 tempByte = ~tempByte;
 tempByte &= (tempByte & bitx);


 bytex &= ~bitx;
 bytex |= tempByte;

 return bytex;
}









void AMS8Init32SelectorIO(void)
{


 atmelIOPortInit(&(*(volatile unsigned char *)0x35), (1 << (1)), &(*(volatile unsigned char *)0x34), 1, 0);


 atmelIOPortInit(&(*(volatile unsigned char *)0x35), (1 << (0)), &(*(volatile unsigned char *)0x34), 1, 0);

 AMS832SelectorOn(); 
 AMS864SelectorOff();

}












unsigned int AMS8ToggleSelector(void)
{
 selectorToggle = ~selectorToggle;

 if (selectorToggle == 0)
 {
 AMS864SelectorOff();
 AMS832SelectorOn();

 return selectorToggle;
 }
 else
 {
 AMS832SelectorOff();
 AMS864SelectorOn();

 return selectorToggle;
 } 
}






static void AMS832SelectorOn(void)
{
 atmelWrite( &(*(volatile unsigned char *)0x35), (1 << (0)), 1 );
}






static void AMS832SelectorOff(void)
{
 atmelWrite( &(*(volatile unsigned char *)0x35), (1 << (0)), 0 );
}






static void AMS864SelectorOn(void)
{
 atmelWrite( &(*(volatile unsigned char *)0x35), (1 << (1)), 1 );
}

static void AMS864SelectorOff(void)
{
 atmelWrite( &(*(volatile unsigned char *)0x35), (1 << (1)), 0 );
}

