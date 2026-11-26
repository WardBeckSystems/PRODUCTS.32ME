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

#line 474 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\common.h"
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
#line 3 "H:\AMS8\AMS8-1B\Software\atmel\Ams8-5\test\uart0.c"
unsigned char uart_rx_data0, uart_tx_data0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_rx_buffer0[64+1];
unsigned char uart_rx_index0 = 64, uart_tx_index0 = 0;
unsigned char uart_received0 = 0;

void uart0_init(void);
void UART0_disable(void);
void UART0_enable(void);
unsigned char UART0_receive(void);
void UART0_RX_RESET(void);
void UART0_transmit(unsigned char data);
void UART0_receive_buffer(unsigned char data);









void uart0_init(void)
{
 (*(volatile unsigned char *)0x2A) = 0x00; 
 (*(volatile unsigned char *)0x2B) = 0x00;
 (*(volatile unsigned char *)0x95) = 0x06;
 (*(volatile unsigned char *)0x29) = 0x1F; 
 (*(volatile unsigned char *)0x90) = 0x00; 
 (*(volatile unsigned char *)0x2A) = 0x98;

 (UART0_TX_PORT) |= (uart0_tx_pin); 
 (UART0_RX_PORT) &= ~(uart0_rx_pin); 

}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
 uart_rx_data0 = (*(volatile unsigned char *)0x2C);

 uart_new_data_sorted0++;
 if (uart_rx_index0 == 64){
 uart_rx_index0 = 0;
 uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
 }
 else{
 uart_rx_index0++;
 uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
 }
}

void UART0_disable(void)
{
 (*(volatile unsigned char *)0x2A) &= ~0x80;
}

void UART0_enable(void)
{
 (*(volatile unsigned char *)0x2A) |= 0x80;
}

unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;


 if (((*(volatile unsigned char *)0x2B) & 0x80) != 0){ 

 if (((*(volatile unsigned char *)0x2B) & (0x10|0x08|0x04)) == 0){ 
 i = (*(volatile unsigned char *)0x2C);
 uart_received0++;
 }
 else{
 dummy = (*(volatile unsigned char *)0x2C);
 UART0_RX_RESET(); 
 }
 }
 return i;
}

void UART0_RX_RESET(void)
{
 (*(volatile unsigned char *)0x2A) &= ~0x10; 
 wait(500);
 (*(volatile unsigned char *)0x2A) |= 0x10; 
} 

void UART0_transmit(unsigned char data)
{
 if (((*(volatile unsigned char *)0x2B) & 0x20) != 0){ 
 (*(volatile unsigned char *)0x2C) = data;
 uart_tx_data0++;
 }
}

void UART0_receive_buffer(unsigned char data)
{
 if (uart_received0 != 0){
 uart_received0--;
 uart_new_data_sorted0++;
 if (uart_rx_index0 == 64){
 uart_rx_index0 = 0;
 uart_rx_buffer0[uart_rx_index0] = data;
 }
 else{
 uart_rx_index0++;
 uart_rx_buffer0[uart_rx_index0] = data;
 }
 }
}
