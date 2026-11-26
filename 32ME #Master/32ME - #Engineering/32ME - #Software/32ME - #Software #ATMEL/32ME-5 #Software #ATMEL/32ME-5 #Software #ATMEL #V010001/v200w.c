//Ams8-5 V2.00 Standard for AMS8-1 Main Board Revision
//September 20, 2007

//128K of Program Flash
//4k of EEPROM and SRAM

//Added a menu option for volume level upon startup

#include "common.h"
#include "RotaryEncoder.h"
#include "UARTAt128.h"
#include "PinAssignment.h"


/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
//Ali-Add Start
#define PAIR_SELECT_MAX		30
#define PAIR_SELECT_MIN		0
unsigned char pairSelect = 0;
unsigned char pairSelectP = 0;
unsigned char pairEncoderPressed = NO;
unsigned int encoderSwitchToggle = NO;
unsigned int thirtyTwoSelect = 0;
//Ali-Add End
unsigned int com_counter0, transmit_counter0;
unsigned int com_counter1, transmit_counter1;
unsigned int save_source_counter = NO_ACTIVITY_THRESHOLD;

unsigned char data_available1 = YES, uart_tx_data1, uart_byte1 = 1;
unsigned char uart_received1, sdi_carrier_lock = 0, sdi_audio_lock = 0;
unsigned char sdi_data_in, sdi_check = 0, sdi_check_counter = 0;
unsigned char sdi_data_out1 = 0xF0, sdi_data_out2 = SDI_SOURCE1;

// plo rem modularization unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
unsigned char information_refresh = NO;
/* rem by plo for modularization
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;*/

unsigned char tx_send_data0 = 0, rx_index0 = 0;
// rem by plo modularization unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];

unsigned char mute=0, analog=0, multi_mode = NO;
unsigned char pb_release, pb_counter;

unsigned char preset=0, preset_tally=0, preset_hold, preset_left_or_right = LEFT;
unsigned char preset_index = PRESETA;
unsigned int preset_counter;
unsigned char preset_selector = LEFT_AND_RIGHT_OFF;

unsigned char reference = INTERNAL;
//Ali-Rem unsigned char screen = INFORMATION_SCREEN, display = 0, source = AES75, s_input_number = NO1, input = 0x02, input_number = NO1;
unsigned char screen = INFORMATION_SCREEN, display = 0, source = SDI12, s_input_number = NO1, input = 0x02, input_number = NO1; //Ali-Add
unsigned char psource = AES75;
unsigned char level=15, audio=0, volume=VOLUME_START_UP, refresh, mute_level = VOLUME_START_UP;
unsigned char volume_hundreds = VOL_HUND_START, volume_tens = VOL_TENS_START, volume_ones = VOL_ONES_START;
unsigned char volume_hundreds1 = VOL_HUND_START, volume_tens1 = VOL_TENS_START, volume_ones1 = VOL_ONES_START;
unsigned char mode_select1;
unsigned char multi = NO1;

unsigned char ext_volume=VOLUME_START_UP;
unsigned char ext_volume_hundreds = VOL_HUND_START, ext_volume_tens = VOL_TENS_START, ext_volume_ones = VOL_ONES_START;
unsigned char ext_volume_hundreds1 = VOL_HUND_START, ext_volume_tens1 = VOL_TENS_START, ext_volume_ones1 = VOL_ONES_START;

unsigned char communication_mode = SETUP_SCREEN, communication_refresh;
unsigned int communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD-3;

unsigned char display_max = CONFIGURATION, display_min = COPYRIGHT;
unsigned char screen_display = INFORMATION_SCREEN;

unsigned int activity_counter;
unsigned char setup_sequence, setup = VERSION_DISPLAY_SCREEN;
unsigned char speaker = ON, mode = NORMAL_OPERATION, setup_screen_mode = NORMAL_OPERATION, output = VARIABLE;

unsigned char pushbuttons, pb=NO, led_refresh=NO, leds, input_refresh=YES;
unsigned char assigns_input_source=1, aes75_input_source=1, aes110_input_source=1, sdi12_input_source=1, sdi34_input_source=1;
unsigned char audio_source_max = AES110, audio_source_min = AES75;
unsigned char assign_source = AES75, assign_input = NO1;
unsigned char analog_input_source = 1, analog_available = YES;

unsigned char dialnorm_settings = YES;
unsigned char format = NO_LOCK, dialnorm = 100, configuration=0, speaker_mute=NO;
unsigned char format1 = NO_LOCK, dialnorm1 = 100, configuration1 = 0;
unsigned char reference_lock = YES;
unsigned char mixlevel = 5, mixlevel1 = 5;
unsigned char mixlevel_pgm = PROGRAM1, mixlevel_max = PROGRAM1;
unsigned char dialnorm_pgm = PROGRAM1, dialnorm_max = PROGRAM1;
unsigned char dialnorm_min = PROGRAM1, mixlevel_min = PROGRAM1;
unsigned char frame_rate = 55, frame_rate1 = 55;
unsigned char data_rate = 55, data_rate1 = 55;
unsigned char output4_settings = IN4;
unsigned char save_source = NO;

unsigned char prologic = YES, prologic_hold = YES;

unsigned char no_com;

unsigned char command1, command2, command3 = NO1;
unsigned char command4, command5, command6;
unsigned char command7, command8, command9;
unsigned char command10, command11;

unsigned char commandL1, commandL2, commandL3;
unsigned char commandL4, commandL5, commandL6;
unsigned char commandL7, commandL8;

unsigned char commandR1, commandR2, commandR3;
unsigned char commandR4, commandR5, commandR6;
unsigned char commandR7, commandR8;

unsigned char voiceover = NO, voiceover_tally = 0;
unsigned char monitor_output = LEFT_RIGHT_OUTPUT;
unsigned char dim_level = DIM_START_UP, dim_hundreds = DIM_HUND_START, dim_tens = DIM_TENS_START, dim_ones = DIM_ONES_START;
unsigned char cal_level = CAL_START_UP, cal_hundreds = CAL_HUND_START, cal_tens = CAL_TENS_START, cal_ones = CAL_ONES_START;
 
unsigned char mix_information_change = NO;
unsigned char gain_index = CHANNEL1;
unsigned char user_change = NO;

unsigned char extended_bitstream_request = NOT_APPLICABLE;
unsigned char extended_bitstream_request_rec = NOT_APPLICABLE;
unsigned char extended_bitstream_request_data = NOT_APPLICABLE;

unsigned char system_setup = SETUP_SCREEN;

unsigned char dolbybitstream, dolbysurround, centermix, surroundmix;
unsigned char rfovermodulation, begingain, endgain, roomtype;
unsigned char samplerate, bitdepth, originalbitstream, copyright;
unsigned char dchighpass, bandwidthlowpass, lfelowpass, surround3dbattn;
unsigned char surround90phase, adconverter, dolbyheadphone, dolbysurroundex;
unsigned char stereodownmix, ltrtsurround, lorosurround, ltrtcenter;
unsigned char lorocenter, dynamicrange, compression;

unsigned char dolbybitstream1, dolbysurround1, centermix1, surroundmix1;
unsigned char rfovermodulation1, begingain1, endgain1, roomtype1;
unsigned char samplerate1, bitdepth1, originalbitstream1, copyright1;
unsigned char dchighpass1, bandwidthlowpass1, lfelowpass1, surround3dbattn1;
unsigned char surround90phase1, adconverter1, dolbyheadphone1, dolbysurroundex1;
unsigned char stereodownmix1, ltrtsurround1, lorosurround1, ltrtcenter1;
unsigned char lorocenter1, dynamicrange1, compression1;

unsigned char dolbybitstream_pgm, dolbysurround_pgm, centermix_pgm;
unsigned char surroundmix_pgm, rfmodulation_pgm, roomtype_pgm;
unsigned char originalbitstream_pgm, copyright_pgm;
unsigned char program_max = PROGRAM1;

unsigned char setup_max = MONITOR_MODE_SCREEN;
unsigned char setup_min = EXIT_SYSTEM_SCREEN;

unsigned char aes75_enabled = YES, aes110_enabled = YES, analog_enabled = YES, sdi12_enabled = YES, sdi34_enabled = YES;
unsigned char inputs_enabled = 5;

unsigned char assignment1 = AES75_1, assignment2 = AES75_1, assignment3 = AES75_1, assignment4 = AES75_1;
unsigned char assign = ASSIGN1_SCREEN;
//unsigned char assign_max = AES110_4;
unsigned char assign_max = SDI_8;
unsigned char assign_min = AES75_1;

unsigned char sdi_available = NO, HD_SD;
unsigned char input_hold = INPUT1;

char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, NULL};
char op_line2[] = {SPACE, SPACE, chA, chM, chS, NO8, SPACE, SPACE, NULL};
char op_line3[] = {SPACE, SPACE, chv, NO1, NO0, NO2, SPACE, SPACE, NULL};
extern char line2[];// =    {NO7, NO5, OMEGA, SPACE, chL, cho, chR, cho, NULL};
char mute_temp[] = {SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, NULL};
extern char line4[];// =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
char information[] =    {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};
char loading[] = {VOLUME_BAR1, VOLUME_BAR2, VOLUME_BAR3, VOLUME_BAR4, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, NULL};
char ref_input[] = {chR, che, chf, SPACE, SPACE, chI, chn, cht, NULL};
char presets[] = {chP, chr, che, chs, che, cht, SPACE, SPACE, NULL};
char presetL[] = {SPACE, SPACE, chL, SPACE, chS, che, chl, SPACE, NULL};
char presetR[] = {SPACE, SPACE, chR, SPACE, chS, che, chl, SPACE, NULL};
extern char line5[];// = {SPACE, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char ext_vol[] = {chX, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char mix_mode[] = {chM, chi, chx, chS, che, cht, chu, chp, NULL};
char gain[] = {SPACE, SPACE, SPACE, SPACE, SPACE, NO0, NO0, SPACE, NULL};
char save[] = {SPACE, SPACE, chS, chA, chV, chE, chD, SPACE, NULL};
char error[] = {SPACE, SPACE, chE, chr, chr, cho, chr, SPACE, NULL};
char no_com0[] = {SPACE, chN, cho, SPACE, chC, cho, chm, SPACE, NULL};

char output4_setup[] = {chO, chu, cht, NO4, SPACE, chI, chn, NO4, NULL};
char monitor_mode_setup[] = {chM, cho, chn, SPACE, SPACE, SPACE, chS, cht, NULL};
char speaker_setup[] = {chS, chp, chk, SPACE, chO, chn, SPACE, SPACE, NULL};
char output_setup[] = {chO, F_SLASH, chP, SPACE, SPACE, chV, cha, chr, NULL};
char mode_setup[] = {SPACE, chM, cho, chd, che, SPACE, NO1, SPACE, NULL};
char dim_setup[] = {chD, chm, SPACE, SPACE, SPACE, SPACE, chd, chB, NULL};
char cal_setup[] = {chC, cha, chl, SPACE, SPACE, SPACE, chd, chB, NULL};
char dialnorm_setup[] = {chD, chn, SPACE, SPACE, chE, chn, chb, chd, NULL};
char All[] = {chA, chl, chl, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};

char multi_setup[] = {chM, chu, chl, cht, chi, SPACE, SPACE, NO1, NULL};
char MonitorOutput[] = {chM, cho, chn, SPACE, SPACE, chS, chp, chk, NULL};

char SysSetup[] = {SPACE, chS, chy, chs, cht, che, chm, SPACE, NULL};
char AssSetup[] = {SPACE, chA, chs, chs, chi, chg, chn, chs, NULL};
char FavSetup[] = {chM, che, cht, cha, chd, cha, cht, cha, NULL};
char VerSetup[] = {chF, chi, chr, chm, chw, cha, chr, che, NULL};
char ExitSetup[] = {SPACE, SPACE, chE, chx, chi, cht, SPACE, SPACE, NULL};
char InputSetup[] = {SPACE, chI, chn, chp, chu, cht, chs, SPACE, NULL};

char DataRate[] = {chD, cha, cht, cha, chR, cht, SPACE, chN, NULL};
char FrameRate[] = {chF, chr, chm, SPACE, chR, cht, SPACE, chN, NULL};
char MixLevel[] = {chM, chi, chx, chL, chv, chl, SPACE, chN, NULL};
char DialNorm[] = {chD, chi, cha, chl, chN, chm, SPACE, chN, NULL};
char AssignSetup[] = {chA, NO1, SPACE, SPACE, NO7, NO5, DASH, NO1, NULL};

char VersionDis[] = {SPACE, REVISION1, DOT, REVISION2, DOT, REVISION3, DOT, REVISION4, NULL};
char InputDis[] = {SPACE, REVISION1, DOT, REVISION2, DOT, REVISION3, DOT, REVISION4, NULL};

unsigned char Information1Enabled = YES;
unsigned char Information2Enabled = YES;
unsigned char Information3Enabled = NO;
unsigned char Information4Enabled = NO;

char Information1[] = {chI, chn, chf, cho, POUND, NO1, SPACE, chY, NULL};
char Information2[] = {chI, chn, chf, cho, POUND, NO2, SPACE, chY, NULL};
char Information3[] = {chI, chn, chf, cho, POUND, NO3, SPACE, chY, NULL};
char Information4[] = {chI, chn, chf, cho, POUND, NO4, SPACE, chY, NULL};

char NoAudio[] = {chN, cho, SPACE, chA, chu, chd, chi, cho, NULL};
char NoLock[] = {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};


unsigned char ramp_volume_level = NO;
unsigned char pmode = NORMAL_OPERATION;
unsigned int ramp_volume_counter = 0;
#define RAMP_COUNTER_CONSTANT	 7500
unsigned char mode_select = NORMAL_OPERATION;
unsigned char monitor_mode_output = MON_51;

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS4E				   				   */
/*******************************************************************/

void initialization(void);
void port_init(void);
//void watchdog_init(void);
//void wait_ms(int time);
//void wait_us(int time);

// these are the subroutines pertaining to the UART
/*
void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_BUFFER);
void UART0_com_check(void);
unsigned char UART0_receive(void);
void UART0_receive_buffer(unsigned char data);
void UART0_RX_RESET(void);

void UART0_flush(void);
void UART0_disable(void);
void UART0_enable(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
void UART1_transmit_counter(void);
unsigned char UART1_receive(void);
void UART1_RX_RESET(void);
void UART1_translate(unsigned char data);
void UART1_com_check(void);
*/

// these are the subroutines pertaining to the ENCODERS

// plo rem modularization void TRANSLATE_ENCODER1(unsigned char encoder1);
// plo rem modularization void TRANSLATE_ENCODER2(unsigned char endcode2);

// these are the subroutines pertaining to the EEPROM

//void EEPROM_initialization(void);
/*void EEPROM_WRITE(unsigned char eeaddress, unsigned char eedata);
unsigned char EEPROM_READ(unsigned char eeaddress);*/

// these are the subroutines pertaining to data translation
/*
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
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1);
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
*/
signed char ISOLATE_ONES_DIGIT(signed char raw_data);
signed char ISOLATE_TENS_DIGIT(signed char raw_data);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4);

// plo rem modularization void SAVE_MODE_IN_EEPROM(void);
void RECALL_MODE_FROM_EEPROM(void);

// plo rem modularization void PROCESS_SETUP_SOURCES(void);
void PROCESS_CALIBRATION_INFORMATION(void);
void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
extern void PROCESS_VOLUME_SETUP_INFORMATION(void);
void PROCESS_OUTPUT4_INFORMATION(void);
void PROCESS_MONITOR_MODE_INFORMATION(void);

void DATA_initialization(void);
void DATA_re_initialization(void);

void PROCESS_SYSTEM_SETUP_SOURCES(void);
//void PROCESS_FAVOURITE_SOURCES(void);

void PROCESS_INFORMATION_INCREMENT(void);
void PROCESS_INFORMATION_DECREMENT(void);

void PROCESS_SOURCE_INCREMENT(void);
void PROCESS_SOURCE_DECREMENT(void);

void PROCESS_FRAMERATE_INFORMATION(void);
void PROCESS_DATARATE_INFORMATION(void);

void PROCESS_EXTENDED_BITSTREAM_INFORMATION(void);
void PROCESS_DOLBYBITSTREAM_INFORMATION(unsigned char ProgramN);
void PROCESS_DOLBYSURROUND_INFORMATION(unsigned char ProgramN);
void PROCESS_CENTERMIX_INFORMATION(unsigned char ProgramN);
void PROCESS_SURROUNDMIX_INFORMATION(unsigned char ProgramN);
void PROCESS_RFMODULATION_INFORMATION(unsigned char ProgramN);
void PROCESS_ROOMTYPE_INFORMATION(unsigned char ProgramN);
void PROCESS_BEGINGAIN_INFORMATION(void);
void PROCESS_ENDGAIN_INFORMATION(void);
void PROCESS_SAMPLERATE_INFORMATION(void);
void PROCESS_BITDEPTH_INFORMATION(void);
void PROCESS_LTRTSURROUND_INFORMATION(void);
void PROCESS_LOROSURROUND_INFORMATION(void);
void PROCESS_LOROCENTER_INFORMATION(void);
void PROCESS_LTRTCENTER_INFORMATION(void);
void PROCESS_STEREODOWNMIX_INFORMATION(void);
void PROCESS_DOLBYHEADPHONE_INFORMATION(void);
void PROCESS_DOLBYSURROUNDEX_INFORMATION(void);
void PROCESS_ADCONVERTER_INFORMATION(void);
void PROCESS_ORIGINALBITSTREAM_INFORMATION(unsigned char ProgramN);
void PROCESS_COPYRIGHT_INFORMATION(unsigned char ProgramN);
void PROCESS_DCHIGHPASS_INFORMATION(void);
void PROCESS_LFELOWPASS_INFORMATION(void);
void PROCESS_SURROUND3DBATTN_INFORMATION(void);
void PROCESS_SURROUND90PHASE_INFORMATION(void);
void PROCESS_LTRTDOLBYSURROUND_INFORMATION(void);
void PROCESS_COMPRESSION_INFORMATION(void);
void PROCESS_DYNAMICRANGE_INFORMATION(void);
void PROCESS_BANDWIDTHLOWPASS_INFORMATION(void);

//void RE_INITIALIZATION_MODE4(void);
void ANALOG_CHECK(void);

// from common.c
extern void wait_ms(int time);
extern void wait_us(int time);
extern void watchdog_init(void);
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);

/*extern unsigned char READ_ENCODER1(void);
extern unsigned char READ_ENCODER2(void);
extern unsigned char READ_SHAFT_ENCODER1(void);
extern unsigned char READ_SHAFT_ENCODER2(void);
extern void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
extern void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
//extern void SWITCH_ENCODER1(void); plo rem modularization
extern void SWITCH_ENCODER2(void);
//extern void SHAFT_ENCODER1(void); plo rem modularization
extern void SHAFT_ENCODER2(void);
extern void DEBOUNCE_ENCODER1(void);
extern void DEBOUNCE_ENCODER2(void);*/

extern void RETURN_FROM_INPUT_SCREEN(void);
extern void SHIFT_OUT(unsigned char data_out);
void SHIFT_OUT_LEDS(void);

// from SIEMENS8.C
//these are the subroutines pertaining to the OPTREX LCD

extern void SIEMENS8_lcd_initialization(void);
extern void SIEMENS8_lcd_display(char *data1);
extern void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
extern void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);

unsigned char led_shift=3; 
unsigned char source_encoder_pressed = NO;

// from RotaryEncoder.c
//extern unsigned char AppendStatusBit(int bit_position, unsigned int status, unsigned char data);


/****************************************************************
    INITIALIAZATION
/****************************************************************/
void initialization(void)
{
	 //call this routine to initialise all peripherals
	 //stop errant interrupts until set up
 	 
	 CLI(); 	   			  //disable all interrupts
 	 XDIV  = 0x00; 			  //xtal divider
 	 XMCRA = 0x00; 			  //external memory
// 	 port_init();
// 	 watchdog_init();
// 	 uart1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 SEI();   				  //re-enable interrupts

 	 //all peripherals are now initialised
	 
	 SIEMENS8_lcd_initialization();
	 EEPROM_initialization();

	 // now the SIEMENS is initialized
	 
}



/****************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0xFF;
 
 PORTB = 0xFF;
 DDRB  = 0x00;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0xFF;
 
 //PORTD = 0x0F;
 PORTD = 0x2C;
 DDRD  = 0xF3;
 
 PORTE = 0x7F;
 //DDRE  = 0xE0;
 DDRE  = 0x80;
 
 
 PORTF = 0xF3;
 //PORTF = 0xFB;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x1F;
}

/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

/*void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 //UCSR0B = 0x18;
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
 
}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
  uart_rx_data0 = UDR0;
  WDR();
  
  uart_new_data_sorted0++;
  if (uart_rx_index0 == UART_RECEIVE_BUFFER){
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
 UCSR0B &= ~0x80;
}

void UART0_enable(void)
{
 UCSR0B |= 0x80;
}
*/
/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

/*void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
 
}*/
/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/

/****************************************************************/
/*				This is the section for the SHAFT Encoder 1		*/
/****************************************************************/
/*void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1();		 //read the encoder pins
 TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
}*/
/**************************************************************/
/*void TRANSLATE_ENCODER1(unsigned char encoder1)
{
   if ((encoder1 & 0x04) == 0)
   {
      if (release1 == 0 && switch1 == 0)
	  {
	     switch1 = 1;	   // encoder1 switch is pressed
		 activity_counter = 0;
		 refresh = YES;
		 input_refresh = YES;
		 communication_monitor_counter = 0;
		   
		 if ((pushbuttons == SETUP_SEQUENCE_COUNTER) && (screen != SETUP_SCREEN))
		 {
		    screen = SETUP_SCREEN;
			screen_display = SETUP_SCREEN;
			system_setup = SETUP_SCREEN;
			setup = VERSION_DISPLAY_SCREEN;
			PROCESS_SETUP_SOURCES();
			SIEMENS8_lcd_display(VersionDis);
			input_refresh = NO;
			information_refresh = YES;
			  	  
			communication_mode = SETUP_SCREEN;
			communication_refresh = YES;
				  
		 }
			  
		 else if ((screen == INFORMATION_SCREEN) || (screen == PRESET_SCREEN))
		 {
		    //SIEMENS8_lcd_display(line2);
			screen = SOURCE_SCREEN;
			screen_display = SOURCE_SCREEN;
			  
			communication_mode = SOURCE_SCREEN;
			source_encoder_pressed = YES;
			  
//			  if (mode == DOLBY_MODE){
			preset = 0;
			input &= ~0x09;  				 // clear presets
			preset_tally = 0;
			input_refresh = YES;
				 
//				 PROCESS_AUDIO_SOURCE(source);
	   
//				 }
         }
			  
		 else if (screen == SOURCE_SCREEN)
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			display = CONFIGURATION;
			screen_display = INFORMATION_SCREEN;
			  
			communication_mode = INFORMATION_SCREEN;
			  
		 }
			
		 else if ((screen == SETUP_SCREEN) && (setup == EXIT_SYSTEM_SCREEN))
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			screen_display = INFORMATION_SCREEN;
			display = CONFIGURATION;	  
			input_refresh = NO;
			information_refresh = YES;
			SAVE_MODE_IN_EEPROM();
			  	 
			communication_mode = INFORMATION_SCREEN;
			communication_refresh = YES;
			if (aes75_enabled == YES)
			{
			   if (source == AES110)
			      source = AES75;
			}
			if (aes75_enabled == NO)
			{
			   if (source == AES75)
			      source = AES110;
			} 
	     }
			    
      }
   }
		
   else
   {
   // encoder1 switch is not pressed
      if (switch1 == 1)
	  {
	     release1 = 1;
		 preset_counter = 0;
		 if (source_encoder_pressed)
		 {
		    SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			display = CONFIGURATION;
			screen_display = INFORMATION_SCREEN;
			  
			communication_mode = INFORMATION_SCREEN;
			  
			source_encoder_pressed = NO;
		 }
	  }
   }
}*/
/****************************************************************/
/*void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
}*/
			

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
/*void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}*/

 
/**************************************************************/
/*void TRANSLATE_ENCODER2(unsigned char encoder2)
{
   if ((encoder2 & 0x08) == 0)
   {
      if (release2 == 0 && switch2 == 0)
	  {
	     switch2 = 1;	   // encoder2 switch is pressed
		 if ((screen_display != SETUP_SCREEN) && (screen_display != SYSTEM_SETUP_SCREEN) && (screen_display != ASSIGN_SETUP_SCREEN) && (screen_display != VERSION_SCREEN) && (screen_display != LEFT_MIX_SCREEN) && (screen_display != RIGHT_MIX_SCREEN) && (screen_display != INPUT_SCREEN))
		 {
		    screen_display = VOLUME_SCREEN;
		   	  
			communication_mode = VOLUME_SCREEN;
			  
/* Ali-Rem Start
			 if (mute == NO)
			 {
		   	    mute = YES;
			 	SIEMENS8_lcd_display(mute_temp);
			 	 // changed october 19, 2006
				 //if (volume < Volume_Max)
				if (volume < (Volume_Max+1))
				   mute_level = volume;
			 	volume = 255;
			 }
		     else
			 {
		   	    mute = NO;
			 	volume = mute_level;
			 	PROCESS_VOLUME_INFORMATION(volume);
			 	SIEMENS8_lcd_display(line5);
			 }
//Ali-Rem End 	
//Ali-Add Start
		    pairEncoderPressed = YES;
			encoderSwitchToggle = ~encoderSwitchToggle;
//Ali-Add End		     		 
	     }
      }
   }
   else
   {
	// encoder2 switch is not pressed
      if (switch2 == 1)
      { //Ali-Add
	     release2 = 1;
//Ali_Add Start
		 if (pairEncoderPressed)
		    pairEncoderPressed = NO;
			
      }			
//Ali-Add End
   }
}*/	
/*************************************************************/
/*	This is section is for AMS8E specific subroutines        */
/*************************************************************/
void PROCESS_INFORMATION_INCREMENT(void)
{
 if (display == CONFIGURATION){
 	   display = DIALNORM;
	   dialnorm_pgm = PROGRAM1;
	   command3 = 0x30 + dialnorm_pgm;
	   }
	
 else if (display == DIALNORM){
 	   if (dialnorm_pgm == dialnorm_max)
	   		display = FRAMERATE;
       else{
       	    dialnorm_pgm++;				// increment audio display
			command3 = 0x30 + dialnorm_pgm;
			}
	   }
 else if (display == FRAMERATE){
 	  display = DATARATE;
	  }
	  	
 else if (display == DATARATE){
 	  display = BITDEPTH;
	  }
 
 else if (display == SAMPLERATE){
 	  display = DOLBYBITSTREAM;
	  dolbybitstream_pgm = PROGRAM1;
	  command3 = 0x30 + dolbybitstream_pgm;
	  }
 else if (display == DOLBYBITSTREAM){
 	  if (dolbybitstream_pgm == program_max){
	  	 display = DOLBYSURROUND;
		 dolbysurround_pgm = PROGRAM1;
		 command3 = 0x30 + dolbysurround_pgm;
		 }
	  else{
	  	 dolbybitstream_pgm++;
		 command3 = 0x30 + dolbybitstream_pgm;
		 }
	  }
 else if (display == DOLBYSURROUND){
 	  if (dolbysurround_pgm == program_max){
	  	 display = CENTERMIX;
		 centermix_pgm = PROGRAM1;
		 command3 = 0x30 + centermix_pgm;
		 }
	  else{
	  	  dolbysurround_pgm++;
		  command3 = 0x30 + dolbysurround_pgm;
		  }
	  }
 else if (display == CENTERMIX){
 	  if (centermix_pgm == program_max){
	  	 display = SURROUNDMIX;
		 surroundmix_pgm = PROGRAM1;
		 command3 = 0x30 + surroundmix_pgm;
		 }
	  else{
	  	  centermix_pgm++;
		  command3 = 0x30 + centermix_pgm;
		  }
	  }
 else if (display == SURROUNDMIX){
 	  if (surroundmix_pgm == program_max){
	  	 display = RFMODULATION;
		 rfmodulation_pgm = PROGRAM1;
		 command3 = 0x30 + rfmodulation_pgm;
		 }
	  else{
	  	  surroundmix_pgm++;
		  command3 = 0x30 + surroundmix_pgm;
		  }
	  }
 else if (display == RFMODULATION){
 	  if (rfmodulation_pgm == program_max){
	  	 display = MIXLEVEL;
		 mixlevel_pgm = PROGRAM1;
		 command3 = 0x30 + mixlevel_pgm;
		 }
	  else{
	  	  rfmodulation_pgm++;
		  command3 = 0x30 + rfmodulation_pgm;
		  }
	  }
	  
 else if (display == MIXLEVEL){
 	  if (mixlevel_pgm == mixlevel_max){
	   	 display = ROOMTYPE;
		 roomtype_pgm = PROGRAM1;
		 command3 = 0x30 + roomtype_pgm;
		 }
      else{
       	  mixlevel_pgm++;				// increment audio display
		  command3 = 0x30 + mixlevel_pgm;
		  }
	  }
  
  else if (display == ROOMTYPE){
  	   if (roomtype_pgm == program_max){
	   	  display = ORIGINALBITSTREAM;
		  originalbitstream_pgm = PROGRAM1;
		  command3 = 0x30 + originalbitstream_pgm;
		  }
	   else{
	   	   roomtype_pgm++;
		   command3 = 0x30 + roomtype_pgm;
		   }
	   }
  else if (display == ORIGINALBITSTREAM){
  	   if (originalbitstream_pgm == program_max){
		  display = COPYRIGHT;
		  copyright_pgm = PROGRAM1;
		  command3 = 0x30 + copyright_pgm;
		  }
	   else{
	   	   originalbitstream_pgm++;
		   command3 = 0x30 + originalbitstream_pgm;
		   }
	   }
  else if (display == COPYRIGHT){
       if (copyright_pgm == program_max){
	      display = CONFIGURATION;
		  }
	   else{
	   	   copyright_pgm++;
		   command3 = 0x30 + copyright_pgm;
		   }
	  }
	   
  else if (display == display_max){
  	   //display = CONFIGURATION;
	   display = display_min;
	   dialnorm_pgm = PROGRAM1;
	   command3 = 0x30 + dialnorm_pgm;
	   }
  else
       display++;
	
}
/*************************************************************/
void PROCESS_INFORMATION_DECREMENT(void)
{
 if (display == CONFIGURATION){
 	display = COPYRIGHT;
	copyright_pgm = program_max;
	command3 = 0x30 + copyright_pgm;
	}
 
 else if (display == COPYRIGHT){
  	   if (copyright_pgm == PROGRAM1){
	   	  display = ORIGINALBITSTREAM;
		  originalbitstream_pgm = program_max;
		  command3 = 0x30 + originalbitstream_pgm;
		  }
	   else{ 
	   		copyright_pgm--;
			command3 = 0x30 + copyright_pgm;
			}
	   }
 
 else if (display == ORIGINALBITSTREAM){
  	   if (originalbitstream_pgm == PROGRAM1){
	   	  display = ROOMTYPE;
		  roomtype_pgm = program_max;
		  command3 = 0x30 + roomtype_pgm;
		  }
	   else{
	   	   originalbitstream_pgm--;
		   command3 = 0x30 + originalbitstream_pgm;
		   }
	   }
  
 else if (display == ROOMTYPE){
  	   if (roomtype_pgm == PROGRAM1){
	   	  display = MIXLEVEL;
		  mixlevel_pgm = program_max;
		  command3 = 0x30 + mixlevel_pgm;
		  }
	   else{
	   	   roomtype_pgm--;
		   command3 = 0x30 + roomtype_pgm;
		   }
	   }
 
 else if (display == MIXLEVEL){
 	  if (mixlevel_pgm == PROGRAM1){
	   	 display = RFMODULATION;
		 rfmodulation_pgm = program_max;
		 command3 = 0x30 + rfmodulation_pgm;
		 }
      else{
       	  mixlevel_pgm--;				// increment audio display
		  command3 = 0x30 + mixlevel_pgm;
		  }
	  }
	    
 else if (display == RFMODULATION){
 	  if (rfmodulation_pgm == PROGRAM1){
	  	 display = SURROUNDMIX;
		 surroundmix_pgm = program_max;
		 command3 = 0x30 + surroundmix_pgm;
		 }
	  else{
	  	  rfmodulation_pgm--;
		  command3 = 0x30 + rfmodulation_pgm;
		  }
	  }
 
 else if (display == SURROUNDMIX){
 	  if (surroundmix_pgm == PROGRAM1){
	  	 display = CENTERMIX;
		 centermix_pgm = program_max;
		 command3 = 0x30 + centermix_pgm;
		 }
	  else{
	  	  surroundmix_pgm--;
		  command3 = 0x30 + surroundmix_pgm;
		  }
	  }
 
 else if (display == CENTERMIX){
 	  if (centermix_pgm == PROGRAM1){
	  	 display = DOLBYSURROUND;
		 dolbysurround_pgm = program_max;
		 command3 = 0x30 + dolbysurround_pgm;
		 }
	  else{
	  	  centermix_pgm--;
		  command3 = 0x30 + centermix_pgm;
		  }
	  }
 
 else if (display == DOLBYSURROUND){
 	  if (dolbysurround_pgm == PROGRAM1){
	  	 display = DOLBYBITSTREAM;
		 dolbybitstream_pgm = program_max;
		 command3 = 0x30 + dolbybitstream_pgm;
		 }
	  else{
	  	  dolbysurround_pgm--;
		  command3 = 0x30 + dolbysurround_pgm;
		  }
	  }
 
 else if (display == DOLBYBITSTREAM){
 	  if (dolbybitstream_pgm == PROGRAM1){
	  	 display = SAMPLERATE;
		 }
	  else{
	  	 dolbybitstream_pgm--;
		 command3 = 0x30 + dolbybitstream_pgm;
		 }
	  }
 
 else if (display == SAMPLERATE){
 	  display = BITDEPTH;
	  }
 
 else if (display == BITDEPTH)
 	  display = DATARATE;

 else if (display == DATARATE){
 	  display = FRAMERATE;
	  }

 else if (display == FRAMERATE){
 	  display = DIALNORM;
	  dialnorm_pgm = dialnorm_max;
	  command3 = 0x30 + dialnorm_pgm;
	  }	    

 else if (display == DIALNORM){
 	   if (dialnorm_pgm == dialnorm_min){
	   		display = CONFIGURATION;
			}
       else{
       	    dialnorm_pgm--;				// increment audio display
			command3 = 0x30 + dialnorm_pgm;
			}
	   }
}
/*************************************************************/
void LEFT_ENCODER_UPDATE(void)
{
   if (encoder_action1 != 0)
   {
      refresh = YES;
	  information_refresh = YES;
	
	  communication_refresh = YES;
		   
	  if (screen == INFORMATION_SCREEN)
	  {
	   
	     communication_mode = INFORMATION_SCREEN;
	   
	   	 if (encoder_action1 == UP)
		 {
	   	    PROCESS_INFORMATION_INCREMENT();
	     }
		   
		 else if (encoder_action1 == DOWN)
		 {
		    PROCESS_INFORMATION_DECREMENT();
		 }
	  }
	
	  else if (screen == SYSTEM_SETUP_SCREEN)
	  {
	   	  
	     communication_mode = SETUP_SCREEN;
		  
		 if (encoder_action1 == UP)
		 {
	   	    if (setup == setup_max)
	   	  	   setup = setup_min;	// reset
	   	  	else
	   	  	   setup++;	// increment audio display
		 }
	     else if (encoder_action1 == DOWN)
		 {
		    if (setup == setup_min)
		   	   setup = setup_max; // reset
		  	else
		  	   setup--; 	 // decrement audio display
		 }
	 	  
      }
	
	  	  	  
	  else if (screen == SETUP_SCREEN)
	  {
	   	  
         communication_mode = SETUP_SCREEN;
		 activity_counter = 0;
		  
		 if (encoder_action1 == UP)
		 {
	   	    if (setup == setup_max)
	   	  	   setup = setup_min;	// reset
	   	  	else
	   	  	   setup++;	// increment audio display
		 }
	     else if (encoder_action1 == DOWN)
		 {
		    if (setup == setup_min)
		   	   setup = setup_max; // reset
		  	else
		  	   setup--; 	 // decrement audio display
		 }
	  }
		
 	  else if ((screen == SOURCE_SCREEN) && (source_encoder_pressed == YES))
	  {
	     screen_display = SOURCE_SCREEN;
	     activity_counter = 0;
	   
	     communication_mode = SOURCE_SCREEN;
	     communication_monitor_counter = 0;
	     save_source = YES;
	   
	     preset = 0;
	     preset_selector = LEFT_AND_RIGHT_OFF;
	     input &= ~(LEFT_BUTTON|RIGHT_BUTTON|MULTI_MODE|DOLBY);  				 // clear presets
	     multi_mode = NO;
	     mode = NORMAL_OPERATION;
	   
	     if (encoder_action1 == UP)
		 {
	   	    SAVE_INPUT_SOURCE_INFORMATION();
		    PROCESS_SOURCE_INCREMENT();
		    if (source == ANALOG)
		  	   input |= (SOURCE_CHANGE(analog_input_source));
		    else if (source == AES75)
		  	   input |= (SOURCE_CHANGE(aes75_input_source));
		    else if (source == AES110)
		  	   input |= (SOURCE_CHANGE(aes110_input_source));
		    else if (source == SDI12)
		  	   input |= (SOURCE_CHANGE(sdi12_input_source));
		    else if (source == SDI34)
		  	   input |= (SOURCE_CHANGE(sdi34_input_source));
		 }
	     else if (encoder_action1 == DOWN)
		 {
		    SAVE_INPUT_SOURCE_INFORMATION();
		    PROCESS_SOURCE_DECREMENT();
		    if (source == ANALOG)
		  	   input |= (SOURCE_CHANGE(analog_input_source));
		    else if (source == AES75)
		  	   input |= (SOURCE_CHANGE(aes75_input_source));
		    else if (source == AES110)
		  	   input |= (SOURCE_CHANGE(aes110_input_source));
		    else if (source == SDI12)
		  	   input |= (SOURCE_CHANGE(sdi12_input_source));
		    else if (source == SDI34)
		  	   input |= (SOURCE_CHANGE(sdi34_input_source));
         }
      }
   }
   encoder_action1 = 0;
}
/*************************************************************/
void RIGHT_ENCODER_UPDATE(void)
{
   if (encoder_action2 != 0 || pairEncoderPressed == YES)
   {
      refresh = YES;
	  information_refresh = YES;
	
	  communication_refresh = YES;
	
	
	  // if in SYSTEM SETUP MODE, do nothing
	  if (screen == SYSTEM_SETUP_SCREEN)
	  {
	     refresh = NO;
	  	 information_refresh = NO;
	  
	  	 communication_refresh = NO;
	  	 communication_mode = SYSTEM_SETUP_SCREEN;
	  }
		
	  // if in SETUP MODE, adjust accordingly
	  else if (screen == SETUP_SCREEN)
	  {
	     communication_mode = SETUP_SCREEN;
	  	 activity_counter = 0;
	  
	  	 if (setup == REFERENCE_SCREEN)
		 {
	   	    if (encoder_action2 == UP)
			{
	   	  	   if (reference == REFERENCE_Max)
	   	  	      reference = REFERENCE_Min;	// reset
	   	       else
	   	  	 	 reference++;	// increment audio display
		  	}
	      	else if (encoder_action2 == DOWN)
			{
		  	   if (reference == REFERENCE_Min)
		   	      reference = REFERENCE_Max; // reset
		  	   else
		  	 	  reference--; 	 // decrement audio display
		  	}
         }
		  
	  	 else if (setup == AES75_DISPLAY_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   save_source = YES;
			   if (aes75_enabled == YES)
			   {
		  	      aes75_enabled = NO;
			   }
		  	   else
			   {
		  	      aes75_enabled = YES;
			   }
		  	}
		 }
	  
	     else if (setup == OUTPUT4_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if (output4_settings == IN4)
		  	      output4_settings = MON;
		  	   else if (output4_settings == MON)
		  	 	  output4_settings = IN4;
		  	}
		 }
	 	 else if (setup == SPEAKER_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if (speaker == ON)
		  	      speaker = OFF;
		  	   else if (speaker == OFF)
		  	 	  speaker = ON;
		  	}
		 }
		   
	     else if (setup == MONITOR_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if (monitor_output == SPEAKER)
		  	      monitor_output = LEFT_RIGHT_OUTPUT;
		  	   else if (monitor_output == LEFT_RIGHT_OUTPUT)
		  	 	  monitor_output = SPEAKER;
		  	}
		 }
	   
	     else if (setup == MONITOR_MODE_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if (monitor_mode_output == STEREO)
		  	      monitor_mode_output = MON_51;
		  	   else 
			      monitor_mode_output = STEREO;
		  	}
		 }
		   
	     else if (setup == DIALNORM_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
		  	   if (dialnorm_settings == YES)
			      dialnorm_settings = NO;
			   else if (dialnorm_settings == NO)
			 	  dialnorm_settings = YES;
			}
		 }
		  
	     else if (setup == OUTPUT_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if (output == FIXED)
		  	      output = VARIABLE;
		  	   else if (output == VARIABLE)
		  	 	  output = FIXED;
		  	}
	     }
	   
	     else if (setup == MULTI_SCREEN)
		 {
	   	    if ((encoder_action2 == UP) || (encoder_action2 == DOWN))
			{
	   	  	   if ((multi & 0x3F) == NO1)
		  	      multi = NO2;
		  	   else
		  	 	  multi = NO1;
		  	}
	     }
	   
	     else if (setup == VOLUME_SETUP_SCREEN)
		 {
	   	    if (encoder_action2 == UP)
			{
	   	  	   if (volume_setup_level >= Volume_Max)
	   	  	      volume_setup_level = Volume_Max;	// reset
	   	  	   else
	   	  	 	  volume_setup_level++;	//
		  	}
	        else if (encoder_action2 == DOWN)
			{
		  	   if (volume_setup_level <= Volume_Min)
		   	      volume_setup_level = Volume_Min; // reset
		  	   else
		  	 	  volume_setup_level--; 	 //
		  	}
		 }
	 
	   
	     else if (setup == CALIBRATION_SCREEN)
		 {
	   	    if (encoder_action2 == UP)
			{
	   	  	   if (cal_level >= CAL_MAX)
	   	  	      cal_level = CAL_MAX;	// reset
	   	  	   else
	   	  	 	  //cal_level++;	//
				  cal_level +=2;
		  	}
	        else if (encoder_action2 == DOWN)
			{
		  	   if (cal_level <= CAL_MIN)
		   	      cal_level = CAL_MIN; // reset
		  	   else
		  	 	  //cal_level--; 	 //
				  cal_level -= 2; 
		  	}
		 }
      }  
	
	  // otherwise, RIGHT ENCODER is a volume controller
	  else
	  {   
	     //volume_display = YES;
	     screen_display = VOLUME_SCREEN;
	     activity_counter = 0;
	     //volume_check = 1;
	  
	     communication_mode = VOLUME_SCREEN;
	     communication_monitor_counter = NO;
	  
	     if (mute == YES)
		 {
	   	    mute = NO;
		    volume = mute_level;
		 }
		 //Plo Added
	  	 // inidicates if user has selected 1st 32 or 2nd 32 channels to be monitored
		 // via pushbutton selector
		/* if (pairEncoderPressed == YES)
		 {
			thirtyTwoSelect = AMS8ToggleSelector();
			NOP();
		 }	 */  	


	     if (encoder_action2 == UP)
		 {
//Ali-Add Start
		    if (!pairEncoderPressed)
			{
/* nov 20		  	   if ((0x7F & pairSelect) == PAIR_SELECT_MAX)
			   {
			      pairSelect = pairSelect - PAIR_SELECT_MAX;
				  //AMS8ToggleSelector(); // plo plo plo debug purposes
			   }
			   else   
			   {   
				  pairSelect = pairSelect + 2;
				  //AMS8ToggleSelector(); // plo plo plo debug communication
			   }
*/
  			   ams8FunctionalStateMachine(encoder_action2); // plo added nov 20
			}

			
			
			else
			{
//Ali-Add End
	   	       if (volume == Volume_Max)
	   	   	      volume = Volume_Max;	// do not allow above 30
	   	       else
	   	  	      volume++;	// increment volume
            } //Ali-Add
		 }
	     else if (encoder_action2 == DOWN)
		 {
//Ali-Add Start
		    if (!pairEncoderPressed)
			{
/* nov 20		  	   if ((0x7F & pairSelect) == PAIR_SELECT_MIN)
			   {
			      pairSelect = pairSelect + PAIR_SELECT_MAX;
				  //AMS8ToggleSelector(); // plo plo debug
			   }
			   else
			   {   
			      pairSelect = pairSelect - 2;
				  //AMS8ToggleSelector(); // plo debug
               }
*/			
				 ams8FunctionalStateMachine(encoder_action2);
			}
			else
		    {
//Ali-Add End
		       if (volume == Volume_Min)
		          volume = Volume_Min; // do not allow below 0
		       else
		  	      volume--; 	 // decrement volume
            } //Ali-Add
		 }
      }
   }
   encoder_action2 = 0;
   pairEncoderPressed = 0; // 
}
/*************************************************************/
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1)
{
 unsigned char temp;
 
  switch(audio_source1){
	   	case ASSIGNS:
		 	  *(line2 + Audio_Offset) = chA;
			  *(line2 + Audio_Offset + 2) = SPACE;
/*			  input = preset_tally | SOURCE_CHANGE(assigns_input_source); // the input source has changed use analog information
			  
			  temp = input;
			  
			  
			  if (temp == 0x02)
			  	 input_number = NO1;
			  else if (temp == 0x04)
			  	 input_number = NO2;
			  else if (temp == 0x10)
			  	 input_number = NO3;
			  else if (temp == 0x40)
			  	 input_number = NO4;
			  
			  PROCESS_ASSIGNS_OUTPUT();*/
			  input &= ~0x09;
			  break;
		case ANALOG:
		  	 *(line2 + Audio_Offset + 0) = SPACE;
			 *(line2 + Audio_Offset + 1) = chA;
		  	 *(line2 + Audio_Offset + 2) = chn;
		  	 *(line2 + Audio_Offset + 3) = cha;
		  	 *(line2 + Audio_Offset + 4) = chl;
		  	 *(line2 + Audio_Offset + 5) = cho;
		  	 *(line2 + Audio_Offset + 6) = chg;
		  	 *(line2 + Audio_Offset + 7) = SPACE;
		  	  
/*			  //input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
			  
			  temp = input;
			  temp &= ~0x09;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			  */
			  input &= ~0x09;
			  break;
		
		case AES75:
			  *(line2 + Audio_Offset) = NO7;
			  *(line2 + Audio_Offset + 1) = NO5;
			  *(line2 + Audio_Offset + 2) = OMEGA;
			  *(line2 + Audio_Offset + 3) = SPACE;
			  
/*			  //input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
			  
			  temp = input;
			  temp &= ~0x09;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			 */
			 temp &= ~0x09;
			  break;
		case AES110:
		 	  *(line2 + Audio_Offset) = NO1;
			  *(line2 + Audio_Offset + 1) = NO1;
			  *(line2 + Audio_Offset + 2) = NO0;
			  *(line2 + Audio_Offset + 3) = OMEGA;
			  
/*			  //input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
			  
			  temp = input;
			  temp &= ~0x09;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			 */
			 input &= ~0x09;
			  break;
		case SDI12:
			  if (HD_SD == SD){
			  	 *(line2 + Audio_Offset) = chS;
			  	 *(line2 + Audio_Offset + 1) = chD;
			  	 *(line2 + Audio_Offset + 2) = SPACE;
			  	 *(line2 + Audio_Offset + 3) = NO1;
			  	 *(line2 + Audio_Offset + 4) = F_SLASH;
			  	 *(line2 + Audio_Offset + 5) = NO2;
			  	 *(line2 + Audio_Offset + 6) = SPACE;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }
			  else if (HD_SD == HD){
			     *(line2 + Audio_Offset) = chH;
			  	 *(line2 + Audio_Offset + 1) = chD;
			  	 *(line2 + Audio_Offset + 2) = SPACE;
			  	 *(line2 + Audio_Offset + 3) = NO1;
			  	 *(line2 + Audio_Offset + 4) = F_SLASH;
			  	 *(line2 + Audio_Offset + 5) = NO2;
			  	 *(line2 + Audio_Offset + 6) = SPACE;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }
			  
/*			 // input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
			  
			  temp = input;
			  temp &= ~0x09;
			  
			  if (temp == 0x02)
			   	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			    input_number = NO3;
			  else if (temp == 0x40)
			    input_number = NO4;
			      */
				  input &= ~0x09;
			  break;
		default:	//SDI34
			  if (HD_SD == SD){
			  	 *(line2 + Audio_Offset) = chS;
			  	 *(line2 + Audio_Offset + 1) = chD;
			  	 *(line2 + Audio_Offset + 2) = SPACE;
			  	 *(line2 + Audio_Offset + 3) = NO3;
			  	 *(line2 + Audio_Offset + 4) = F_SLASH;
			  	 *(line2 + Audio_Offset + 5) = NO4;
			  	 *(line2 + Audio_Offset + 6) = SPACE;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }
			  else if (HD_SD == HD){
			  	 *(line2 + Audio_Offset) = chH;
			  	 *(line2 + Audio_Offset + 1) = chD;
			  	 *(line2 + Audio_Offset + 2) = SPACE;
			  	 *(line2 + Audio_Offset + 3) = NO3;
			  	 *(line2 + Audio_Offset + 4) = F_SLASH;
			  	 *(line2 + Audio_Offset + 5) = NO4;
			  	 *(line2 + Audio_Offset + 6) = SPACE;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }
			  
/*			  //input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information

			  temp = input;
			  temp &= ~0x09;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			     */
				 input &= ~0x09;
			  }
}
/*************************************************************/
void PROCESS_MIX_SOURCES(void)
{
 // load preset screen i.e. PRESETA-B-C-D-A etc.
 *(presets + Preset_Offset - 7) = chP;
 *(presets + Preset_Offset - 6) = chr;
 *(presets + Preset_Offset - 5) = che;
 *(presets + Preset_Offset - 4) = chs;
 *(presets + Preset_Offset - 3) = che;
 *(presets + Preset_Offset - 2) = cht;
 *(presets + Preset_Offset - 1) = SPACE;

 if (preset_index == PRESETA)
    *(presets + Preset_Offset - 0) = chA;
	  // then load mix_channelA and mix_gainA information
 else if (preset_index == PRESETB)
 	   *(presets + Preset_Offset - 0) = chB;
	   // then load mix_channelB and mix_gainB information
 	else if (preset_index == PRESETC)
 	   *(presets + Preset_Offset - 0) = chC;
	   // then load mix_channelC and mix_gainC information
 	else if (preset_index == PRESETD)
 	   *(presets + Preset_Offset - 0) = chD;
	   // then load mix_channelD and mix_gainD information
}
/*************************************************************/
signed char ISOLATE_ONES_DIGIT(signed char raw_data)
{
 signed char ones;
 
 if (raw_data < 0)						 // if negative number
 	raw_data = raw_data * (-1);
	
 ones = raw_data - ((raw_data/10)*10);  // isolate for ones digit
	
return ones;
}
/*************************************************************/
signed char ISOLATE_TENS_DIGIT(signed char raw_data)
{
 signed char tens;
 
 if (raw_data < 0)						 // if negative number
 	raw_data = raw_data * (-1);
	
 tens = raw_data/10;		   			 // isolate for tens digit

return tens;
}
/*************************************************************/
void PROCESS_PRESET_SOURCES(void)
{
 	if (input_number == NO1){
	   *(presets + Preset_Offset - 7) = chI;
	   *(presets + Preset_Offset - 6) = chn;
	   *(presets + Preset_Offset - 5) = NO1;
	   }
 	else if (input_number == NO2){
	   *(presets + Preset_Offset - 7) = chI;
	   *(presets + Preset_Offset - 6) = chn;
	   *(presets + Preset_Offset - 5) = NO2;
	   }
    else if (input_number == NO3){
	   *(presets + Preset_Offset - 7) = chI;
	   *(presets + Preset_Offset - 6) = chn;
	   *(presets + Preset_Offset - 5) = NO3;
	   }
    else if (input_number == NO4){
	   *(presets + Preset_Offset - 7) = chI;
	   *(presets + Preset_Offset - 6) = chn;
	   *(presets + Preset_Offset - 5) = NO4;
	   }
	   
    if ((input & PRESET_MASK) == 0){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = chL;
	   *(presets + Preset_Offset - 2) = cho;
	   *(presets + Preset_Offset - 1) = chR;
	   *(presets + Preset_Offset - 0) = cho;
	   }
    else if (preset == chA){
 	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO1;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	      *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO1;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   else if (preset_selector == LEFT_PLUS_RIGHT){
	      *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO1;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   }
    else if (preset == chB){
 	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO3;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  }
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO3;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  }
	   else if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO3;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  }  
	   }
    else if (preset == chC){
 	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO5;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO5;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
		else if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO5;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
		}
    else if (preset == chD){
 	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO7;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
	   if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO7;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
		if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO7;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }
		}
}
/*************************************************************/
void PROCESS_SETUP_SOURCES(void)
{
 if (setup == SPEAKER_SCREEN){
 	if (speaker == ON){
	   *(speaker_setup + Speaker_Offset - 1) = chE;
	   *(speaker_setup + Speaker_Offset + 0) = chn;
	   *(speaker_setup + Speaker_Offset + 1) = chb;
	   *(speaker_setup + Speaker_Offset + 2) = chd;
	   }
 	else{
	   speaker = OFF;
	   *(speaker_setup + Speaker_Offset - 1) = chD;
	   *(speaker_setup + Speaker_Offset + 0) = chs;
	   *(speaker_setup + Speaker_Offset + 1) = chb;
	   *(speaker_setup + Speaker_Offset + 2) = chd;
	   }
	}
 
 else if (setup == AES75_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = chA;
	*(InputDis + Speaker_Offset - 4) = chE;
	*(InputDis + Speaker_Offset - 3) = chS;
	*(InputDis + Speaker_Offset - 2) = SPACE;
	
	if (aes75_enabled == YES){
	   *(InputDis + Speaker_Offset - 1) = SPACE;
       *(InputDis + Speaker_Offset + 0) = NO7;
	   *(InputDis + Speaker_Offset + 1) = NO5;
  	   *(InputDis + Speaker_Offset + 2) = OMEGA;
	   }
 	else if (aes75_enabled == NO){
	   *(InputDis + Speaker_Offset - 1) = NO1;
       *(InputDis + Speaker_Offset + 0) = NO1;
	   *(InputDis + Speaker_Offset + 1) = NO0;
  	   *(InputDis + Speaker_Offset + 2) = OMEGA;
	   }
	}
	
 else if (setup == OUTPUT_SCREEN){
 	if (output == FIXED){
	   *(output_setup + Output_Offset) = chF;
	   *(output_setup + Output_Offset + 1) = chi;
	   *(output_setup + Output_Offset + 2) = chx;
	   }
 	//else if (output == VARIABLE){
	else{
	   output = VARIABLE;
	   *(output_setup + Output_Offset) = chV;
	   *(output_setup + Output_Offset + 1) = cha;
	   *(output_setup + Output_Offset + 2) = chr;
	   }
	}
  
  else if (setup == MONITOR_SCREEN){
  	if (monitor_output == SPEAKER){
	   *(MonitorOutput + Monitor_Offset) = chS;
	   *(MonitorOutput + Monitor_Offset + 1) = chp;
	   *(MonitorOutput + Monitor_Offset + 2) = chk;
	   *(MonitorOutput + Monitor_Offset + 3) = chr;
	   }
 	else if (monitor_output == LEFT_RIGHT_OUTPUT){
	   *(MonitorOutput + Monitor_Offset) = SPACE;
	   *(MonitorOutput + Monitor_Offset + 1) = chL;
	   *(MonitorOutput + Monitor_Offset + 2) = F_SLASH;
	   *(MonitorOutput + Monitor_Offset + 3) = chR;
	   }	
	else{
	   monitor_output = SPEAKER;
	   *(MonitorOutput + Monitor_Offset) = chS;
	   *(MonitorOutput + Monitor_Offset + 1) = chp;
	   *(MonitorOutput + Monitor_Offset + 2) = chk;
	   *(MonitorOutput + Monitor_Offset + 3) = chr;
	   }
	}
  
  else if (setup == MULTI_SCREEN){
 	   *(multi_setup + 7) = multi & 0x3F;
	   }
  
  else if (setup == CALIBRATION_SCREEN){
  	   PROCESS_CALIBRATION_INFORMATION();
	}
  else if (setup == DIALNORM_SCREEN){
  	   PROCESS_DIALNORM_SETTINGS_INFORMATION();
	}
  else if (setup == VOLUME_SETUP_SCREEN){
 	   PROCESS_VOLUME_SETUP_INFORMATION();
	}
  else if (setup == REFERENCE_SCREEN){
  	   PROCESS_REFERENCE_SOURCE();
    }
  else if (setup == OUTPUT4_SCREEN){
  	   PROCESS_OUTPUT4_INFORMATION();
    }
  else if (setup == MONITOR_MODE_SCREEN){
  	   PROCESS_MONITOR_MODE_INFORMATION();
    }
	
} 
/*************************************************************/
void PROCESS_SYSTEM_SETUP_SOURCES(void)
{
 if (system_setup == SETUP_SCREEN)
 	PROCESS_SETUP_SOURCES();
 else 
 	;
}
/************************************************************/
void PROCESS_EXTENDED_BITSTREAM_INFORMATION(void)
{
 if (display == DOLBYBITSTREAM){
 	extended_bitstream_request = chA;
 	PROCESS_DOLBYBITSTREAM_INFORMATION(dolbybitstream_pgm);
	}
 else if (display == DOLBYSURROUND){
 	extended_bitstream_request = chB;
 	PROCESS_DOLBYSURROUND_INFORMATION(dolbysurround_pgm);
	}
 else if (display == CENTERMIX){
 	extended_bitstream_request = chC;
 	PROCESS_CENTERMIX_INFORMATION(centermix_pgm);
	}
 else if (display == SURROUNDMIX){
 	extended_bitstream_request = chD;
 	PROCESS_SURROUNDMIX_INFORMATION(surroundmix_pgm);
	}
 else if (display == RFMODULATION){
 	extended_bitstream_request = chE;
 	PROCESS_RFMODULATION_INFORMATION(rfmodulation_pgm);
	}
 /*else if (display == BEGINGAIN){
 	extended_bitstream_request = chF;
 	PROCESS_BEGINGAIN_INFORMATION();
	}
 else if (display == ENDGAIN){
 	extended_bitstream_request = chG;
 	PROCESS_ENDGAIN_INFORMATION();
	}*/
 else if (display == ROOMTYPE){
 	extended_bitstream_request = chH;
 	PROCESS_ROOMTYPE_INFORMATION(roomtype_pgm);
	}
 else if (display == SAMPLERATE){
 	extended_bitstream_request = chI;
 	PROCESS_SAMPLERATE_INFORMATION();
	}
 else if (display == BITDEPTH){
 	extended_bitstream_request = chJ;
	PROCESS_BITDEPTH_INFORMATION();
	}
 
 else if (display == LTRTSURROUND){
 	extended_bitstream_request = chK;
 	PROCESS_LTRTDOLBYSURROUND_INFORMATION();
	}
 else if (display == LTRTCENTER){
 	extended_bitstream_request = chL;
 	PROCESS_LTRTCENTER_INFORMATION();
	}
 else if (display == STEREODOWNMIX){
 	extended_bitstream_request = chM;
 	PROCESS_STEREODOWNMIX_INFORMATION();
	}
 else if (display == LOROCENTER){
 	extended_bitstream_request = chN;
 	PROCESS_LOROCENTER_INFORMATION();
	}
 else if (display == LOROSURROUND){
 	extended_bitstream_request = chO;
 	PROCESS_LOROSURROUND_INFORMATION();
	}
 else if (display == DOLBYSURROUNDEX){
 	extended_bitstream_request = chP;
 	PROCESS_DOLBYSURROUNDEX_INFORMATION();
	}
 else if (display == DOLBYHEADPHONE){
 	extended_bitstream_request = chQ;
 	PROCESS_DOLBYHEADPHONE_INFORMATION();
	}
 else if (display == ADCONVERTER){
 	extended_bitstream_request = chR;
 	PROCESS_ADCONVERTER_INFORMATION();
	}
 else if (display == DYNAMICRANGE){
 	extended_bitstream_request = chS;
	PROCESS_DYNAMICRANGE_INFORMATION();
	}
 
 else if (display == COMPRESSION){
 	extended_bitstream_request = chT;
 	PROCESS_COMPRESSION_INFORMATION();
	}
 else if (display == ORIGINALBITSTREAM){
 	extended_bitstream_request = chU;
 	PROCESS_ORIGINALBITSTREAM_INFORMATION(originalbitstream_pgm);
	}
 else if (display == COPYRIGHT){
 	extended_bitstream_request = chV;
 	PROCESS_COPYRIGHT_INFORMATION(copyright_pgm);
	}
 else if (display == DCHIGHPASS){
 	extended_bitstream_request = chW;
 	PROCESS_DCHIGHPASS_INFORMATION();
	}
 else if (display == BANDWIDTHLOWPASS){
 	extended_bitstream_request = chX;
 	PROCESS_BANDWIDTHLOWPASS_INFORMATION();
	}
 else if (display == LFELOWPASS){
 	extended_bitstream_request = chY;
 	PROCESS_LFELOWPASS_INFORMATION();
	}
 else if (display == SURROUND3DBATTN){
 	extended_bitstream_request = chZ;
 	PROCESS_SURROUND3DBATTN_INFORMATION();
	}
 else if (display == SURROUND90PHASE){
 	extended_bitstream_request = chF;
 	PROCESS_SURROUND90PHASE_INFORMATION();
	}
}
/*************************************************************/
void PROCESS_REFERENCE_SOURCE(void)
{
 switch(reference){
	   	case INTERNAL:
		 	  *(ref_input + Audio_Offset + 4) = SPACE;
			  *(ref_input + Audio_Offset + 5) = chI;
			  *(ref_input + Audio_Offset + 6) = chn;
			  *(ref_input + Audio_Offset + 7) = cht;
			  break;
		case AES75:
			  *(ref_input + Audio_Offset + 4) = SPACE;
			  *(ref_input + Audio_Offset + 5) = NO7;
			  *(ref_input + Audio_Offset + 6) = NO5;
			  *(ref_input + Audio_Offset + 7) = OMEGA;
			  break;
		default:	//AES110
			  reference = AES110;
			  *(ref_input + Audio_Offset + 4) = NO1;
			  *(ref_input + Audio_Offset + 5) = NO1;
			  *(ref_input + Audio_Offset + 6) = NO0;
			  *(ref_input + Audio_Offset + 7) = OMEGA;
			  }
}
/*************************************************************/
void PROCESS_DOLBYDIGITAL_INFORMATION(void)
{
 		//if (display == CONFIGURATION)
			 PROCESS_DD_CONFIGURATION_INFORMATION();
		//else if (display == DIALNORM)
		if (display == DIALNORM)
			 PROCESS_DIALNORM_INFORMATION(dialnorm_pgm);
		else if (display == MIXLEVEL)
			 PROCESS_MIXLEVEL_INFORMATION(mixlevel_pgm);
		else if (display == FRAMERATE)
			 PROCESS_FRAMERATE_INFORMATION();
		else if (display == DATARATE)
			 PROCESS_DATARATE_INFORMATION();
		else
			 PROCESS_EXTENDED_BITSTREAM_INFORMATION();
			
		
}
/*************************************************************/
void PROCESS_DOLBYE_INFORMATION(void)
{
 	 	//if (display == CONFIGURATION)
			 PROCESS_DE_CONFIGURATION_INFORMATION();
		//else if (display == DIALNORM)
		if (display == DIALNORM)
			 PROCESS_DIALNORM_INFORMATION(dialnorm_pgm);
		else if (display == MIXLEVEL)
			 PROCESS_MIXLEVEL_INFORMATION(mixlevel_pgm);
		else if (display == FRAMERATE)
			 PROCESS_FRAMERATE_INFORMATION();
		else if (display == DATARATE)
			 PROCESS_DATARATE_INFORMATION();
		else
			 PROCESS_EXTENDED_BITSTREAM_INFORMATION();
}
/*************************************************************/
void PROCESS_DE_CONFIGURATION_INFORMATION(void)
{
 // for test purposes //
 display_min = DIALNORM;
 
 switch(configuration){
 	case 0:			   // 5.1+2 (2 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO5;
 		*(information + NoLock_Offset + 3) = DOT;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 1:	  		  // 5.1+1+1 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = NO5;
 		*(information + NoLock_Offset + 2) = DOT;
 		*(information + NoLock_Offset + 3) = NO1;
		*(information + NoLock_Offset + 4) = PLUS;
		*(information + NoLock_Offset + 5) = NO1;
		*(information + NoLock_Offset + 6) = PLUS;
 		*(information + NoLock_Offset + 7) = NO1;
		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 2:	  		  // 4+4 (2 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 3:	  		  // 4+2+2 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM3;
		mixlevel_max = PROGRAM3;
		program_max = PROGRAM3;
		break;
	case 4:	  		  // 4+2+1+1 (4 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = NO4;
 		*(information + NoLock_Offset + 2) = PLUS;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = PLUS;
 		*(information + NoLock_Offset + 7) = NO1;
 		dialnorm_max = PROGRAM4;
		mixlevel_max = PROGRAM4;
		program_max = PROGRAM4;
		break;
	case 5:	  		  // 4+4x1 (5 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM5;
		mixlevel_max = PROGRAM5;
		program_max = PROGRAM5;
		break;
	case 6:	  		  // 4x2 (4 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM4;
		mixlevel_max = PROGRAM4;
		program_max = PROGRAM4;
		break;
	case 7:	  		  // 3x2+2x1 (5 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = NO3;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		dialnorm_max = PROGRAM5;
		mixlevel_max = PROGRAM5;
		program_max = PROGRAM5;
		break;
	case 8:	  		  // 2x2+4x1 (6 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = NO2;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		dialnorm_max = PROGRAM6;
		mixlevel_max = PROGRAM6;
		program_max = PROGRAM6;
		break;
	case 9:	  		  // 2+6x1 (7 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM7;
		mixlevel_max = PROGRAM7;
		program_max = PROGRAM7;
		break;
	case 10:  		  // 8x1 (8 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO8;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM8;
		mixlevel_max = PROGRAM8;
		program_max = PROGRAM8;
		break;
	case 11:  		  // 5.1 (1 Program)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO5;
 		*(information + NoLock_Offset + 4) = DOT;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 12:  		  // 4+2 (2 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 13:  		  // 4+1+1 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO4;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM3;
		mixlevel_max = PROGRAM3;
		program_max = PROGRAM3;
		break;
	case 14:  		  // 3x2 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM3;
		mixlevel_max = PROGRAM3;
		program_max = PROGRAM3;
		break;
	case 15:  		  // 2x2+2x1 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = NO2;
 		*(information + NoLock_Offset + 2) = chx;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chx;
 		*(information + NoLock_Offset + 7) = NO1;
 		dialnorm_max = PROGRAM3;
		mixlevel_max = PROGRAM3;
		program_max = PROGRAM3;
		break;
	case 16:  		  // 2+4x1 (5 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM5;
		mixlevel_max = PROGRAM5;
		program_max = PROGRAM5;
		break;
	case 17:  		  // 6x1 (6 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO6;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM6;
		mixlevel_max = PROGRAM6;
		program_max = PROGRAM6;
		break;
	case 18:  		  // 4 (1 Program)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = SPACE;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 19:  		  // 2+2 (2 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 20:  		  // 2+2x1 (3 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = NO2;
 		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chx;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM3;
		mixlevel_max = PROGRAM3;
		program_max = PROGRAM3;
		break;
	case 21:  		  // 4x1 (4 Programs)
		*(information + NoLock_Offset + 0) = chE;
 		*(information + NoLock_Offset + 1) = SPACE;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = chx;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM4;
		mixlevel_max = PROGRAM4;
		program_max = PROGRAM4;
		break;
	default:  		  // non-dolby e
		*(information + NoLock_Offset) = SPACE;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = cho;
 		*(information + NoLock_Offset + 3) = chl;
 		*(information + NoLock_Offset + 4) = chb;
 		*(information + NoLock_Offset + 5) = chy;
		*(information + NoLock_Offset + 6) = SPACE;
 		*(information + NoLock_Offset + 7) = chE;
		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		}

 if ((command3 - 0x30) > program_max){
 	dolbybitstream_pgm = dialnorm_min;
	dolbysurround_pgm = dialnorm_min;
	centermix_pgm = dialnorm_min;
	surroundmix_pgm = dialnorm_min;
	rfmodulation_pgm = dialnorm_min;
	roomtype_pgm = dialnorm_min;
    originalbitstream_pgm = dialnorm_min;
	copyright_pgm = dialnorm_min;
	dialnorm_pgm = dialnorm_min;
	mixlevel_pgm = dialnorm_min;
	command3 = 0x30 + dialnorm_min;
	}
	
 /*if (DialNormEnabled == YES)
  display_max = DIALNORM;
 if (MixLevelEnabled == YES)
	display_max = MIXLEVEL;
 if (FrameRateEnabled == YES)
	display_max = FRAMERATE;
 if (DataRateEnabled == YES)
	display_max = DATARATE;
 if (DolbyBitstreamEnabled == YES)
    display_max = DOLBYBITSTREAM;
 if (DolbySurroundEnabled == YES)
    display_max = DOLBYSURROUND;
 if (CenterMixEnabled == YES)
    display_max = CENTERMIX;
 if (SurroundMixEnabled == YES)
    display_max = SURROUNDMIX;
 if (RFModEnabled == YES)
	display_max = RFMODULATION;
 if (RoomTypeEnabled == YES)
	display_max = ROOMTYPE;
 if (SampleRateEnabled == YES)
	display_max = SAMPLERATE;
 if (BitDepthEnabled == YES)
	display_max = BITDEPTH;
		
 if (LtRtSurroundEnabled == YES)
	display_max = LTRTSURROUND;
 if (LtRtSurroundEnabled == YES)
	display_max = LTRTCENTER;
 if (StereoDownmixEnabled == YES)
	display_max = STEREODOWNMIX;
 if (LoRoCenterEnabled == YES)
	display_max = LOROCENTER;
 if (LoRoSurroundEnabled == YES)
	display_max = LOROSURROUND;
 if (DolbySurroundExEnabled == YES)
	display_max = DOLBYSURROUNDEX;
 if (DolbyHeadphoneEnabled == YES)
	display_max = DOLBYHEADPHONE;
 if (ADConverterEnabled == YES)
	display_max = ADCONVERTER;
 if (DynamicRangeEnabled == YES)
	display_max = DYNAMICRANGE;
 if (CompressionEnabled == YES)
	display_max = COMPRESSION;
 if (OriginalBitstreamEnabled == YES)
	display_max = ORIGINALBITSTREAM;
 if (CopyrightEnabled == YES)
	display_max = COPYRIGHT;
 if (DCHighPassEnabled == YES)
	display_max = DCHIGHPASS;
 if (BandwidthLowPassEnabled == YES)
	display_max = BANDWIDTHLOWPASS;
		
 if (LFELowPassEnabled == YES)
	 display_max = LFELOWPASS;
 if (Surround3dBAttnEnabled == YES)
	 display_max = SURROUND3DBATTN;
 if (Surround90PhaseEnabled == YES)
	 display_max = SURROUND90PHASE;
 if (BeginGainEnabled == YES)
	display_max = BEGINGAIN;
 if (EndGainEnabled == YES)
	display_max = ENDGAIN;*/
 		
}
/***********************************************************************/
void PROCESS_DD_CONFIGURATION_INFORMATION(void)
{
 // for test purposes //
 display_min = DIALNORM;
		
 switch(configuration){
 	case 0:			   // 1+1 (2 Programs)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = PLUS;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM2;
		mixlevel_max = PROGRAM2;
		program_max = PROGRAM2;
		break;
	case 1:	  		  // 1/0 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO1;
		*(information + NoLock_Offset + 5) = F_SLASH;
		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = SPACE;
		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 2:	  		  // 2/0 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO0;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 3:	  		  // 3/0 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO0;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 4:	  		  // 2/1 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 5:	  		  // 3/1 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO1;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 6:	  		  // 2/2 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 7:	  		  // 3/2 (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = NO2;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 8:	  		  // 3/2L (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chL;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 9:	  		  // 2/2L (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = chL;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 10:	  	  // 2/1L (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = chL;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 11:	  	  // 3/0L (1 Program)
		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO0;
 		*(information + NoLock_Offset + 6) = chL;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	case 12:	  	  // 3/0L (1 Program)
 		*(information + NoLock_Offset + 0) = chD;
		*(information + NoLock_Offset + 1) = chD;
 		*(information + NoLock_Offset + 2) = SPACE;
 		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = F_SLASH;
 		*(information + NoLock_Offset + 5) = NO0;
 		*(information + NoLock_Offset + 6) = chL;
 		*(information + NoLock_Offset + 7) = SPACE;
 		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		break;
	default:  		  // non-dolby AC3
		*(information + NoLock_Offset) = chD;
 		*(information + NoLock_Offset + 1) = cho;
		*(information + NoLock_Offset + 2) = chl;
 		*(information + NoLock_Offset + 3) = chb;
 		*(information + NoLock_Offset + 4) = chy;
		*(information + NoLock_Offset + 5) = chE;
 		*(information + NoLock_Offset + 6) = chr;
 		*(information + NoLock_Offset + 7) = chr;
		dialnorm_max = PROGRAM1;
		mixlevel_max = PROGRAM1;
		program_max = PROGRAM1;
		}

 if ((command3 - 0x30) > program_max){
 	dolbybitstream_pgm = dialnorm_min;
	dolbysurround_pgm = dialnorm_min;
	centermix_pgm = dialnorm_min;
	surroundmix_pgm = dialnorm_min;
	rfmodulation_pgm = dialnorm_min;
	roomtype_pgm = dialnorm_min;
    originalbitstream_pgm = dialnorm_min;
	copyright_pgm = dialnorm_min;
	dialnorm_pgm = dialnorm_min;
	mixlevel_pgm = dialnorm_min;
	command3 = 0x30 + dialnorm_min;
	}
			
 /*if (DialNormEnabled == YES)
  	display_max = DIALNORM;
 if (MixLevelEnabled == YES)
	display_max = MIXLEVEL;
 if (FrameRateEnabled == YES)
	display_max = FRAMERATE;
 if (DataRateEnabled == YES)
	display_max = DATARATE;
 if (DolbyBitstreamEnabled == YES)
    display_max = DOLBYBITSTREAM;
 if (DolbySurroundEnabled == YES)
    display_max = DOLBYSURROUND;
 if (CenterMixEnabled == YES)
    display_max = CENTERMIX;
 if (SurroundMixEnabled == YES)
    display_max = SURROUNDMIX;
 if (RFModEnabled == YES)
	display_max = RFMODULATION;
 if (BeginGainEnabled == YES)
	display_max = BEGINGAIN;
 if (EndGainEnabled == YES)
	display_max = ENDGAIN;
 if (RoomTypeEnabled == YES)
	display_max = ROOMTYPE;
 if (SampleRateEnabled == YES)
	display_max = SAMPLERATE;
 if (BitDepthEnabled == YES)
	display_max = BITDEPTH;
		
 if (LtRtSurroundEnabled == YES)
	display_max = LTRTSURROUND;
 if (LtRtSurroundEnabled == YES)
	display_max = LTRTCENTER;
 if (StereoDownmixEnabled == YES)
	display_max = STEREODOWNMIX;
 if (LoRoCenterEnabled == YES)
	display_max = LOROCENTER;
 if (LoRoSurroundEnabled == YES)
	display_max = LOROSURROUND;
 if (DolbySurroundExEnabled == YES)
	display_max = DOLBYSURROUNDEX;
 if (DolbyHeadphoneEnabled == YES)
	display_max = DOLBYHEADPHONE;
 if (ADConverterEnabled == YES)
	display_max = ADCONVERTER;
 if (DynamicRangeEnabled == YES)
	display_max = DYNAMICRANGE;
 if (CompressionEnabled == YES)
	display_max = COMPRESSION;
 if (OriginalBitstreamEnabled == YES)
	display_max = ORIGINALBITSTREAM;
 if (CopyrightEnabled == YES)
	display_max = COPYRIGHT;
 if (DCHighPassEnabled == YES)
	display_max = DCHIGHPASS;
 if (BandwidthLowPassEnabled == YES)
	display_max = BANDWIDTHLOWPASS;
		
 if (LFELowPassEnabled == YES)
	 display_max = LFELOWPASS;
 if (Surround3dBAttnEnabled == YES)
	 display_max = SURROUND3DBATTN;
 if (Surround90PhaseEnabled == YES)
	 display_max = SURROUND90PHASE;*/
		
}
/*************************************************************/
void PROCESS_BITDEPTH_INFORMATION(void)
{
 *(information + NoLock_Offset) = chB;
 *(information + NoLock_Offset + 1) = chD;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(bitdepth){
 	case 0:
		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x10:
		*(information + NoLock_Offset + 3) = NO1;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x20:
		*(information + NoLock_Offset + 3) = NO1;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x30:
		*(information + NoLock_Offset + 3) = NO1;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x40:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x50:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 0x60:
		*(information + NoLock_Offset + 3) = NO1;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = chb;
 		*(information + NoLock_Offset + 6) = chi;
		*(information + NoLock_Offset + 7) = cht;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 3) = chN;
 		*(information + NoLock_Offset + 4) = cht;
 		*(information + NoLock_Offset + 5) = chI;
 		*(information + NoLock_Offset + 6) = chn;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_DOLBYBITSTREAM_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chB;
 *(information + NoLock_Offset + 1) = chM;
 *(information + NoLock_Offset + 2) = ProgramN + 0x30;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(dolbybitstream){
 	case 0:
		*(information + NoLock_Offset + 4) = chM;
 		*(information + NoLock_Offset + 5) = chn;
 		*(information + NoLock_Offset + 6) = chC;
		*(information + NoLock_Offset + 7) = chp;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chM;
 		*(information + NoLock_Offset + 5) = chc;
 		*(information + NoLock_Offset + 6) = chE;
		*(information + NoLock_Offset + 7) = chf;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chV;
 		*(information + NoLock_Offset + 5) = chi;
 		*(information + NoLock_Offset + 6) = chI;
 		*(information + NoLock_Offset + 7) = chp;
		break;
	case 3:
		*(information + NoLock_Offset + 4) = chH;
 		*(information + NoLock_Offset + 5) = chr;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chp;
		break;
	case 4:
		*(information + NoLock_Offset + 4) = chD;
 		*(information + NoLock_Offset + 5) = chl;
 		*(information + NoLock_Offset + 6) = chg;
		*(information + NoLock_Offset + 7) = che;
		break;
	case 5:
		*(information + NoLock_Offset + 4) = chC;
 		*(information + NoLock_Offset + 5) = chm;
 		*(information + NoLock_Offset + 6) = cht;
		*(information + NoLock_Offset + 7) = chy;
		break;
	case 6:
		*(information + NoLock_Offset + 4) = chE;
 		*(information + NoLock_Offset + 5) = chr;
 		*(information + NoLock_Offset + 6) = chg;
		*(information + NoLock_Offset + 7) = chy;
		break;
	case 7:
		if ((configuration == 1) && (format == DOLBYDIGITAL)){
		   *(information + NoLock_Offset + 4) = chV;
 		   *(information + NoLock_Offset + 5) = chc;
 		   *(information + NoLock_Offset + 6) = cho;
 		   *(information + NoLock_Offset + 7) = chr;
		   }
		else{
		   *(information + NoLock_Offset + 4) = chK;
 		   *(information + NoLock_Offset + 5) = chr;
 		   *(information + NoLock_Offset + 6) = chk;
		   *(information + NoLock_Offset + 7) = che;
		   }
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_DOLBYSURROUND_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chS;
 *(information + NoLock_Offset + 2) = ProgramN + 0x30;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(dolbysurround){
 	case 1:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chD;
 		*(information + NoLock_Offset + 7) = chS;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chD;
 		*(information + NoLock_Offset + 5) = chS;
 		*(information + NoLock_Offset + 6) = chr;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 3:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
 		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_CENTERMIX_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chC;
 *(information + NoLock_Offset + 1) = ProgramN + 0x30;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(centermix){
 	case 0:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 1:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 2:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_SURROUNDMIX_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = ProgramN + 0x30;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(surroundmix){
 	case 0:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 1:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 2:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO9;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO9;
 		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_LTRTDOLBYSURROUND_INFORMATION(void)
{
 *(information + NoLock_Offset) = chT;
 *(information + NoLock_Offset + 1) = chS;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(ltrtsurround){
 	case 0:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 1:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 2:
		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 3:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 4:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 5:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 6:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 7:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = chI;
 		*(information + NoLock_Offset + 5) = chn;
 		*(information + NoLock_Offset + 6) = chf;
 		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_LOROSURROUND_INFORMATION(void)
{
 *(information + NoLock_Offset) = chO;
 *(information + NoLock_Offset + 1) = chS;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(lorosurround){
 	case 0:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 1:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 2:
		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 3:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 4:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 5:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 6:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 7:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = chI;
 		*(information + NoLock_Offset + 5) = chn;
 		*(information + NoLock_Offset + 6) = chf;
 		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_LTRTCENTER_INFORMATION(void)
{
 *(information + NoLock_Offset) = chT;
 *(information + NoLock_Offset + 1) = chC;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(ltrtcenter){
 	case 0:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 1:
		*(information + NoLock_Offset + 3) = PLUS;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 2:
		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 3:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 4:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 5:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO5;
 		break;
	case 6:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
 		break;
	case 7:
		*(information + NoLock_Offset + 3) = DASH;
 		*(information + NoLock_Offset + 4) = chI;
 		*(information + NoLock_Offset + 5) = chn;
 		*(information + NoLock_Offset + 6) = chf;
 		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_LOROCENTER_INFORMATION(void)
{
 *(information + NoLock_Offset) = chO;
 *(information + NoLock_Offset + 1) = chC;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(lorocenter){
 	case 0:
		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO0;
 		break;
	case 1:
		*(information + NoLock_Offset + 4) = PLUS;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO5;
 		break;
	case 2:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO0;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO0;
 		break;
	case 3:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO5;
 		break;
	case 4:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO0;
 		break;
	case 5:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO5;
 		break;
	case 6:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO6;
 		*(information + NoLock_Offset + 6) = DOT;
 		*(information + NoLock_Offset + 7) = NO0;
 		break;
	case 7:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = chI;
 		*(information + NoLock_Offset + 6) = chn;
 		*(information + NoLock_Offset + 7) = chf;
 		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		}
}
/*************************************************************/
void PROCESS_ROOMTYPE_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chR;
 *(information + NoLock_Offset + 1) = chM;
 *(information + NoLock_Offset + 2) = ProgramN + 0x30;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(roomtype){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chL;
 		*(information + NoLock_Offset + 5) = chr;
 		*(information + NoLock_Offset + 6) = chg;
		*(information + NoLock_Offset + 7) = che;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chS;
 		*(information + NoLock_Offset + 5) = chm;
 		*(information + NoLock_Offset + 6) = chl;
		*(information + NoLock_Offset + 7) = chl;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_COMPRESSION_INFORMATION(void)
{
 *(information + NoLock_Offset) = chC;
 *(information + NoLock_Offset + 1) = chP;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(compression){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chL;
 		*(information + NoLock_Offset + 5) = chr;
 		*(information + NoLock_Offset + 6) = chg;
		*(information + NoLock_Offset + 7) = che;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chS;
 		*(information + NoLock_Offset + 5) = chm;
 		*(information + NoLock_Offset + 6) = chl;
		*(information + NoLock_Offset + 7) = chl;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_DYNAMICRANGE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chY;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(dynamicrange){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chL;
 		*(information + NoLock_Offset + 5) = chr;
 		*(information + NoLock_Offset + 6) = chg;
		*(information + NoLock_Offset + 7) = che;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chS;
 		*(information + NoLock_Offset + 5) = chm;
 		*(information + NoLock_Offset + 6) = chl;
		*(information + NoLock_Offset + 7) = chl;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_DOLBYSURROUNDEX_INFORMATION(void)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = chE;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(dolbysurroundex){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chD;
 		*(information + NoLock_Offset + 6) = chS;
		*(information + NoLock_Offset + 7) = chE;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chD;
 		*(information + NoLock_Offset + 5) = chS;
 		*(information + NoLock_Offset + 6) = chE;
 		*(information + NoLock_Offset + 7) = chx;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_DOLBYHEADPHONE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chH;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(dolbyheadphone){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chD;
 		*(information + NoLock_Offset + 6) = chH;
		*(information + NoLock_Offset + 7) = chE;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chD;
 		*(information + NoLock_Offset + 5) = chH;
 		*(information + NoLock_Offset + 6) = chp;
		*(information + NoLock_Offset + 7) = che;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_STEREODOWNMIX_INFORMATION(void)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = chT;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(stereodownmix){
 	case 0:
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		break;
	case 1:
		*(information + NoLock_Offset + 4) = chL;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chR;
		*(information + NoLock_Offset + 7) = cht;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = chL;
 		*(information + NoLock_Offset + 5) = cho;
 		*(information + NoLock_Offset + 6) = chR;
		*(information + NoLock_Offset + 7) = cho;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = cht;
 		*(information + NoLock_Offset + 6) = chI;
		*(information + NoLock_Offset + 7) = chd;
		}
}
/*************************************************************/
void PROCESS_RFMODULATION_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chR;
 *(information + NoLock_Offset + 1) = chF;
 *(information + NoLock_Offset + 2) = ProgramN + 0x30;
 *(information + NoLock_Offset + 3) = SPACE;
 
 if (rfovermodulation == YES){
 	*(information + NoLock_Offset + 4) = chE;
	*(information + NoLock_Offset + 5) = chn;
 	*(information + NoLock_Offset + 6) = chb;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else if (rfovermodulation == NO){
 	*(information + NoLock_Offset + 4) = chD;
	*(information + NoLock_Offset + 5) = chs;
 	*(information + NoLock_Offset + 6) = chb;
 	*(information + NoLock_Offset + 7) = chd;
	}
}
/*************************************************************/
void PROCESS_SAMPLERATE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = chR;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(samplerate){
 	case 0:
		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = NO8;
 		*(information + NoLock_Offset + 5) = chk;
 		*(information + NoLock_Offset + 6) = chH;
		*(information + NoLock_Offset + 7) = chz;
		break;
	case 1:
		*(information + NoLock_Offset + 3) = NO4;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO1;
		*(information + NoLock_Offset + 7) = chk;
		break;
	case 2:
		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = chk;
 		*(information + NoLock_Offset + 6) = chH;
		*(information + NoLock_Offset + 7) = chz;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 3) = SPACE;
 		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = F_SLASH;
 		*(information + NoLock_Offset + 6) = chA;
		*(information + NoLock_Offset + 7) = SPACE;
		}
}
/*************************************************************/
void PROCESS_BEGINGAIN_INFORMATION(void)
{
 *(information + NoLock_Offset) = chB;
 *(information + NoLock_Offset + 1) = chG;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 if (begingain == YES){
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chY;
 	*(information + NoLock_Offset + 6) = che;
 	*(information + NoLock_Offset + 7) = chs;
	}
 //else if (extended_bitstream_request_data == NO){
 else{
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chN;
 	*(information + NoLock_Offset + 6) = cho;
 	*(information + NoLock_Offset + 7) = SPACE;
	}

}
/*************************************************************/
void PROCESS_ENDGAIN_INFORMATION(void)
{
 *(information + NoLock_Offset) = chE;
 *(information + NoLock_Offset + 1) = chG;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 if (endgain == YES){
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chY;
 	*(information + NoLock_Offset + 6) = che;
 	*(information + NoLock_Offset + 7) = chs;
	}
 //else if (extended_bitstream_request_data == NO){
 else{
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chN;
 	*(information + NoLock_Offset + 6) = cho;
 	*(information + NoLock_Offset + 7) = SPACE;
	}

}
/*************************************************************/
void PROCESS_ORIGINALBITSTREAM_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chO;
 *(information + NoLock_Offset + 1) = chB;
 *(information + NoLock_Offset + 2) = 0x30 + ProgramN;
 *(information + NoLock_Offset + 3) = SPACE;
 
 if (originalbitstream == YES){
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chY;
 	*(information + NoLock_Offset + 6) = che;
 	*(information + NoLock_Offset + 7) = chs;
	}
 else{
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chN;
 	*(information + NoLock_Offset + 6) = cho;
 	*(information + NoLock_Offset + 7) = SPACE;
	}

}
/*************************************************************/
void PROCESS_COPYRIGHT_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chC;
 *(information + NoLock_Offset + 1) = chR;
 *(information + NoLock_Offset + 2) = 0x30 + ProgramN;
 *(information + NoLock_Offset + 3) = SPACE;

 if (copyright == YES){
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chY;
 	*(information + NoLock_Offset + 6) = che;
 	*(information + NoLock_Offset + 7) = chs;
	}
 else{
 	*(information + NoLock_Offset + 4) = SPACE;
 	*(information + NoLock_Offset + 5) = chN;
 	*(information + NoLock_Offset + 6) = cho;
 	*(information + NoLock_Offset + 7) = SPACE;
	}

}
/*************************************************************/
void PROCESS_DCHIGHPASS_INFORMATION(void)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chC;
 *(information + NoLock_Offset + 2) = SPACE;
 
 if (dchighpass == YES){
 	*(information + NoLock_Offset + 3) = chE;
	*(information + NoLock_Offset + 4) = chn;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else{
 	*(information + NoLock_Offset + 3) = chD;
    *(information + NoLock_Offset + 4) = chs;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}

}
/*************************************************************/
void PROCESS_LFELOWPASS_INFORMATION(void)
{
 *(information + NoLock_Offset) = chL;
 *(information + NoLock_Offset + 1) = chF;
 *(information + NoLock_Offset + 2) = SPACE;
 
 if (lfelowpass == YES){
 	*(information + NoLock_Offset + 3) = chE;
	*(information + NoLock_Offset + 4) = chn;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else{
 	*(information + NoLock_Offset + 3) = chD;
    *(information + NoLock_Offset + 4) = chs;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
}
/*************************************************************/
void PROCESS_SURROUND3DBATTN_INFORMATION(void)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = chA;
 *(information + NoLock_Offset + 2) = SPACE;
 
 if (surround3dbattn == YES){
 	*(information + NoLock_Offset + 3) = chE;
	*(information + NoLock_Offset + 4) = chn;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else{
 	*(information + NoLock_Offset + 3) = chD;
    *(information + NoLock_Offset + 4) = chs;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
}
/*************************************************************/
void PROCESS_SURROUND90PHASE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chS;
 *(information + NoLock_Offset + 1) = chP;
 *(information + NoLock_Offset + 2) = SPACE;
 
 if (surround90phase == YES){
 	*(information + NoLock_Offset + 3) = chE;
	*(information + NoLock_Offset + 4) = chn;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else{
 	*(information + NoLock_Offset + 3) = chD;
    *(information + NoLock_Offset + 4) = chs;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
}
/*************************************************************/
void PROCESS_BANDWIDTHLOWPASS_INFORMATION(void)
{
 *(information + NoLock_Offset) = chB;
 *(information + NoLock_Offset + 1) = chW;
 *(information + NoLock_Offset + 2) = SPACE;
 
 if (bandwidthlowpass == YES){
 	*(information + NoLock_Offset + 3) = chE;
	*(information + NoLock_Offset + 4) = chn;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
 else{
 	*(information + NoLock_Offset + 3) = chD;
    *(information + NoLock_Offset + 4) = chs;
 	*(information + NoLock_Offset + 5) = chb;
 	*(information + NoLock_Offset + 6) = chl;
 	*(information + NoLock_Offset + 7) = chd;
	}
}
/*************************************************************/
void PROCESS_ADCONVERTER_INFORMATION(void)
{
 *(information + NoLock_Offset) = chA;
 *(information + NoLock_Offset + 1) = chD;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 if (adconverter == YES){
 	*(information + NoLock_Offset + 4) = chH;
 	*(information + NoLock_Offset + 5) = chD;
 	*(information + NoLock_Offset + 6) = chC;
 	*(information + NoLock_Offset + 7) = chD;
	}
 else{
 	*(information + NoLock_Offset + 4) = chS;
 	*(information + NoLock_Offset + 5) = cht;
 	*(information + NoLock_Offset + 6) = chn;
 	*(information + NoLock_Offset + 7) = chd;
	}

}
/*************************************************************/
void PROCESS_FRAMERATE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chF;
 *(information + NoLock_Offset + 1) = chR;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch(frame_rate){
 	case 1:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO9;
		*(information + NoLock_Offset + 7) = NO8;
		break;
	case 2:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 3:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO5;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 4:
		*(information + NoLock_Offset + 3) = NO2;
 		*(information + NoLock_Offset + 4) = NO9;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO9;
		*(information + NoLock_Offset + 7) = NO7;
		break;
	case 5:
		*(information + NoLock_Offset + 3) = NO3;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 6:
		*(information + NoLock_Offset + 3) = NO5;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 7:
		*(information + NoLock_Offset + 3) = NO5;
 		*(information + NoLock_Offset + 4) = NO9;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO9;
		*(information + NoLock_Offset + 7) = NO4;
		break;
	case 8:
		*(information + NoLock_Offset + 3) = NO6;
 		*(information + NoLock_Offset + 4) = NO0;
 		*(information + NoLock_Offset + 5) = DOT;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chA;
 		*(information + NoLock_Offset + 6) = chN;
		}
}
/*************************************************************/
void PROCESS_DATARATE_INFORMATION(void)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chR;
 *(information + NoLock_Offset + 2) = SPACE;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = chk;
 
 switch(data_rate){
 	case 0:
 		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
    case 1:
 		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 3:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO5;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 4:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO6;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 5:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 6:
		*(information + NoLock_Offset + 4) = SPACE;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 7:
		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 8:
		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 9:
		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = NO6;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 10:
		*(information + NoLock_Offset + 4) = NO1;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 11:
		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 12:
		*(information + NoLock_Offset + 4) = NO2;
 		*(information + NoLock_Offset + 5) = NO5;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 13:
		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 14:
		*(information + NoLock_Offset + 4) = NO3;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 15:
		*(information + NoLock_Offset + 4) = NO4;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 16:
		*(information + NoLock_Offset + 4) = NO5;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 17:
		*(information + NoLock_Offset + 4) = NO5;
 		*(information + NoLock_Offset + 5) = NO7;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 18:
		*(information + NoLock_Offset + 4) = NO6;
 		*(information + NoLock_Offset + 5) = NO4;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chA;
 		*(information + NoLock_Offset + 6) = chN;
		*(information + NoLock_Offset + 7) = SPACE;
		}
}
/*************************************************************/
void PROCESS_DIALNORM_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chD;
 *(information + NoLock_Offset + 1) = chN;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch (ProgramN){
 	case 1:
		 *(information + NoLock_Offset + 2) = NO1;
		 break;
	case 2:
		 *(information + NoLock_Offset + 2) = NO2;
		 break;
	case 3:
		 *(information + NoLock_Offset + 2) = NO3;
		 break;
	case 4:
		 *(information + NoLock_Offset + 2) = NO4;
		 break;
	case 5:
		 *(information + NoLock_Offset + 2) = NO5;
		 break;
	case 6:
		 *(information + NoLock_Offset + 2) = NO6;
		 break;
	case 7:
		 *(information + NoLock_Offset + 2) = NO7;
		 break;
	case 8:
		 *(information + NoLock_Offset + 2) = NO8;
		 break;
	default:   		   // should never get here
		 *(information + NoLock_Offset + 2) = SPACE;
	}
		  
 switch(dialnorm){
 	case 1:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 2:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 3:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 4:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 5:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 6:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 7:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 8:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 9:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = SPACE;
		break;
	case 10:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 11:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 12:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 13:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 14:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 15:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 16:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 17:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 18:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 19:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 20:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 21:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 22:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 23:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 24:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 25:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 26:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 27:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 28:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 29:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO2;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 30:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 31:
		*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO3;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	default:  		  // not a vaild number
		*(information + NoLock_Offset + 4) = chN;
 		*(information + NoLock_Offset + 5) = chA;
 		*(information + NoLock_Offset + 6) = chN;
		}
}

/*************************************************************/
void PROCESS_MIXLEVEL_INFORMATION(unsigned char ProgramN)
{
 *(information + NoLock_Offset) = chM;
 *(information + NoLock_Offset + 1) = chX;
 *(information + NoLock_Offset + 3) = SPACE;
 *(information + NoLock_Offset + 4) = SPACE;
 *(information + NoLock_Offset + 5) = SPACE;
 *(information + NoLock_Offset + 6) = SPACE;
 *(information + NoLock_Offset + 7) = SPACE;
 
 switch (ProgramN){
 	case 1:
		 *(information + NoLock_Offset + 2) = NO1;
		 break;
	case 2:
		 *(information + NoLock_Offset + 2) = NO2;
		 break;
	case 3:
		 *(information + NoLock_Offset + 2) = NO3;
		 break;
	case 4:
		 *(information + NoLock_Offset + 2) = NO4;
		 break;
	case 5:
		 *(information + NoLock_Offset + 2) = NO5;
		 break;
	case 6:
		 *(information + NoLock_Offset + 2) = NO6;
		 break;
	case 7:
		 *(information + NoLock_Offset + 2) = NO7;
		 break;
	case 8:
		 *(information + NoLock_Offset + 2) = NO8;
		 break;
	default:   		   // should never get here
		 *(information + NoLock_Offset + 2) = SPACE;
	}
		  
 switch(mixlevel){
 	case 81:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 82:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 83:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 84:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 85:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 86:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 87:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 88:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 89:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO8;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 90:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO0;
		break;
	case 91:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO1;
		break;
	case 92:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO2;
		break;
	case 93:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO3;
		break;
	case 94:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO4;
		break;
	case 95:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO5;
		break;
	case 96:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO6;
		break;
	case 97:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO7;
		break;
	case 98:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO8;
		break;
	case 99:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO9;
 		*(information + NoLock_Offset + 6) = NO9;
		break;
	case 100:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 101:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO1;
		break;
	case 102:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO2;
		break;
	case 103:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO3;
		break;
	case 104:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO4;
		break;
	case 105:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO5;
		break;
	case 106:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO6;
		break;
	case 107:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO7;
		break;
	case 108:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO8;
		break;
	case 109:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO0;
		*(information + NoLock_Offset + 7) = NO9;
		break;
	case 110:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO1;
		*(information + NoLock_Offset + 7) = NO0;
		break;
	case 111:
		//*(information + NoLock_Offset + 4) = DASH;
 		*(information + NoLock_Offset + 5) = NO1;
 		*(information + NoLock_Offset + 6) = NO1;
		*(information + NoLock_Offset + 7) = NO1;
		break;
	default:  		  // not a vaild number
 		*(information + NoLock_Offset + 5) = chN;
 		*(information + NoLock_Offset + 6) = chA;
 		*(information + NoLock_Offset + 7) = chN;
		}
}
/*************************************************************/
void PROCESS_METADATA_INFORMATION(void)
{
 switch(format){
	   	case NO_LOCK:
		 	  if ((source == SDI12) || (source == SDI34)){
			  	 *(information + NoLock_Offset) = chN;
			  	 *(information + NoLock_Offset + 1) = cho;
			  	 *(information + NoLock_Offset + 2) = SPACE;
			  	 *(information + NoLock_Offset + 3) = chA;
			  	 *(information + NoLock_Offset + 4) = chu;
			  	 *(information + NoLock_Offset + 5) = chd;
			  	 *(information + NoLock_Offset + 6) = chi;
			  	 *(information + NoLock_Offset + 7) = cho;
			  	 display_max = display_min = display = CONFIGURATION;
				 }
			   else if (source == ANALOG){
			   	 *(information + NoLock_Offset + 0) = SPACE;
			  	 *(information + NoLock_Offset + 1) = chA;
			  	 *(information + NoLock_Offset + 2) = chn;
			  	 *(information + NoLock_Offset + 3) = cha;
			  	 *(information + NoLock_Offset + 4) = chl;
			  	 *(information + NoLock_Offset + 5) = cho;
			  	 *(information + NoLock_Offset + 6) = chg;
			  	 *(information + NoLock_Offset + 7) = SPACE;
			  	 display_max = display_min = display = CONFIGURATION;
				 }
			   else{
				 *(information + NoLock_Offset) = SPACE;
			  	 *(information + NoLock_Offset + 1) = chN;
			  	 *(information + NoLock_Offset + 2) = cho;
			  	 *(information + NoLock_Offset + 3) = SPACE;
			  	 *(information + NoLock_Offset + 4) = chL;
			  	 *(information + NoLock_Offset + 5) = cho;
			  	 *(information + NoLock_Offset + 6) = chc;
			  	 *(information + NoLock_Offset + 7) = chk;
			  	 display_max = display_min = display = CONFIGURATION;
			  	 }
			  break;
		case PCM:
			  if (source == ANALOG){
			   	 *(information + NoLock_Offset + 0) = SPACE;
			  	 *(information + NoLock_Offset + 1) = chA;
			  	 *(information + NoLock_Offset + 2) = chn;
			  	 *(information + NoLock_Offset + 3) = cha;
			  	 *(information + NoLock_Offset + 4) = chl;
			  	 *(information + NoLock_Offset + 5) = cho;
			  	 *(information + NoLock_Offset + 6) = chg;
			  	 *(information + NoLock_Offset + 7) = SPACE;
			  	 display_max = display_min = display = CONFIGURATION;
				 }
			  else{
			    *(information + NoLock_Offset) = SPACE;
			  	 *(information + NoLock_Offset + 1) = SPACE;
			  	 *(information + NoLock_Offset + 2) = SPACE;
			  	 *(information + NoLock_Offset + 3) = chP;
			  	 *(information + NoLock_Offset + 4) = chC;
			  	 *(information + NoLock_Offset + 5) = chM;
			  	 *(information + NoLock_Offset + 6) = SPACE;
			  	 *(information + NoLock_Offset + 7) = SPACE;
				 }
			  display_max = display_min = display = CONFIGURATION;
			  dialnorm_pgm = PROGRAM1;
			  mixlevel_pgm = PROGRAM1;
			  break;
		case DOLBYDIGITAL:
		 	  display_min = CONFIGURATION;
			  PROCESS_DOLBYDIGITAL_INFORMATION();
			  break;
		case DOLBYE:
			  display_min = CONFIGURATION;
			  PROCESS_DOLBYE_INFORMATION();
			  break;
		default:	//should never get here
			  *(information + NoLock_Offset) = SPACE;
			  *(information + NoLock_Offset + 1) = chN;
			  *(information + NoLock_Offset + 2) = cho;
			  *(information + NoLock_Offset + 3) = SPACE;
			  *(information + NoLock_Offset + 4) = chL;
			  *(information + NoLock_Offset + 5) = cho;
			  *(information + NoLock_Offset + 6) = chc;
			  *(information + NoLock_Offset + 7) = chk;
			  display_max = display_min = display = CONFIGURATION;
			  }
}
/*************************************************************/
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1)
{
 //unsigned int hundreds, ones, tens;
  
if (volume_level1 != 255){
 volume_hundreds = volume_level1/100;
 volume_tens = ((volume_level1/10) - (volume_hundreds*10));
 volume_ones = volume_level1 - ((volume_level1/10)*10);

 *(line5 + dB_Offset) = chd;
 *(line5 + dB_Offset + 1) = chB;
 *(line5 + Off_Offset) = SPACE; 
 *(line5 + Off_Offset + 1) = SPACE;
 *(line5 + Off_Offset + 2) = SPACE;
				 
 if (volume_level1 == 0){
 	*(line5 + Off_Offset) = chO;
	*(line5 + Off_Offset + 1) = chF;
	*(line5 + Off_Offset + 2) = chF;
	*(line5 + dB_Offset) = SPACE;
 	*(line5 + dB_Offset + 1) = SPACE;
 	}
 else if ((volume_level1 > 0) && (volume_level1 <= 60)){
 	*(line5 + Volume_Offset) = DASH;
	}
 else if (volume_level1 == 61){
 	*(line5 + Volume_Offset) = SPACE;
	}
 else if ((volume_level1 > 61) && (volume_level1 <= Volume_Max)){
 	*(line5 + Volume_Offset) = PLUS;
	}
	
 switch(volume_level1){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(line5 + Volume_Number_Offset) = NO6;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	}
 }
}
/*************************************************************/
void PROCESS_EXT_VOLUME_INFORMATION(unsigned char volume_level1)
{
 //unsigned int hundreds, ones, tens;
  
 ext_volume_hundreds = volume_level1/100;
 ext_volume_tens = ((volume_level1/10) - (volume_hundreds*10));
 ext_volume_ones = volume_level1 - ((volume_level1/10)*10);

 *(ext_vol + dB_Offset) = chd;
 *(ext_vol + dB_Offset + 1) = chB;
 *(ext_vol + Off_Offset) = SPACE; 
 *(ext_vol + Off_Offset + 1) = SPACE;
 *(ext_vol + Off_Offset + 2) = SPACE;
				 
 if (volume_level1 == 0){
 	*(ext_vol + Off_Offset) = chO;
	*(ext_vol + Off_Offset + 1) = chF;
	*(ext_vol + Off_Offset + 2) = chF;
	*(ext_vol + dB_Offset) = SPACE;
 	*(ext_vol + dB_Offset + 1) = SPACE;
 	}
 else if ((volume_level1 > 0) && (volume_level1 <= 60)){
 	*(ext_vol + Volume_Offset) = DASH;
	}
 else if (volume_level1 == 61){
 	*(ext_vol + Volume_Offset) = SPACE;
	}
 else if ((volume_level1 > 61) && (volume_level1 <= Volume_Max)){
 	*(ext_vol + Volume_Offset) = PLUS;
	}
	
 switch(volume_level1){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(ext_vol + Volume_Number_Offset) = NO6;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(ext_vol + Volume_Number_Offset) = NO5;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(ext_vol + Volume_Number_Offset) = NO4;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(ext_vol + Volume_Number_Offset) = NO3;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(ext_vol + Volume_Number_Offset) = NO2;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(ext_vol + Volume_Number_Offset) = SPACE;
		*(ext_vol + Volume_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(ext_vol + Volume_Number_Offset) = NO1;
		*(ext_vol + Volume_Number_Offset + 1) = NO5;
		break;
	}
}
/*************************************************************
void PROCESS_DIM_INFORMATION(void)
{
  
 dim_hundreds = dim_level/100;
 dim_tens = ((dim_level/10) - (dim_hundreds*10));
 dim_ones = dim_level - ((dim_level/10)*10);

 *(dim_setup + dB_Offset) = chd;
 *(dim_setup + dB_Offset + 1) = chB;
 *(dim_setup + Off_Offset) = SPACE; 
 *(dim_setup + Off_Offset + 1) = SPACE;
 *(dim_setup + Off_Offset + 2) = SPACE;
				 
 if (dim_level == 0){
 	*(dim_setup + Off_Offset) = chO;
	*(dim_setup + Off_Offset + 1) = chF;
	*(dim_setup + Off_Offset + 2) = chF;
	*(dim_setup + dB_Offset) = SPACE;
 	*(dim_setup + dB_Offset + 1) = SPACE;
 	}
 else if ((dim_level > 0) && (dim_level <= 60)){
 	*(dim_setup + Dim_Offset) = DASH;
	}
 else if (dim_level == 61){
 	*(dim_setup + Dim_Offset) = SPACE;
	}
 else if ((dim_level > 61) && (dim_level <= Volume_Max)){
 	*(dim_setup + Dim_Offset) = PLUS;
	}
	
 switch(dim_level){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(dim_setup + Dim_Number_Offset) = NO6;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(dim_setup + Dim_Number_Offset) = NO5;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(dim_setup + Dim_Number_Offset) = NO4;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(dim_setup + Dim_Number_Offset) = NO3;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(dim_setup + Dim_Number_Offset) = NO2;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(dim_setup + Dim_Number_Offset) = SPACE;
		*(dim_setup + Dim_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(dim_setup + Dim_Number_Offset) = NO1;
		*(dim_setup + Dim_Number_Offset + 1) = NO5;
		break;
	}
}
/*************************************************************/
void PROCESS_DIALNORM_SETTINGS_INFORMATION(void)
{
 if (dialnorm_settings == YES){
 	*(dialnorm_setup + Dialnorm_Offset + 0) = chE;
	*(dialnorm_setup + Dialnorm_Offset + 1) = chn;
 	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
 	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	}
 //else if (dialnorm_settings == NO){
 else{
 	dialnorm_settings = NO;
	*(dialnorm_setup + Dialnorm_Offset + 0) = chD;
	*(dialnorm_setup + Dialnorm_Offset + 1) = chs;
 	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
 	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	}
}
/*************************************************************/
void PROCESS_OUTPUT4_INFORMATION(void)
{
 if (output4_settings == MON){
 	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	*(output4_setup + Dialnorm_Offset + 1) = chM;
 	*(output4_setup + Dialnorm_Offset + 2) = cho;
 	*(output4_setup + Dialnorm_Offset + 3) = chn;
	}
 //else if (dialnorm_settings == NO){
 else{
 	output4_settings = IN4;
	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	*(output4_setup + Dialnorm_Offset + 1) = chI;
 	*(output4_setup + Dialnorm_Offset + 2) = chn;
 	*(output4_setup + Dialnorm_Offset + 3) = NO4;
	}
}
/*************************************************************/
void PROCESS_MONITOR_MODE_INFORMATION(void)
{
 if (monitor_mode_output == MON_51){
 	*(monitor_mode_setup + Dialnorm_Offset + 0) = SPACE;
	*(monitor_mode_setup + Dialnorm_Offset + 1) = NO5;
 	*(monitor_mode_setup + Dialnorm_Offset + 2) = DOT;
 	*(monitor_mode_setup + Dialnorm_Offset + 3) = NO1;
	}
 //else if (dialnorm_settings == NO){
 else{
 	monitor_mode_output = STEREO;
	*(monitor_mode_setup + Dialnorm_Offset + 0) = SPACE;
	*(monitor_mode_setup + Dialnorm_Offset + 1) = SPACE;
 	*(monitor_mode_setup + Dialnorm_Offset + 2) = chS;
 	*(monitor_mode_setup + Dialnorm_Offset + 3) = cht;
	}
}
/*************************************************************/
void PROCESS_CALIBRATION_INFORMATION(void)
{
  
 cal_hundreds = cal_level/100;
 cal_tens = ((cal_level/10) - (cal_hundreds*10));
 cal_ones = cal_level - ((cal_level/10)*10);

 //*(cal_setup + dB_Offset) = chd;
 //*(cal_setup + dB_Offset + 1) = chB;
 *(cal_setup + Off_Offset + 1) = SPACE; 
 *(cal_setup + Off_Offset + 2) = SPACE;
 *(cal_setup + Off_Offset + 3) = SPACE;
				 
 if (cal_level == 0){
 	*(cal_setup + Off_Offset + 1) = chO;
	*(cal_setup + Off_Offset + 2) = chF;
	*(cal_setup + Off_Offset + 3) = chF;
	//*(cal_setup + dB_Offset) = SPACE;
 	//*(cal_setup + dB_Offset + 1) = SPACE;
 	}
 else if ((cal_level > 0) && (cal_level <= 60)){
 	*(cal_setup + Cal_Offset) = DASH;
	}
 else if (cal_level == 61){
 	*(cal_setup + Cal_Offset) = SPACE;
	}
 else if ((cal_level > 61) && (cal_level <= Volume_Max)){
 	*(cal_setup + Cal_Offset) = PLUS;
	}
 else{
 	 cal_level = 41;
	 *(cal_setup + Cal_Offset) = DASH;
	 }
	 
 switch(cal_level){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(cal_setup + Cal_Number_Offset) = NO6;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	}
}
/*************************************************************/
void UPDATE_DISPLAY(void)
{
	//if (mode == MODE5)
	//   MODE5_INPUT_SOURCES();
	
	if (source == ANALOG){
	   PORTA |= (1 << 3);
	   PORTA &= ~(1 << 4);
	   PORTA &= ~(1 << 5);
	   PORTA &= ~(1 << 6);
	   }
	if ((source == AES75) || (source == AES110)){
	   PORTA |= (1 << 4);
	   PORTA &= ~(1 << 3);
	   PORTA &= ~(1 << 5);
	   PORTA &= ~(1 << 6);
	   }
	if (source == SDI12){
	   PORTA |= (1 << 5);
	   PORTA &= ~(1 << 3);
	   PORTA &= ~(1 << 4);
	   PORTA &= ~(1 << 6);
	   }
	if (source == SDI34){
	   PORTA |= (1 << 6);
	   PORTA &= ~(1 << 3);
	   PORTA &= ~(1 << 4);
	   PORTA &= ~(1 << 5);
	   }
		
	if (screen_display == VOLUME_SCREEN){
	   if (screen_display == VOLUME_SCREEN){
		 PROCESS_VOLUME_INFORMATION(volume);
	   	}
	 }
	else if (screen == INFORMATION_SCREEN){
		PROCESS_METADATA_INFORMATION();
		}
	else if (screen == SOURCE_SCREEN){
	   screen_display = SOURCE_SCREEN;
	   PROCESS_AUDIO_SOURCE(source);
	   //CHECK IF SOURCE HAS CHANGED
	   if (source != psource){
	   	  SAVE_DATA(SOURCE_ADDRESS, source);
		  WDR();
		  psource = source;
		  }
	   }
	else if (screen == PRESET_SCREEN){
	   screen_display = PRESET_SCREEN;
	   PROCESS_PRESET_SOURCES();
	   }
	else if (screen == SETUP_SCREEN){
	   screen_display = SETUP_SCREEN;
	   PROCESS_SETUP_SOURCES();
	   }
	   
	if (refresh){
 	   if (screen_display != VOLUME_SCREEN){
/*	   	  if ((screen_display == SOURCE_SCREEN) || (screen == SOURCE_SCREEN)){
		  	 	SIEMENS8_lcd_display(line2);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	input_refresh = YES;
	   			}
		  else if ((screen_display == VOICE_OVER_SCREEN) || (screen == VOICE_OVER_SCREEN)){
		  	 	SIEMENS8_lcd_display(VoiceOver);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else */if ((screen_display == PRESET_SCREEN) || (screen == PRESET_SCREEN)){
		  	 	SIEMENS8_lcd_display(presets);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else if ((screen_display == SETUP_SCREEN) || (screen == SETUP_SCREEN)){
		  	 	if (setup == VERSION_DISPLAY_SCREEN){
			   	   SIEMENS8_lcd_display(VersionDis);
	   	  	   	   refresh = NO;					// lcd has been refreshed
				   }
			    if (setup == VOLUME_SETUP_SCREEN){
				   SIEMENS8_lcd_display(volume_setup);
				   refresh = NO;
				   }
				if (setup == OUTPUT_SCREEN){
				   SIEMENS8_lcd_display(output_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == SPEAKER_SCREEN){
				   SIEMENS8_lcd_display(speaker_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == CALIBRATION_SCREEN){
				   SIEMENS8_lcd_display(cal_setup);
				   refresh = NO;
				   }
				if (setup == REFERENCE_SCREEN){
				   SIEMENS8_lcd_display(ref_input);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == MULTI_SCREEN){
				   SIEMENS8_lcd_display(multi_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == DIALNORM_SCREEN){
				   SIEMENS8_lcd_display(dialnorm_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == AES75_DISPLAY_SCREEN){
				   SIEMENS8_lcd_display(InputDis);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == OUTPUT4_SCREEN){
				   SIEMENS8_lcd_display(output4_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == MONITOR_MODE_SCREEN){
				   SIEMENS8_lcd_display(monitor_mode_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == EXIT_SYSTEM_SCREEN){
				   SIEMENS8_lcd_display(ExitSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				}
		  else if (screen == INFORMATION_SCREEN){
		  	   if (((source == SDI12) || (source == SDI34)) && (sdi_carrier_lock == NO)){
			   	  SIEMENS8_lcd_display(NoLock);
	   		   	  }
			   else if (((source == SDI12) || (source == SDI34)) && (sdi_audio_lock == NO)){
			      SIEMENS8_lcd_display(NoAudio);
	   		   	  }
			   //added october 19, 2006
			   else if (((assign_source == SDI12) || (assign_source == SDI34)) && (source == ASSIGNS) && (sdi_carrier_lock == NO)){
			   	  SIEMENS8_lcd_display(NoLock);
	   		   	  }
			   else if (((assign_source == SDI12) || (assign_source == SDI34)) && (source == ASSIGNS) && ((sdi_audio_lock == NO) || (format == NO))){
			   	  SIEMENS8_lcd_display(NoAudio);
	   		   	  }
			   // end of addition
			   
			   else{
			   	 SIEMENS8_lcd_display(information);
	   	  	   	 }
				 
			   refresh = NO;					// lcd has been refreshed
	   	  	   }
		  }  
	   else{ 
	   	  if ((screen_display == VOLUME_SCREEN) && (mute == NO)){
			 SIEMENS8_lcd_display(line5);
	   	  	 refresh = NO;				 // lcd has been refreshed
	   	  	 }
		 else if ((screen_display == VOLUME_SCREEN) && (mute == YES)){
	   	 	 SIEMENS8_lcd_display(ext_vol);
	   	 	 refresh = NO;				 // lcd has been refreshed
	   	 	 }
		}	  
	  }
}
/************************************************************/
void ACTIVITY_MONITOR(void)
{
 // only increment the counter if the user has released the left encoder
 if (switch1 == NO){ 
 	// if the user interface is used the flag should not be zero
 	if ((screen_display == INFORMATION_SCREEN) && (display != CONFIGURATION)){	
  	   if (activity_counter == (NO_ACTIVITY_THRESHOLD*10)){
	  	 	screen_display = INFORMATION_SCREEN;
		 	screen = INFORMATION_SCREEN;
			display = CONFIGURATION;
		 	refresh = YES;
		 	information_refresh = YES;
		 	}
	     else
	  	 	 activity_counter++;
	  	 }
 
    else if ((screen_display == SETUP_SCREEN)){
		 if (activity_counter == (NO_ACTIVITY_THRESHOLD*10)){
		 	SIEMENS8_lcd_display(information);
			screen = INFORMATION_SCREEN;		// display the information configuration screen
			screen_display = INFORMATION_SCREEN;
			display = CONFIGURATION;	  
			input_refresh = NO;
			information_refresh = YES;
			SAVE_MODE_IN_EEPROM();
			  	 
			communication_mode = INFORMATION_SCREEN;
			communication_refresh = YES;
			if (aes75_enabled == YES){
			 	if (source == AES110)
				   source = AES75;
				}
			if (aes75_enabled == NO){
			   if (source == AES75)
			   	  source = AES110;
			   } 
			}
		else
			activity_counter++;
		}
		    
	// if there is no volume activity for threshold time return 0
 	else if (screen_display == VOLUME_SCREEN){
 		 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	  	 	screen_display = INFORMATION_SCREEN;
		 	screen = INFORMATION_SCREEN;
		 	refresh = YES;
		 	information_refresh = YES;
		 	}
	     else
	  	 	 activity_counter++;
	  	 }
 
    // if there is no source activity for threshold time return 0
  	else if (screen_display == SOURCE_SCREEN){
  	 	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	 	screen_display = INFORMATION_SCREEN;
			refresh = YES;
			screen = INFORMATION_SCREEN;
			information_refresh = YES;
			}
	     else
	   	 	 activity_counter++;
	     }
  
  // if there is no reference activity for threshold time return 0
  else if (screen_display == INFORMATION_SCREEN){	
  	   activity_counter = 0;
	   }
  // if there is no preset activity for threshold time return 0
  	else if (screen_display == PRESET_SCREEN){
  	 	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	 	screen_display = INFORMATION_SCREEN;
			refresh = YES;
			screen = INFORMATION_SCREEN;
			information_refresh = YES;
			}
	     else
	   	 	 activity_counter++;
	     }
    }
}
/************************************************************/
void COMMUNICATION_MONITOR(void)
{
 
 // if the user interface is used the flag should not be zero
 if (communication_mode == INFORMATION_SCREEN){	
  	communication_monitor_counter = 0;
	}
 
 // if there is no volume activity for threshold time return 0
 else if (communication_mode == VOLUME_SCREEN){
 	if (communication_monitor_counter == CHANGE_COMMUNICATION_THRESHOLD){
	  	 communication_mode = INFORMATION_SCREEN;
		 communication_refresh = YES;
		 }
	else
	  communication_monitor_counter++;
	  }
 
  // if there is no source activity for threshold time return 0
  else if (communication_mode == SOURCE_SCREEN){
  	 if (communication_monitor_counter == CHANGE_COMMUNICATION_THRESHOLD){
	 	communication_mode = INFORMATION_SCREEN;
		communication_refresh = YES;
		 }
	 else
	   communication_monitor_counter++;
	   }
  
  // if there is no preset activity for threshold time return 0
  else if (communication_mode == SETUP_SCREEN){
  	 if (communication_monitor_counter == CHANGE_COMMUNICATION_THRESHOLD){
		communication_mode = INFORMATION_SCREEN;
		communication_refresh = YES;
		 }
	 else
	   communication_monitor_counter++;
	   }
  
  // if there is no preset activity for threshold time return 0
  else if (communication_mode == PRESET_SCREEN){
  	 if (communication_monitor_counter == CHANGE_COMMUNICATION_THRESHOLD){
		communication_mode = INFORMATION_SCREEN;
		communication_refresh = YES;
		 }
	 else
	   communication_monitor_counter++;
	   }
  
  // if there is no voiceover activity for threshold time return 0
  else if (communication_mode == VOICE_OVER_SCREEN){
  	 if (communication_monitor_counter == CHANGE_COMMUNICATION_THRESHOLD){
	 	communication_mode = INFORMATION_SCREEN;
		communication_refresh = YES;
		 }
	 else
	   communication_monitor_counter++;
	   }
}
/*************************************************************/
void PROCESS_PUSHBUTTONS(void)
{
 pushbuttons = READ_SWITCHES(PINB);
 TRANSLATE_SWITCHES(pushbuttons);
 DEBOUNCE_PUSHBUTTONS();
}
/*************************************************************/
unsigned char READ_SWITCHES(unsigned char data)
{
 unsigned char i;
 
 i = INVERT_DATA(data);				   //invert data
 
 return i;
} 
/**************************************************************/
void TRANSLATE_SWITCHES(unsigned char data)
{
  if ((data & PUSHBUTTON_MASK) != 0){
	if (pb_release == NO && pb == NO){
		   pb = YES;	   	  // pb is pressed
		   input_refresh = YES;
		}
	}
		
	else{
		if (pb == YES){
		   pb_release = YES;
		   preset_counter = 0;
		   }
	}
}	
/**************************************************************/
void DEBOUNCE_PUSHBUTTONS(void)
{
 if (pb_release == YES){
 	if (pb_counter < PUSHBUTTON_DEBOUNCE)
	   ++pb_counter;
	else{
		pb_counter = 0;
		pb_release = NO;
		pb = NO;
		}
	}
}
/**********************************************************************/
void TRANSLATE_PUSHBUTTONS(unsigned char data)
{
 	if (input_refresh == YES){
	   	 if (screen_display == VOLUME_SCREEN){
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
		    }
		 else{
		 	activity_counter = 0;		//reset the counter for supplementary screens
		    communication_monitor_counter = 0;
		    }
			
		 if ((data & 0x01) != 0){	 // preset D
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   preset = 0;
			   preset_selector = LEFT_AND_RIGHT_OFF;
			   
			   // in normal operation with multi pressed
			   if (((input & (MULTI_MODE)) == 0) && (mode != DOLBY_MODE)){
			   	  multi_mode = YES;
			   	  //mode = NORMAL_OPERATION;
			   	  input |= (MULTI_MODE);	  	 // turn on preset D
			   	  //input &= ~0x29;    	 // turn off input A,B,C
				  input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  if ((input & INPUT1) != 0)
				  	 input_hold = INPUT1;
				  else if ((input & INPUT2) != 0)
				  	 input_hold = INPUT2;
				  else if ((input & INPUT3) != 0)
				  	 input_hold = INPUT3;
				  else if ((input & INPUT4) != 0)
				  	 input_hold = INPUT4;
					 
				  if ((multi & 0x3F) == NO1){
				  	 input |= (INPUT1|INPUT2|INPUT3);
					 input &= ~(INPUT4);
					 multi |= BIT7;
			   	  	 }
				  else{
				  	 multi = NO2;
					 multi |= BIT7;
			   	  	 input |= (INPUT4|INPUT2|INPUT3);
					 input &= ~(INPUT1);
					 }
				  }
			   
			   // in dolby mode with multi pressed
			   else if (((input & (MULTI_MODE)) == 0) && (mode == DOLBY_MODE)){
			   	  //multi_mode = YES;
			   	  //mode = NORMAL_OPERATION;
			   	  input |= (MULTI_MODE);	  	 // turn on preset D
			   	  //input &= ~0x29;    	 // turn off input A,B,C
				  input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  if ((input & INPUT1) != 0)
				  	 input_hold = INPUT1;
				  else if ((input & INPUT2) != 0)
				  	 input_hold = INPUT2;
				  else if ((input & INPUT3) != 0)
				  	 input_hold = INPUT3;
				  else if ((input & INPUT4) != 0)
				  	 input_hold = INPUT4;
					 
				  //if ((multi & 0x3F) == NO1){
				  	 input |= (INPUT1|INPUT2|INPUT3);
					 input &= ~(INPUT4);
					 multi |= BIT7;
			   	  //	 }
				  /*else{
				  	 multi = NO2;
					 multi |= BIT7;
			   	  	 input |= (INPUT4|INPUT2|INPUT3);
					 input &= ~(INPUT1);
					 }*/
				  }
			   
			   // in dolby mode monitoring downmix with multi pressed
			   else if (((input & (MULTI_MODE)) != 0) && (mode == DOLBY_MODE)){
			   	  multi_mode = NO;
			   	  input &= ~(MULTI_MODE); 	 // turn on preset D
			   	  //input &= ~0x29;    	 // turn off input A,B,C
				  input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  input &= ~(INPUT4|INPUT2|INPUT3|INPUT1);
				  input |= (input_hold);
				  multi &= ~BIT7;
				  preset_selector = LEFT_AND_RIGHT;
				  if ((input & INPUT1) != 0)
				  	 //input_number = NO1;
					 preset = chA;
				  else if ((input & INPUT2) != 0)
				  	 //input_number = NO2;
					 preset = chB;
				  else if ((input & INPUT3) != 0)
				  	 //input_number = NO3;
					 preset = chC;
				  else if ((input & INPUT4) != 0)
				  	 //input_number = NO4;
					 preset = chD;
				  }
			   
			   //in multi mode
			   else{
			   	  multi_mode = NO;
			   	  input &= ~(MULTI_MODE); 	 // turn on preset D
			   	  //input &= ~0x29;    	 // turn off input A,B,C
				  input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  input &= ~(INPUT4|INPUT2|INPUT3|INPUT1);
				  input |= (input_hold);
				  multi &= ~BIT7;
				  if ((input & INPUT1) != 0)
				  	 input_number = NO1;
				  else if ((input & INPUT2) != 0)
				  	 input_number = NO2;
				  else if ((input & INPUT3) != 0)
				  	 input_number = NO3;
				  else if ((input & INPUT4) != 0)
				  	 input_number = NO4;
				  }
		 	   }
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   //if multi mode
			   if (multi_mode == NO){
			   	  // if not dolby mode
				  if (mode != DOLBY_MODE){
				  	 refresh = YES;	   //you must update the screen to acknowledge the change
		 	   	  	 preset = 0;
			   	  	 preset_selector = LEFT_AND_RIGHT_OFF;
			   	  	 input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  	 if ((input & 0x20) == 0){ // IN DOLBY MODE?
			   	  	 	  input |= (MULTI_MODE);
					 	  multi |= BIT7;
				  	 	  ///input |= (input_hold);
					 	  if ((input & INPUT1) != 0){
				  	 	   	 input_number = NO1;
							 input_hold = INPUT1;
				 		  	 }
				  	 	  else if ((input & INPUT2) != 0){
				  	 	  	 input_number = NO2;
							 input_hold = INPUT2;
							 }
				  	 	  else if ((input & INPUT3) != 0){
				  	 	  	 input_number = NO3;
							 input_hold = INPUT3;
							 }
				  	 	  else if ((input & INPUT4) != 0){
				  	 	  	 input_number = NO4;
							 input_hold = INPUT4;
							 }
				  	      }
				  	 
					 input |= (INPUT1|INPUT2|INPUT3);
					 input &= ~(INPUT4);
					 input |=  0x20;	  	 // turn on preset C
			   	  	 //input &= ~0x89;    	 // turn off input A,B,D
				  	 mode = DOLBY_MODE;			 // NO, GO INTO DOLBY MODE
				  	 }
				// if dolby mode
				else{
			      input &= ~0x20;	  	 // turn on preset C
			      input &= ~0x89;    	 // turn off input A,B,D
				  input &= ~(LEFT_BUTTON|RIGHT_BUTTON);
				  input &= ~(INPUT4|INPUT2|INPUT3|INPUT1);
				  input |= (input_hold);
				  if ((input & INPUT1) != 0){
				   	 input_number = NO1;
					 }
			 	  else if ((input & INPUT2) != 0){
		  	 	  	 input_number = NO2;
					 }
		  	 	  else if ((input & INPUT3) != 0){
		  	 	  	 input_number = NO3;
					 }
		  	 	  else if ((input & INPUT4) != 0){
		  	 	  	 input_number = NO4;
					 }
				  	      
				  multi_mode = NO;
			      mode = NORMAL_OPERATION;			 // YES, LEAVE DOLBY MODE
				  multi &= ~BIT7;
				  refresh = YES;	   //you must update the screen to acknowledge the change
		 	   	  preset = 0;
			   	  preset_selector = LEFT_AND_RIGHT_OFF;
				  }
		 		}  
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   //communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x08) == 0){ // SOLO RIGHT?
			   	  
				  if (multi_mode == YES){	 // if in dolby mode
					 if ((input & (MULTI_MODE)) == 0){
					 	if ((input & 0x01) == 0)
				  	 	   preset_hold = preset;
				  		input |=  0x08;	  	 // turn on preset B
			   	  		input &= ~0x01;
				  		preset_selector = RIGHT;
			   	  		if ((input & INPUT2) != 0)
				  	 	   preset = chB;
				  	 	else if ((input & INPUT3) != 0)
				  	 	   preset = chC;
				  	 	else if ((input & INPUT4) != 0)
				  	 	   preset = chD;
				  	 	else
				  	 	   preset = chA;
						}
					  else{  //if listening to downmix
					    if (monitor_mode_output == STEREO){
						   if ((input & 0x01) == 0)
				  	 	   	  preset_hold = preset;
				  		   input |=  0x08;	  	 // turn on preset B
			   	  		   input &= ~0x01;
				  		   preset_selector = RIGHT;
						   preset = 0;
/*			   	  		   if ((input & INPUT2) != 0)
				  	 	   	  preset = chB;
				  	 	   else if ((input & INPUT3) != 0)
				  	 	   		preset = chC;
				  	 	   else if ((input & INPUT4) != 0)
				  	 	   		preset = chD;
				  	 	   else
				  	 	   	   preset = chA;*/
						   }
						}
					 }
				  else if ((input & 0x20) == 0){  // if not dolby mode
					 if ((input & 0x01) == 0)
				  	 	preset_hold = preset;
				  	 input |=  0x08;	  	 // turn on preset B
			   	  	 input &= ~0x01;
				  	 preset_selector = RIGHT;
			   	  	 if (input_number == NO2)
				  	 	preset = chB;
				  	 else if (input_number == NO3)
				  	 	  preset = chC;
				  	 else if (input_number == NO4)
				  	 	  preset = chD;
				  	 else
				  	 	 preset = chA;
					 }
				  else{	 // if in dolby mode
					 if ((input & (MULTI_MODE)) == 0){
					 	if ((input & 0x01) == 0)
				  	 	   preset_hold = preset;
				  		input |=  0x08;	  	 // turn on preset B
			   	  		input &= ~0x01;
				  		preset_selector = RIGHT;
			   	  		if ((input & INPUT2) != 0)
				  	 	   preset = chB;
				  	 	else if ((input & INPUT3) != 0)
				  	 	   preset = chC;
				  	 	else if ((input & INPUT4) != 0)
				  	 	   preset = chD;
				  	 	else
				  	 	   preset = chA;
						}
					  else{  //if listening to downmix
					    if (monitor_mode_output == STEREO){
						   if ((input & 0x01) == 0)
				  	 	   	  preset_hold = preset;
				  		   input |=  0x08;	  	 // turn on preset B
			   	  		   input &= ~0x01;
				  		   preset_selector = RIGHT;
						   preset = 0;
/*			   	  		   if ((input & INPUT2) != 0)
				  	 	   	  preset = chB;
				  	 	   else if ((input & INPUT3) != 0)
				  	 	   		preset = chC;
				  	 	   else if ((input & INPUT4) != 0)
				  	 	   		preset = chD;
				  	 	   else
				  	 	   	   preset = chA;*/
						   }
						}
					 }
				  }
			   else{
			   	  input &= ~0x08;	  	 // turn on preset B
			   	  preset = preset_hold;
			   	  if (preset != 0)
				  	 preset_selector = LEFT_AND_RIGHT;
				  else
				     preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   }
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   //screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   //screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   //communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){ // SOLO LEFT?
			   	  if (multi_mode == YES){  //if in dolby mode
				     if ((input & (MULTI_MODE)) == 0){
					 	if ((input & 0x08) == 0)
				  	 	   preset_hold = preset;
			   	  	 	input |=  0x01;	  	 // turn on preset A
				  	 	input &= ~0x08;
				  	 	preset_selector = LEFT;
			   	  
				  	 	if ((input & INPUT2) != 0)
				  	 	   preset = chB;
				  	 	else if ((input & INPUT3) != 0)
				  	 	   preset = chC;
				  	 	else if ((input & INPUT4) != 0)
				  	 	   preset = chD;
				  	 	else
				  	 	   preset = chA;
						}
					  else{
					  	 if (monitor_mode_output == STEREO){
						 	if ((input & 0x08) == 0)
				  	 	   	   preset_hold = preset;
			   	  	 		input |=  0x01;	  	 // turn on preset A
				  	 		input &= ~0x08;
				  	 		preset_selector = LEFT;
			   	  			preset = 0;
							
/*				  	 		if ((input & INPUT2) != 0)
				  	 	   	   preset = chB;
				  	 		else if ((input & INPUT3) != 0)
				  	 	   		 preset = chC;
				  	 		else if ((input & INPUT4) != 0)
				  	 	   		 preset = chD;
				  	 		else
				  	 	   		preset = chA;*/
							}
						}
					 }
				  else if ((input & 0x20) == 0){
				  	 if ((input & 0x08) == 0)
				  	 	preset_hold = preset;
			   	  	 input |=  0x01;	  	 // turn on preset A
				  	 input &= ~0x08;
				  	 preset_selector = LEFT;
			   	  
				  	 if (input_number == NO2)
				  	 	preset = chB;
				  	 else if (input_number == NO3)
				  	 	  preset = chC;
				  	 else if (input_number == NO4)
				  	 	  preset = chD;
				  	 else
				  	 	 preset = chA;
					 }
				  else{  //if in dolby mode
				     if ((input & (MULTI_MODE)) == 0){
					 	if ((input & 0x08) == 0)
				  	 	   preset_hold = preset;
			   	  	 	input |=  0x01;	  	 // turn on preset A
				  	 	input &= ~0x08;
				  	 	preset_selector = LEFT;
			   	  
				  	 	if ((input & INPUT2) != 0)
				  	 	   preset = chB;
				  	 	else if ((input & INPUT3) != 0)
				  	 	   preset = chC;
				  	 	else if ((input & INPUT4) != 0)
				  	 	   preset = chD;
				  	 	else
				  	 	   preset = chA;
						}
					  else{
					  	 if (monitor_mode_output == STEREO){
						 	if ((input & 0x08) == 0)
				  	 	   	   preset_hold = preset;
			   	  	 		input |=  0x01;	  	 // turn on preset A
				  	 		input &= ~0x08;
				  	 		preset_selector = LEFT;
			   	  			preset = 0;
							
/*				  	 		if ((input & INPUT2) != 0)
				  	 	   	   preset = chB;
				  	 		else if ((input & INPUT3) != 0)
				  	 	   		 preset = chC;
				  	 		else if ((input & INPUT4) != 0)
				  	 	   		 preset = chD;
				  	 		else
				  	 	   		preset = chA;*/
							}
						}
					 }
				  }
			   else{
			      input &= ~0x01;	  	 // turn on preset A
			   	  preset = preset_hold;
			   	  if (preset != 0)
				  	 preset_selector = LEFT_AND_RIGHT;
				  else
				     preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   }
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	input &= ~0x09;;
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	preset_selector = LEFT_AND_RIGHT_OFF;
			   
			if (multi_mode == YES){
			   save_source = YES;
			   input &= ~(MULTI_MODE);
			   input |= (INPUT4);	 // turn on input 4
			   input &= ~(INPUT1|INPUT2|INPUT3);   // turn off input 1-3
			   input_number = NO4;
			   multi &= ~BIT7;
			   multi_mode = NO;
			   mode = NORMAL_OPERATION;
			   }
		    else if (mode == DOLBY_MODE){
			   if (preset != chD){ 
			   	  input |= (INPUT4);	 // turn on input 3
			   	  input &= ~(INPUT1|INPUT2|INPUT3);	 // turn off input 1,2 and 4
				  preset = chD;
				  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{ 
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  preset = 0;
				  multi |= BIT7;
			   	  input |= (MULTI_MODE);
			   	  }
			   }
			//else if ((input & (INPUT4)) == 0){
			else{
			   preset = 0;
			   save_source = YES;
			   input |= (INPUT4);	 // turn on input 4
			   input &= ~(INPUT1|INPUT2|INPUT3);   // turn off input 1-3
			   input_number = NO4;
			   if (((input & (MULTI_MODE)) != 0) && ((multi & 0x3F) == NO1)){
			   	  input &= ~(MULTI_MODE);
			   	  multi &= ~BIT7;
				  mode = NORMAL_OPERATION;
			   	  }
			   }
			}
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	input &= ~0x09;
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	preset_selector = LEFT_AND_RIGHT_OFF;
			
			//if not multi and not dolby
			if (multi_mode == YES){
/*			   if (preset != chC){ 
			   	  input |= (INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT1|INPUT2|INPUT4);	 // turn off input 1,2 and 4
				  preset = chC;
			   	  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{ 
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  preset = 0;
				  multi |= BIT7;
			   	  input |= (MULTI_MODE);
			   	  }*/
			   
			   save_source = YES;
			   input &= ~(MULTI_MODE);
			   input |= (INPUT3);	 // turn on input 3
			   input &= ~(INPUT1|INPUT2|INPUT4);	 // turn off input 1,2 and 4
			   input_number = NO3;
			   multi &= ~BIT7;
			   mode = NORMAL_OPERATION;
			   multi_mode = NO;
			   }
			else if (mode == DOLBY_MODE){
			   if (preset != chC){ 
			   	  input |= (INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT1|INPUT2|INPUT4);	 // turn off input 1,2 and 4
				  preset = chC;
				  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{ 
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  preset = 0;
				  multi |= BIT7;
			   	  input |= (MULTI_MODE);
			   	  }
			   }
			//if multi and/or dolby
		  	//else if ((input & (INPUT3)) == 0){
			else{
			   preset = 0;
			   save_source = YES;
			   input |= (INPUT3);	 // turn on input 3
			   input &= ~(INPUT1|INPUT2|INPUT4);	 // turn off input 1,2 and 4
			   input_number = NO3;
			   preset = 0;
			   }
		    }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	input &= ~0x09;;
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	preset_selector = LEFT_AND_RIGHT_OFF;
			
			//if not multi not dolby
			if (multi_mode == YES){
/*			   if (preset != chB){ 
			   	  input |= (INPUT2);	 // turn on input 3
			   	  input &= ~(INPUT1|INPUT3|INPUT4);	 // turn off input 1,2 and 4
				  preset = chB;
			   	  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{ 
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  multi |= BIT7;
			   	  input |= (MULTI_MODE);
			   	  }*/
		       save_source = YES;
			   input &= ~(MULTI_MODE);
			   input |= (INPUT2);	 // turn on input 2
			   input &= ~(INPUT1|INPUT3|INPUT4);	 // turn off input 1,3 and 4
			   input_number = NO2;
			   multi &= ~BIT7;
			   mode = NORMAL_OPERATION;
			   multi_mode = NO;
			   
			   }
		  	else if (mode == DOLBY_MODE){
			   if (preset != chB){ 
			   	  input |= (INPUT2);	 // turn on input 3
			   	  input &= ~(INPUT1|INPUT3|INPUT4);	 // turn off input 1,2 and 4
				  preset = chB;
			   	  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{ 
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  multi |= BIT7;
			   	  input |= (MULTI_MODE);
				  preset = 0;
			   	  }
			   }
		  	//else if ((input & (INPUT2)) == 0){
			else{
			   preset = 0;
			   save_source = YES;
			   input |= (INPUT2);	 // turn on input 2
			   input &= ~(INPUT1|INPUT3|INPUT4);	 // turn off input 1,3 and 4
			   input_number = NO2;
			   preset = 0;
			   }
		    }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	input &= ~0x09;
			refresh = YES;	   //you must update the screen to acknowledge the change
		    preset_selector = LEFT_AND_RIGHT_OFF;
			
			if (multi_mode == YES){
/*			   if (preset != chA){
			   	  input |= (INPUT1);	 // turn on input 3
			   	  input &= ~(INPUT2|INPUT3|INPUT4);	 // turn off input 1,2 and 4
				  preset = chA;
			   	  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  multi |= BIT7;
				  input |= (MULTI_MODE);
			   	  }*/
			   save_source = YES;
			   input &= ~(MULTI_MODE);
			   input |= (INPUT1);	 // turn on input 1
			   input &= ~(INPUT2|INPUT3|INPUT4);	 // turn off input 2-4
			   input_number = NO1;
			   multi &= ~BIT7;
			   mode = NORMAL_OPERATION;
			   multi_mode = NO;
			   
			   }
		  	else if (mode == DOLBY_MODE){
			   if (preset != chA){
			   	  input |= (INPUT1);	 // turn on input 3
			   	  input &= ~(INPUT2|INPUT3|INPUT4);	 // turn off input 1,2 and 4
				  preset = chA;
			   	  multi &= ~BIT7;
			   	  input &= ~(MULTI_MODE);
			   	  preset_selector = LEFT_AND_RIGHT;
				  }
			   else{
			   	  input |= (INPUT1|INPUT2|INPUT3);	 // turn on input 3
			   	  input &= ~(INPUT4);	 // turn off input 1,2 and 4
			   	  multi |= BIT7;
				  input |= (MULTI_MODE);
				  preset = 0;
			   	  }
			   }
		  	//else if ((input & (INPUT1)) == 0){
			else{
			   preset = 0;
			   save_source = YES;
			   input |= (INPUT1);	 // turn on input 1
			   input &= ~(INPUT2|INPUT3|INPUT4);	 // turn off input 2-4
			   input_number = NO1;
			   if (((input & (MULTI_MODE)) != 0) && ((multi & 0x3F) == NO2)){
			   	  input &= ~(MULTI_MODE);
			   	  multi &= ~BIT7;
			   	  }
			   }
			}
	  SAVE_INPUT_SOURCE_INFORMATION();
	  }
 	 //PORTA = OUTPUT_LEDS(input, 0xFF);
	 SHIFT_OUT_LEDS();
 	 input_refresh = NO;
}
/**********************************************************************/
void SHIFT_OUT_LEDS(void)
{
 unsigned char mod_input = 0;
 
 if ((input & BIT0) != 0)   //preset A
 	mod_input |= BIT2;
 if ((input & BIT1) != 0)	//input 1
 	mod_input |= BIT6;
 if ((input & BIT2) != 0)	//input 2
 	mod_input |= BIT7;
 if ((input & BIT3) != 0)	//preset B
 	mod_input |= BIT3;
 if ((input & BIT4) != 0)	//input 3
 	mod_input |= BIT5;
 if ((input & BIT5) != 0)	//preset C
 	mod_input |= BIT1;
 if ((input & BIT6) != 0)	//input 4
 	mod_input |= BIT4;
 if ((input & BIT7) != 0)	//preset D
 	mod_input |= BIT0;
 
 //PORTA = 0;
 SHIFT_OUT(mod_input);
 
/* if (led_shift == 6)
 	led_shift = 3;
 else
    led_shift++;
	
 //PORTA = INVERT_DATA(PORTA) & (BIT6|BIT5|BIT4|BIT3);*/
 
 
}
/*************************************************************/
void SAVE_INPUT_SOURCE_INFORMATION(void)
{
  	switch(source){
 		 case ASSIGNS:
		 	  assigns_input_source = SAVE_SOURCE(input);	//save changes to input in analog mode
		 	  break;
		 case ANALOG:
		 	  analog_input_source = SAVE_SOURCE(input);		//save changes to input in AES75 mode
		 	  break;
		 case AES75:
		 	  aes75_input_source = SAVE_SOURCE(input);		//save changes to input in AES75 mode
		 	  break;
		 case AES110:
		 	  aes110_input_source = SAVE_SOURCE(input);		//save changes to input in AES110 mode
		 	  break;
		 case SDI12:
		 	  sdi12_input_source = SAVE_SOURCE(input);		//save changes to input in SDI12 mode
		 	  break;
		 default:   // SDI34
		      sdi34_input_source = SAVE_SOURCE(input);		//save changes to input in SDI34 mode
		 }
}
/*************************************************************/
/*void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4)
{
 int index = 0;
 
 
 while (index < 8){
 	while (EEPROMwrite((preset_index*32)+index+1, *data1))
		WDR();
		
	// clear watchdog timer, just in case
 	WDR();
 
	index++;
	data1++;
	}
 
 while (index < 16){
 	while (EEPROMwrite((preset_index*32)+index+1, *data2))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data2++;
	}
 
 while (index < 24){
 	while (EEPROMwrite((preset_index*32)+index+1, *data3))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data3++;
	}
 
 while (index < 32){
 	while (EEPROMwrite((preset_index*32)+index+1, *data4))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data4++;
	}
 
}*/
/*************************************************************/
/*void SAVE_MODE_IN_EEPROM(void)
{
 CLI();
 
 // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
	WDR();
	SAVE_DATA(OUTPUT_ADDRESS, output);
	WDR();
	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	WDR();
	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
	WDR();
	SAVE_DATA(AES75_ENABLED_ADDRESS, aes75_enabled);
	WDR();
	SAVE_DATA(REFERENCE_ADDRESS, reference);
	WDR();
	SAVE_DATA(MULTI_ADDRESS, multi);
	WDR();
	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
	WDR();
	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	WDR();
	SAVE_DATA(MONITOR_MODE_ADDRESS, monitor_mode_output);
	WDR();
	SAVE_DATA(SOURCE_ADDRESS, source);
	WDR();
	SAVE_DATA(ANALOG_ADDRESS, analog_input_source);
	WDR();
	SAVE_DATA(AES75_ADDRESS, aes75_input_source);
	WDR();
	SAVE_DATA(AES110_ADDRESS, aes110_input_source);
	WDR();
	SAVE_DATA(SDI12_ADDRESS, sdi12_input_source);
	WDR();
	SAVE_DATA(SDI34_ADDRESS, sdi34_input_source);
	
 SEI();
 
}*/
/*************************************************************/
/*void RECALL_MODE_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
	volume = volume_setup_level;
	ext_volume = volume;
	WDR();
	output = EEPROMread(OUTPUT_ADDRESS);
	WDR();
	speaker = EEPROMread(SPEAKER_ADDRESS);
	WDR();
	cal_level = EEPROMread(CALIBRATION_ADDRESS);
	WDR();
	aes75_enabled = EEPROMread(AES75_ENABLED_ADDRESS);
	WDR();
	reference = EEPROMread(REFERENCE_ADDRESS);
	WDR();
	multi = EEPROMread(MULTI_ADDRESS) & 0x3F;
	WDR();
	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
	WDR();
	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	WDR();
	monitor_mode_output = EEPROMread(MONITOR_MODE_ADDRESS);
	WDR();
	source = EEPROMread(SOURCE_ADDRESS);
	WDR();
	analog_input_source = EEPROMread(ANALOG_ADDRESS);
	WDR();
	aes75_input_source = EEPROMread(AES75_ADDRESS);
	WDR();
	aes110_input_source = EEPROMread(AES110_ADDRESS);
	WDR();
	sdi12_input_source = EEPROMread(SDI12_ADDRESS);
	WDR();
	sdi34_input_source = EEPROMread(SDI34_ADDRESS);
	}
 else{
    analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	}
}*/
/*************************************************************/
/*unsigned char RECALL(unsigned char offset)
{
 unsigned char index = offset, array_index = 0;
 unsigned char data1[CHANNELS];
 
 while (index < (offset + 8)){
 	data1[array_index] = EEPROMread(offset+index);
	index++;
	array_index++;
	
	// clear watchdog timer, just in case
	WDR();
	}

 return data1[CHANNELS];
}*/
/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
/*void UART0_setup(void)
{
   if (communication_refresh == YES)
   {
      communication_refresh = NO;
	  data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	  if (communication_mode == VOLUME_SCREEN)
	  {
	     uart_byte0_next = VOLUME_COM;	   
	  }	   
	  else if (communication_mode == INFORMATION_SCREEN)
	  {
	     switch (display)
		 {
            case CONFIGURATION:
 		       uart_byte0_next = GENERAL_COM;	
		    break;
 		    case DIALNORM:
		       command3 = 0x30 + dialnorm_pgm;	
		       uart_byte0_next = GENERAL_COM;	
		    break; 		
 		    case MIXLEVEL:
 		       command3 = 0x30 + mixlevel_pgm;	
		       uart_byte0_next = GENERAL_COM;	
		    break; 
 		    default: 	   
 		       uart_byte0_next = GENERAL_COM;	
		 }
	  }
	  else if (communication_mode == SOURCE_SCREEN)
	  {
	     uart_byte0_next = GENERAL_COM;
      }
	  else if (communication_mode == FAVOURITE_SCREEN)
	  {
	     uart_byte0_next = FAVOURITE_COM;
	  }
	  else if (communication_mode == LEFT_MIX_SCREEN)
	  {
		 uart_byte0_next = LEFT_MIX_COM;
	  }
	  else if (communication_mode == RIGHT_MIX_SCREEN)
	  {
		 uart_byte0_next = RIGHT_MIX_COM;
	  }
	  else if (communication_mode == SETUP_SCREEN)
	  {
		 uart_byte0_next = SETUP_COM;
	  }
	  else
	  {
		 uart_byte0_next = GENERAL_COM;
	  }
   }
}*/
/***************************************************************/
/*void UART0_transmit_counter(void)
{
   unsigned char temp =0;
 
   if (data_available0 == YES)
   {
      if (transmit_counter0 != Transmit_Counter)
	     transmit_counter0++;
	  else
	  {
	     transmit_counter0 = 0;	   //start the transmit counter
	     //uart_received0 = 0;		   //reset uart received flag
	     switch(uart_byte0)
		 {
	   	    case VOLUME_COM:		  	// F command transmission
			   if (uart_tx_data0 == 0)
			   {
			      volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chF);
			   }
			   else if (uart_tx_data0 == 2)
			   {
/* Ali-Rem Start
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				     UART0_transmit(volume_hundreds1);
//Ali-Rem End 
//Ali-Add Start
		  	   	  
				  pairSelect = RENCAppendStatusBit(7, thirtyTwoSelect, pairSelect);
		  	      UART0_transmit(pairSelect);
//Ali-Add End
			   }
			   else if (uart_tx_data0 == 3)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_tens1);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
			   }
			   else if (uart_tx_data0 == 5)
			   {
			      UART0_transmit(chE);
			   }
			   else if (uart_tx_data0 == 6)
			   {
//Ali-Rem			      UART0_transmit(source);
			      UART0_transmit(SDI12); //Ali-Add
			   }
			   else if (uart_tx_data0 == 7)
			   {
			      UART0_transmit(input_number);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			      UART0_transmit(DOLLAR);
			   }
			   else
			   {
			      uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
			break;
		    case SETUP_COM:	 		   // setup command transmission
		  	   if (uart_tx_data0 == 0)
			   {
			      UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chL);
			   }
			   else if (uart_tx_data0 == 2)
			   {
			   	  UART0_transmit(dim_hundreds);
			   }
			   else if (uart_tx_data0 == 3)
			   {
			   	  UART0_transmit(dim_tens);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  UART0_transmit(dim_ones);
			   }
			   else if (uart_tx_data0 == 5)
			   {
			   	  UART0_transmit(chM);
			   }
			   else if (uart_tx_data0 == 6)
			   {
			   	  UART0_transmit(setup_screen_mode);
			   }
			   else if (uart_tx_data0 == 7)
			   {
			   	  UART0_transmit(chO);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			   	  UART0_transmit(output);
			   }
			   else if (uart_tx_data0 == 9)
			   {
			   	  UART0_transmit(chI);
			   }
			   else if (uart_tx_data0 == 10)
			   {
			   	  UART0_transmit(reference + 0x30);
			   }
			   else if (uart_tx_data0 == 11)
			   {
			   	  UART0_transmit(chS);
			   }
			   else if (uart_tx_data0 == 12)
			   {
			   	  UART0_transmit(speaker);
			   }
			   else if (uart_tx_data0 == 13)
			   {
			   	  UART0_transmit(chN);
			   }
			   else if (uart_tx_data0 == 14)
			   {
			   	  UART0_transmit(monitor_output);
			   }
			   else if (uart_tx_data0 == 15)
			   {
			   	  UART0_transmit(chY);
			   }
			   else if (uart_tx_data0 == 16)
			   {
			   	  UART0_transmit(cal_tens);
			   }
			   else if (uart_tx_data0 == 17)
			   {
			   	  UART0_transmit(cal_ones);
			   }
			   else if (uart_tx_data0 == 18)
			   {
			   	  UART0_transmit(chQ);
			   }
			   else if (uart_tx_data0 == 19)
			   {
			   	  UART0_transmit(dialnorm_settings);
			   }
			   else if (uart_tx_data0 == 20)
			   {
			      UART0_transmit(chZ);
			   }
			   else if (uart_tx_data0 == 21)
			   {
			      UART0_transmit(output4_settings);
			   }
			   else if (uart_tx_data0 == 22)
			   {
			   	  UART0_transmit(monitor_mode_output);
			   }
			   else if (uart_tx_data0 == 23)
			   {
			   	  UART0_transmit(DOLLAR);
			   }
			   else
			   {
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
			break;
		    default:			 // GENERAL COM
		   	   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0)
			   {
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chA);
			   }
			   else if (uart_tx_data0 == 2)
			   {
			   	  UART0_transmit(chB);
			   }
			   else if (uart_tx_data0 == 3)
			   {
			   	  UART0_transmit(chC);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  UART0_transmit(command3);	  // program number
			   }
			   else if (uart_tx_data0 == 5)
			   {
			   	  UART0_transmit(chE);
			   }
			   else if (uart_tx_data0 == 6)
			   {
//Ali-Rem			   	  UART0_transmit(source);
			   	  UART0_transmit(SDI12); //Ali-Add
			   }
			   else if (uart_tx_data0 == 7)
			   {
			   	  UART0_transmit(input_number);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			   	  UART0_transmit(chF);
			   }
			   else if (uart_tx_data0 == 9)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				  	 UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_hundreds1);
			   }
			   else if (uart_tx_data0 == 10)
			   {
			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_tens1);
			   }
			   else if (uart_tx_data0 == 11)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				     UART0_transmit(volume_ones1);
			   }
			   else if (uart_tx_data0 == 12)
			   {
			   	  UART0_transmit(chG);
			   }
			   else if (uart_tx_data0 == 13)
			   {
			   	  UART0_transmit(preset);
			   }
			   else if (uart_tx_data0 == 14)
			   {
			   	  UART0_transmit(preset_selector);
			   }
			   else if (uart_tx_data0 == 15)
			   {
			   	  UART0_transmit(chP);
			   }
			   else if (uart_tx_data0 == 16)
			   {
			   	  if (mode == DOLBY_MODE)
				  {
				     temp = multi & BIT7;
					 temp = temp | NO1;
					 UART0_transmit(temp);
				  }
				  else
				     UART0_transmit(multi);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 17)
			   {
			   	  UART0_transmit(chM);
			   }
			   else if (uart_tx_data0 == 18)
			   {
			   	  UART0_transmit(mode_select);	
			   }
			   else if (uart_tx_data0 == 19)
			   {
			   	  UART0_transmit(chX);
			   }
			   else if (uart_tx_data0 == 20)
			   {
			   	  UART0_transmit(extended_bitstream_request);
			   }
			   else if (uart_tx_data0 == 21)
			   {
			   	  UART0_transmit(DOLLAR);
			   }
			   else
			   {
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
		 }
	  }
   }
}*/
/****************************************************************/
/*unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	//wait for data to be recieved //
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		//get and return received data from buffer //
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else{
			dummy = UDR0;
			//SIEMENS8_lcd_display(error);
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}*/
/****************************************************************/
/*void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	//com_counter0 = 0;
	}
}*/
/****************************************************************/
/*void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
}*/		
/*************************************************************/
/*void UART0_receive_buffer(unsigned char data)
{
 if (uart_received0 != 0){
 	uart_received0--;
	uart_new_data_sorted0++;
 	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
	}
}*/

/*************************************************************/
/*void UART0_translate(unsigned char *data_buffer)
{
   unsigned char index2=0;
   unsigned char i = 0;
   
 
   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
   {
      com_counter0 = 0;
	  uart_new_data_sorted0--;
	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	  {
	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		 uart_received_POUND0 = YES;
		 rx_index_temp0 = 0;
		 if (translate_index0 == UART_RECEIVE_BUFFER)
		   translate_index0 = 0;
		 else
		   translate_index0++;
	  }
	  else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES))
	  {
	     if (*(data_buffer + translate_index0) == DOLLAR)
		 {
		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
		 else
		 {
		    rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
      }
	
	  else
	  {
		 if (translate_index0 == UART_RECEIVE_BUFFER)
	   	    translate_index0 = 0;
		 else
	   		translate_index0++;
	  }
   }
   else
   {
      if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	  {
	     uart_received_POUND0 = NO;
	   	 uart_received_DOLLAR0 = NO;
	   	 uart_sort_data0 = NO;
	   	 if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT))
		 {  
		    format1 = rx_buffer[1];
			configuration1 = rx_buffer[3];
			dialnorm1 = rx_buffer[6];
			mixlevel1 = rx_buffer[8];
			frame_rate1 = rx_buffer[10];
			data_rate1 = rx_buffer[12];
			mode_select1 = rx_buffer[17];
			if (rx_buffer[13] == chX)
			{
			   extended_bitstream_request_rec = rx_buffer[14];
			   if (extended_bitstream_request_rec == chA)
			      dolbybitstream1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chB)
			      dolbysurround1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chC)
				  centermix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chD)
				  surroundmix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chE)
				  rfovermodulation1 = rx_buffer[15];
			   //if (extended_bitstream_request_rec == chF)
			   //	begingain1 = rx_buffer[15];
			   //if (extended_bitstream_request_rec == chG)
			   //	endgain1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chH)
			      roomtype1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chI)
			      samplerate1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chJ)
				  bitdepth1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chK)
				  ltrtsurround1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chL)
			      ltrtcenter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chM)
				  stereodownmix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chN)
				  lorocenter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chO)
				  lorosurround1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chP)
				  dolbysurroundex1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chQ)
				  dolbyheadphone1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chR)
				  adconverter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chS)
				  dynamicrange1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chT)
				  compression1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chU)
				  originalbitstream1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chV)
				  copyright1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chW)
				  dchighpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chX)
				  bandwidthlowpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chY)
			   	  lfelowpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chZ)
				  surround3dbattn1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chF)
				  surround90phase1 = rx_buffer[15];
				 			
            //refresh = YES;
			}
			if (mode_select1 != mode)
			{
			   uart_byte0 = SETUP_COM;
			}
			if (format1 != format)
			{
			   format = format1;
			   refresh = YES;
		    }
			if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm))
			{ // command3 is the program number
			   dialnorm = dialnorm1;
			   refresh = YES;
			}
			if (configuration1 != configuration)
			{
			   configuration = configuration1;
			   refresh = YES;
			}
			if (mixlevel1 != mixlevel)
			{
			   mixlevel = mixlevel1;
			   refresh = YES;
			}
			if (frame_rate1 != frame_rate)
			{
			   frame_rate = frame_rate1;
			   refresh = YES;
			}
			if (data_rate1 != data_rate)
			{
			   data_rate = data_rate1;
			   refresh = YES;
			}
			if (dolbybitstream1 != dolbybitstream)
			{
			   dolbybitstream = dolbybitstream1;
			   refresh = YES;
			}
   		    if (dolbysurround1 != dolbysurround)
			{
			   dolbysurround = dolbysurround1;
			   refresh = YES;
			}
			if (centermix1 != centermix)
			{
			   centermix = centermix1;
			   refresh = YES;
			}
			if (surroundmix1 != surroundmix)
			{
			   surroundmix = surroundmix1;
			   refresh = YES;
		    }
			if (rfovermodulation1 != rfovermodulation)
			{
			   rfovermodulation = rfovermodulation1;
			   refresh = YES;
			}
			if (begingain1 != begingain)
			{
			   begingain = begingain1;
			   refresh = YES;
		    }
			if (endgain1 != endgain)
			{
			   endgain = endgain1;
			   refresh = YES;
			}
			if (roomtype1 != roomtype)
			{
			   roomtype = roomtype1;
			   refresh = YES;
			}
            if (samplerate1 != samplerate)
			{
			   samplerate = samplerate1;
			   refresh = YES;
			}
			  
			if (bitdepth1 != bitdepth)
			{
			   bitdepth = bitdepth1;
			   refresh = YES;
			}	 	
			  
			if (copyright1 != copyright)
			{
			   copyright = copyright1;
			   refresh = YES;
			}
				
			if (originalbitstream1 != originalbitstream)
			{
			   originalbitstream = originalbitstream1;
			   refresh = YES;
			}
				 	 			 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
		    }
		 }
	   
	     else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI))
		 {  
		    format1 = rx_buffer[1];
			configuration1 = rx_buffer[3];
			reference_lock = rx_buffer[5] - 0x30;
			if (format1 != format)
			{
			   format = format1;
			   refresh = YES;
			}
			if (configuration1 != configuration)
			{
			   configuration = configuration1;
			   refresh = YES;
			}
			  
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
		    }
		 }
			  
	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }*/
	    
/*         else
		 {
		    uart_received_POUND0 = NO;
	   		uart_received_DOLLAR0 = NO;
	   		uart_sort_data0 = NO;
			rx_index_temp0 = 0;
	    	while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
	  }
		
	  else if (uart_received_POUND0 != YES)
	  {
	     uart_received_POUND0 = NO;
	     uart_received_DOLLAR0 = NO;
	     uart_sort_data0 = NO;
	     rx_index_temp0 = 0;
	  }
   }
}*/
/***************************************************************/
/*void UART0_com_check(void)
{
 	if (com_counter0 != Communication_Counter)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   information_refresh = YES;
	   //uart_tx_data0 = 0;
	   //uart_received_DOLLAR0 = YES;
	   SIEMENS8_lcd_display(no_com0);
	   }
} */

/***************************************************************/
/*
void UART1_transmit_counter(void)
{
   if (data_available1 == YES)
   {
      if (transmit_counter1 != Transmit_Counter)
	     transmit_counter1++;
	  else
	  {
	     transmit_counter1 = 0;	   //start the transmit counter
	     com_counter1 = 0;
	     if (uart_byte1 == 0)
		 {
	   	    //PORTD |= 0x10; 	   	   // turn on transmit mode
	   	    UART1_transmit(sdi_data_out1);
		    uart_byte1 = 1;
		 }
	   
	     else if (uart_byte1 == 1)
		 {
	   	    if (sdi_check == 0)
		  	   UART1_transmit(SDI_BOARD_AVAILABLE);
		    else
		  	   UART1_transmit(sdi_data_out2);
		  
		    //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
		    //		;
		  
		    //wait_ms(15);
		    //PORTD &= ~0x10; 	   	   // turn off transmit mode
	        uart_byte1 = 0;
		    data_available1 = NO;
		  
		    if (sdi_check == 0)
			{
		  	   sdi_check_counter++;
		  	   if (sdi_check_counter == 10)
			   {
			      sdi_check = 1;
				  if (analog_available == YES)
				     audio_source_max = ANALOG;
				  else
				  {
				     if (aes75_enabled)
					    audio_source_max = AES75;
					 else
						audio_source_max = AES110;
				  }
				  uart_byte1 = 3;
				  sdi_available = NO;
				  if (source > audio_source_max)
				     source = audio_source_max;
			   }	
		  	}
		 }
	  }
   }
}*/
/****************************************************************/
/*unsigned char UART1_receive(void)
{
   unsigned char i;
   unsigned char dummy;
 
   // wait for data to be recieved
   if ((UCSR1A & 0x80) != 0) 	//RXC0 is bit 7
   {
      // get and return received data from buffer//
	  if ((UCSR1A & 0x1C) == 0)  //Checking for Parity, Framing and Buffer Errors
	  {
	     i = UDR1;
		 uart_received1++;
		 //SIEMENS8_lcd_display(com_good);
		 com_counter1 = 0;
	  }
	  else
	  {
	     dummy = UDR1;
		 //SIEMENS8_lcd_display(error);
		 UART1_RX_RESET();			//restart UART0 receiver
	  }
   }
   	return i;
}*/
/****************************************************************/
/*void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	//uart_tx_data1++;
	}
}*/
/****************************************************************/
/*void UART1_RX_RESET(void)
{
 UCSR1B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR1B |= 0x10;			//enable RXEN
}*/		
/*************************************************************/
/*void UART1_translate(unsigned char data1)
{
   if ((data_available1 == NO) && (sdi_check == 0))
   {
      if (uart_received1 != 0)
	  {
 	     data_available1 = YES;
	     uart_received1 = 0;

   	     if ((data1 & 0xE0) != 0)
		 {
		    sdi_check = 1;	 // sdi board is available
 		    audio_source_max = SDI34;
		    sdi_available = YES;
		 }
	  }
   }
 
   else if (uart_received1 != 0)
   {
      data_available1 = YES;
	  uart_received1 = 0;
	  
	  if ((data1 & BIT6) == 0)
	  {
	     if (HD_SD == SD)
		    refresh = YES;
		 HD_SD = HD;
	  }
	  else
	  {
	   	 if (HD_SD == HD)
		 	refresh = YES;
		 HD_SD = SD;
	  }
	   
	  if ((data1 & SDI_CARRIER_MASK) == 0)
	  {
	   	 if (sdi_carrier_lock == NO)
		 	refresh = YES;
		 sdi_carrier_lock = YES;
	  }
	  else
	  {
	     if (sdi_carrier_lock == YES)
		    refresh = YES;
		 sdi_carrier_lock = NO;
	  }
	   
	  if ((data1 & SDI_AUDIO_MASK) == 0)
	  {
	  	 if (sdi_audio_lock == NO)
		 	refresh = YES;
	   	 sdi_audio_lock = YES;
	  }
	  else
	  {
	   	 if (sdi_audio_lock == YES)
		 	refresh = YES;
		 sdi_audio_lock = NO;
	  }
   }

   else
   {
      sdi_data_out2 = 0x70; 
	  if (sdi_check != 0)
	  {
        
	     if ((mode == DOLBY_MODE) && (source == ASSIGNS))
		 {
	   	    if ((assign_source == SDI12) && (assign_input == NO1))
	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	        else if ((assign_source == SDI12) && (assign_input == NO2))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((assign_source == SDI12) && (assign_input == NO3))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((assign_source == SDI12) && (assign_input == NO4))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	    else if ((assign_source == SDI34) && (assign_input == NO1))
	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO2))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO3))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO4))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
		 }
		  
	     else
		 {
	   	    if ((source == SDI12) && (input_number == NO1))
	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	        else if ((source == SDI12) && (input_number == NO2))
	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((source == SDI12) && (input_number == NO3))
	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((source == SDI12) && (input_number == NO4))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	    else if ((source == SDI34) && (input_number == NO1))
	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO2))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO3))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO4))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
		 }
	  }
 	  else
	     sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
   }
}*/
/***************************************************************/
/*void UART1_com_check(void)
{
   if (com_counter1 != Communication_Counter)
      com_counter1++;
   else
   {
      com_counter1 = 0;	   //start the com counter
	  data_available1 = YES;
	  //SIEMENS8_lcd_display(no_com0);
   }
} */
/*************************************************************/
void DATA_initialization(void)
{
   unsigned char i;
   unsigned char data;
 
   data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
  
 
   if (mode == DOLBY_MODE)
   {
      setup_screen_mode = DOLBY_MODE;
	  input = 0x02;
	  input_number = NO1;
	  voiceover = NO;
      //source = AES75;
	
/*	if (data == KEY){
 	   source = EEPROMread(SOURCE_ADDRESS);
 	   WDR();
	   analog_enabled = EEPROMread(ANALOG_ENABLED_ADDRESS);
	   WDR();
	   aes75_enabled = EEPROMread(AES75_ENABLED_ADDRESS);
	   WDR();
	   aes110_enabled = EEPROMread(AES110_ENABLED_ADDRESS);
	   WDR();
	   sdi12_enabled = EEPROMread(SDI12_ENABLED_ADDRESS);
	   WDR();
	   sdi34_enabled = EEPROMread(SDI34_ENABLED_ADDRESS);
	   WDR();
	   inputs_enabled = EEPROMread(INPUTS_ENABLED_ADDRESS);
	   WDR();
	   }
 	else
   	   source = AES75;*/
 
      ANALOG_CHECK();
		
 	  if (sdi_available == NO)
	  {
 	     //if (source > AES110)
	   	 if (analog_available == YES)
		 {
	   	    if (source > ANALOG)
	   	  	   source = AES75;
	   	 }
	     else if (source > AES110)
	   	    source = AES75;
	  }
	
      if (source > audio_source_max)
	     source = AES75;
	  
      preset = 0;
	  preset_tally = 0;
	  preset_left_or_right = LEFT;
	  preset_index = PRESETA;
	  preset_counter = 0;
	  prologic = YES;
	  audio_source_min = ASSIGNS;
   }
	
   //SAVE_INPUT_SOURCE_INFORMATION();
   //PORTA = OUTPUT_LEDS(input, 0xFF);
   SHIFT_OUT_LEDS();
 	
		
}
/*************************************************************
void DATA_re_initialization(void)
{
 unsigned char i;
 unsigned char data;
 
 if (mode == DOLBY_MODE){
 	setup_screen_mode = DOLBY_MODE;
	input = 0x02;
	input_number = NO1;
	voiceover = NO;
    aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	//source = AES75;
	preset = 0;
	preset_tally = 0;
	preset_left_or_right = LEFT;
	preset_index = PRESETA;
	preset_counter = 0;
	prologic = YES;
	audio_source_min = ASSIGNS;
	if (source > SDI34){
	   source = ASSIGNS;
	   PROCESS_SOURCE_INCREMENT();
	   }
	}
 
 
 SAVE_INPUT_SOURCE_INFORMATION();
 //PORTA = OUTPUT_LEDS(input, 0xFF);
 SHIFT_OUT_LEDS();
 	
 PROCESS_PRESET_SOURCES();
 		
}
/*************************************************************/
void ANALOG_CHECK(void)
{
//   analog_available = YES;
//   if (audio_source_max < ANALOG)
   	  audio_source_max = ANALOG;
//	NOP();
}
/****************** THE END OF THE SUBROUTINES ***************/
/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main1()
{
   initialization();
   rotEncUsingInterruptsInit(TIMER3, &ENCODER1UPPORT, ENCODER1UPBIT, &ENCODER1UPDDR, &ENCODER1DOWNPORT, ENCODER1DOWNBIT, &ENCODER1DOWNPIN, &ENCODER1DOWNDDR, &SWITCHPORT, SWITCHBIT, &SWITCHPIN, &SWITCHDDR);	 
	 //plo removed SIEMENS8_lcd_display(op_line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 	 
	 RECALL_MODE_FROM_EEPROM();
	 mode = NORMAL_OPERATION;
	 aes110_enabled = NO;
	 
	/* plo removed begin 27 while(sdi_check == 0){	// check for sdi board availabilty
	 
	 		WDR();
			
			// UART1 COMMUNICATIONS
			
			UART1_transmit_counter();				//this routine co-ordinates transmitting data
			sdi_data_in = UART1_receive();		    //this routine recieves data from the UART
			UART1_translate(sdi_data_in);			// translate data from main board and return that data is valid and allow for tranmission to occur
			UART1_com_check();

			}*/ // plo removed end 27
	 
	 uart0_init();
 	 DATA_initialization();
	 //AMS8Init32SelectorIO();  // initializes atmel port I/O for 1-32 and 33-64 selector LED
	 
	 /*plo removed start 8143
	 if (source == ANALOG)
	 	input |= (SOURCE_CHANGE(analog_input_source));
	 else if (source == AES75)
	 	input |= (SOURCE_CHANGE(aes75_input_source));
	 else if (source == AES110)
	 	input |= (SOURCE_CHANGE(aes110_input_source));
	 else if (source == SDI12)
	 	input |= (SOURCE_CHANGE(sdi12_input_source));
	 else if (source == SDI34)
	 	input |= (SOURCE_CHANGE(sdi34_input_source));
	 else{
	    if (aes75_enabled == NO){
		   source = AES110;
		   input |= (SOURCE_CHANGE(aes110_input_source));
	 	   }
		else{
		   aes75_enabled = YES;
		   source = AES75;
		   input |= (SOURCE_CHANGE(aes75_input_source));
           }
		}*/ // plo removed end 8143
		
	// plo removed SIEMENS8_lcd_display(information);
	PROCESS_VOLUME_INFORMATION(volume);
	PROCESS_CALIBRATION_INFORMATION();
	 //ANALOG_CHECK();
			  
	 while(1)
	 		{		  //this is the program
			//rotaryEncoderStateMachine(1);
		  	WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL SHAFT ENCODERS
				
			SWITCH_ENCODER1();	  			 		// translates the shaft encoder switch #1
			//SWITCH_ENCODER2();				 		// translates the shaft encoder switch #2
			SHAFT_ENCODER1();				 		// translates the shaft encoder #1
		    SHAFT_ENCODER2();				 		// translates the shaft encoder #2
			
			WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL PUSH BUTTONS
			
/*nov 20*/			PROCESS_PUSHBUTTONS();			 		// plo necc for quickness why? translates the front panel pushbuttons
/* nov 20*/			TRANSLATE_PUSHBUTTONS(pushbuttons);		//plo necc for quickness why?this routine translates the pushbutton information
			
			WDR();
			
			// SIEMENS 8 CHARACTER DISPLAY
			
			LEFT_ENCODER_UPDATE();					//plo necc for quickness why? this routine updates the audio input data
/*nov 20*/				RIGHT_ENCODER_UPDATE();					//this routine updates the volume data
			ACTIVITY_MONITOR();
			//UPDATE_DISPLAY();						//this routine updates the display with the current input and volume data
			COMMUNICATION_MONITOR();
			
			WDR();
			
			if ((save_source == YES) && ((source_encoder_pressed == NO) && (screen == INFORMATION_SCREEN))){
			   if (save_source_counter != 0)
			   	  save_source_counter--;
			   else{
				  SAVE_MODE_IN_EEPROM();
			   	  save_source = NO;
				  save_source_counter = NO_ACTIVITY_THRESHOLD;
				  }
			   }
			   
			// UART0 COMMUNICATIONS
			if (mode != pmode){
			   pmode = mode;
			   if (mode == NORMAL_OPERATION){
			   	  ramp_volume_level = NO;
				  ramp_volume_counter = 0;
				  mode_select = mode;
				  }
			   else{
			      ramp_volume_level = YES;
	  		   	  ramp_volume_counter = RAMP_COUNTER_CONSTANT;
			   	  }
	  		   }
     		else if ((ramp_volume_level == YES) && (mode == DOLBY_MODE)){
				if (ramp_volume_counter == ((RAMP_COUNTER_CONSTANT*2)/3)){
				   mode_select = mode;
				   ramp_volume_counter--;
				   }	
				else if (ramp_volume_counter != 0)
				   ramp_volume_counter--;
				else{
					ramp_volume_level = NO;
					}
				}
			
			UART0_setup();		   					//this routine updates what is to be transmitted to MOTHERBOARD
			UART0_transmit_counter();				//this routine co-ordinates transmitting data
			UART0_translate(uart_rx_buffer0);		// translate data from main board and return that data is valid and allow for tranmission to occur
			
			WDR();
			
			
			// UART1 COMMUNICATIONS
			
			/*UART1_transmit_counter();				//this routine co-ordinates transmitting data
			sdi_data_in = UART1_receive();		    //this routine recieves data from the UART
			UART1_translate(sdi_data_in);			// translate data from main board and return that data is valid and allow for tranmission to occur
			UART1_com_check();*/
						
			//ANALOG_CHECK();
//Ali-Add Start
            if (pairSelectP != pairSelect)
			   NOP();
			pairSelectP = pairSelect;
//Ali-Add End			
			}
}	