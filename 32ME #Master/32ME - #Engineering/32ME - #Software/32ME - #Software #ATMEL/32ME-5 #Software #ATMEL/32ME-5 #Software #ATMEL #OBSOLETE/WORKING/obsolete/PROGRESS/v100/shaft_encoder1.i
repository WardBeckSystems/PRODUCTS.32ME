#line 55 "C:\iccv7avr\include\macros.h"
void _StackCheck(void);
void _StackOverflowed(char);

#line 33 "C:\iccv7avr\include\eeprom.h"
int EEPROMwrite( int location, unsigned char);
unsigned char EEPROMread( int);

void EEPROMReadBytes(int addr, void *ptr, int size);
void EEPROMWriteBytes(int addr, void *ptr, int size);

#line 15 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\AMS8-5.h"
extern void SHIFT_OUT(unsigned char data_out);

#line 9 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\mode5.h"
extern unsigned char mode5_setup;
extern unsigned char mode5_input_source;

extern void MODE5_PRESET_SOURCES(void);
extern void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1);
extern void MODE5_INPUT_SOURCES(void);
extern void MODE5_AUDIO_SOURCE(unsigned char audio_source2);
extern unsigned char SAVE_MODE5_SOURCE(unsigned char data);
extern unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);

#line 4 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\cs84xx.h"
extern unsigned char Aformat, Astatus, Adata, lock_status;
extern unsigned int lock_counter;

extern void init_CS8416(void);
extern void CS8416_write_ALL(unsigned char address, unsigned char data);
extern void CS8416_write1(unsigned char address, unsigned char data);
extern void CS8416_write2(unsigned char address, unsigned char data);
extern void CS8416_write3(unsigned char address, unsigned char data);
extern void CS8416_write4(unsigned char address, unsigned char data);
extern void CS8416_write5(unsigned char address, unsigned char data);
extern void CS8416_write6(unsigned char address, unsigned char data);
extern void CS8416_write7(unsigned char address, unsigned char data);
extern void CS8416_write8(unsigned char address, unsigned char data);
extern void CS8416_write_data(unsigned char data_out);
extern unsigned char CS8416_read_data(void);
extern unsigned char CS8416_read1(unsigned char address);
extern unsigned char CS8416_read2(unsigned char address);
extern unsigned char CS8416_read3(unsigned char address);
extern unsigned char CS8416_read4(unsigned char address);
extern unsigned char CS8416_read5(unsigned char address);
extern unsigned char CS8416_read6(unsigned char address);
extern unsigned char CS8416_read7(unsigned char address);
extern unsigned char CS8416_read8(unsigned char address);
extern unsigned char CS8416_READ_LOCK_ALL(void);
extern void RESET_CS8416(void);

#line 8 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\eeprom.h"
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);
extern unsigned char READ_BOARD_ISSUE(unsigned char address);

#line 34 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\SIEMENS83.h"
extern void SIEMENS8_lcd_initialization(void);
extern void SIEMENS8_lcd_display(char *data1);
extern void SIEMENS8_lcd_display2(char *data1);

extern void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);

#line 477 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\common.h"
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
#line 14 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\shaft_encoder1.c"
unsigned char encoder1_data;
unsigned char switch1 = 0, release1 = 0;
unsigned char shaft_encoder1; 
signed char encoder_action1; 
unsigned char encoder_state1 = 0; 
unsigned char release1, switch1_counter;

void SWITCH_ENCODER1(void);
unsigned char READ_ENCODER1(void);
void DEBOUNCE_ENCODER1(void);
void SHAFT_ENCODER1(void);
unsigned char READ_SHAFT_ENCODER1(void);
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
void PROCESS_SHAFT_ENCODER1(unsigned char shaft);




void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1(); 
 DEBOUNCE_ENCODER1(); 
}

void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1(); 
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); 
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); 
}



unsigned char READ_ENCODER1(void)
{
 unsigned char i;



 i = ((*(volatile unsigned char *)0x33) & 0x04);

 return i;
} 

void DEBOUNCE_ENCODER1(void)
{
 if (release1 == 1){
 if (switch1_counter < 255)
 ++switch1_counter;
 else{
 switch1_counter = 0;
 release1 = 0;
 switch1 = 0;
 }
 }
}

unsigned char READ_SHAFT_ENCODER1(void)
{
 unsigned char i;



 i = (*(volatile unsigned char *)0x33);
 i = ((i & (0x10 | 0x08)) >> 3);

 return i;
} 

void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
{
 switch (encoder1){
 case 0:
 shaft_encoder1 = 0; 
 break;
 case 2:
 shaft_encoder1 = 2;
 break;
 case 1:
 shaft_encoder1 = 1;
 break;
 default:
 shaft_encoder1 = 3;
 } 
}

void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
{


 switch (encoder_state1+shaft){
 case 0:
 encoder_state1 = 0;
 break;
 case 1:
 encoder_state1 = 20;
 break;
 case 2: 
 encoder_state1 = 8;
 encoder_action1 = 1;

 break;
 case 3:
 encoder_state1 = 0;
 break;


 case 4:
 encoder_state1 = 0;
 break;
 case 5:
 encoder_state1 = 4;
 break;
 case 6:
 encoder_state1 = 4;
 break;
 case 7:
 encoder_state1 = 28;
 break;


 case 8:
 encoder_state1 = 16;
 break;
 case 9:
 encoder_state1 = 8;
 break;
 case 10:
 encoder_state1 = 8;
 break;
 case 11:
 encoder_state1 = 12;
 break;


 case 12:
 encoder_state1 = 12;
 break;
 case 13:
 encoder_state1 = 4;
 break;
 case 14:
 encoder_state1 = 24;
 break;
 case 15:
 encoder_state1 = 12;
 break;


 case 16:
 encoder_state1 = 16;
 break;
 case 17:
 encoder_state1 = 20;
 encoder_action1 = 2;

 break;
 case 18:
 encoder_state1 = 8;
 break;
 case 19:
 encoder_state1 = 16;
 break;


 case 20:
 encoder_state1 = 0;
 break;
 case 21:
 encoder_state1 = 20;
 break;
 case 22:
 encoder_state1 = 20;
 break;
 case 23:
 encoder_state1 = 28;
 break;


 case 24:
 encoder_state1 = 16;
 break;
 case 25:
 encoder_state1 = 24;
 break;
 case 26:
 encoder_state1 = 24;
 break;
 case 27:
 encoder_state1 = 12;
 break;


 case 28:
 encoder_state1 = 28;
 break;
 case 29:
 encoder_state1 = 4;
 break;
 case 30:
 encoder_state1 = 24;
 break;
 default:
 encoder_state1 = 28;
 }
}
