//Ams8-5 V2.00 Standard for AMS8-1 Main Board Revision
//September 20, 2007

//128K of Program Flash
//4k of EEPROM and SRAM

//Added a menu option for volume level upon startup

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 8 CHARACTERS PLUS NULL*/
 
#define N 	 				 9	   
#define PUSHBUTTON_MASK 	 0xFF
#define PRESET_MASK			 0xA9
#define UART_RECEIVE_BUFFER	 64
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1
#define RX_BUFFER			 19
#define RX_BUFFER_SIZE		 RX_BUFFER+1
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE_MAX			 MODE4

#define REVISION1			 NO2
#define REVISION2			 NO1
#define REVISION3			 NO1
#define REVISION4			 NO8


/* offsets used for displays */

#define Volume_Offset 		 2
#define Volume_Number_Offset 3
#define Dim_Offset 		 	 3
#define Dim_Number_Offset 	 4
#define Cal_Offset			 5
#define Cal_Number_Offset	 6
#define Dialnorm_Offset		 4
#define Audio_Offset 		 0
#define Com_Offset			 0
#define Type_Offset		 	 0
#define Video_Offset	 	 0
#define Error_Offset	 	 0
#define NoLock_Offset	 	 0
#define Preset_Offset		 7
#define Gain_Offset			 2
#define Speaker_Offset		 5
#define Mode_Offset			 6
#define Output_Offset		 5
#define dB_Offset			 6
#define Off_Offset			 2
#define VoiceOver_Offset	 7
#define PresetLR_Offset		 0
#define Monitor_Offset		 4
#define Assign_Offset		 1

/* parameters for encoders and backlight and uart */

#define Volume_Max		   	     76
#define Volume_Min 		   		 0
#define VOLUME_START_UP			 30
#define VOL_HUND_START			 0
#define VOL_TENS_START			 3
#define VOL_ONES_START			 0

#define DIM_MAX		   	     	 51
#define DIM_MIN 		   		 21
#define DIM_START_UP			 41
#define DIM_HUND_START			 0
#define DIM_TENS_START			 4
#define DIM_ONES_START			 1

#define CAL_MAX		   	     	 51
#define CAL_MIN 		   		 39
#define CAL_START_UP			 41
#define CAL_HUND_START			 0
#define CAL_TENS_START			 4
#define CAL_ONES_START			 1

#define AUDIO_SOURCE_MAX   		AES110
#define AUDIO_SOURCE_MIN   		AES75
#define REFERENCE_Max      		AES110
#define REFERENCE_Min      		INTERNAL
#define backlight_on	   		5
#define backlight_off	   		5
#define PRESET_DEBOUNCE   	  	9000
#define PUSHBUTTON_DEBOUNCE     255
#define ENCODER_MAX		   	    254

#define Communication_Counter   6000
//#define Transmit_Counter	  	200
//#define Transmit_Counter	  	100
//#define Transmit_Counter	  	50
#define Transmit_Counter	  	25

#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
#define NO_ACTIVITY_THRESHOLD   5000
#define CHANGE_COMMUNICATION_THRESHOLD   1000
#define LARGE_INCREMENT			3
#define CHANNELS				8
#define GAIN_MAX_TRIM			76
#define GAIN_MIN_TRIM			46
#define GAIN_OFFSET				61
#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define KEY_ASSIGN_ADDRESS		200

#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
#define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
#define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
#define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
#define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
#define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
#define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15
#define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16

#define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
#define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
#define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
#define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4

/* parameters for optrex characters */

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define NO0							0x30
#define NO1							0x31
#define NO2							0x32
#define NO3							0x33
#define NO4							0x34
#define NO5							0x35
#define NO6							0x36
#define NO7							0x37
#define NO8							0x38
#define NO9							0x39

#define SPACE						0x20
#define COLON						0x58
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25
#define QUESTION					0x3F

#define VOLUME_BAR					0x7F
#define VOLUME_BAR1					0x81
#define VOLUME_BAR2					0x82
#define VOLUME_BAR3					0x83
#define VOLUME_BAR4					0x84
#define VOLUME_BAR5					0x85
#define OMEGA						0x12

#define NO							0
#define YES							1
#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255
#define NOT_APPLICABLE				255
#define ADD							1
#define DELETE						0
#define ON							1
#define OFF							0
#define SPEAKER						1
#define LEFT_RIGHT_OUTPUT			0

#define FIXED						1
#define VARIABLE					0

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define ASSIGNS						0
#define INTERNAL					0

#define SET1_ANALOG					10
#define SET1_AES75					11
#define SET1_AES110					12
#define SET1_SDI12					13
#define SET1_SDI34					14
#define SET2_ANALOG					15
#define SET2_AES75					16
#define SET2_AES110					17
#define SET2_SDI12					18
#define SET2_SDI34					19
#define SET3_ANALOG					20
#define SET3_AES75					21
#define SET3_AES110					22
#define SET3_SDI12					23
#define SET3_SDI34					24

#define SET1						1
#define SET2						2
#define SET3						3

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3

#define CONFIGURATION				0
#define DIALNORM					1
#define FRAMERATE					2
#define DATARATE					3
#define BITDEPTH					4
#define SAMPLERATE					5
#define DOLBYBITSTREAM				6
#define DOLBYSURROUND				7
#define CENTERMIX					8
#define SURROUNDMIX					9
#define RFMODULATION				10
#define MIXLEVEL					11
#define ROOMTYPE					12
#define ORIGINALBITSTREAM			13
#define COPYRIGHT					14
#define STEREODOWNMIX				15
#define LTRTSURROUND				16
#define LTRTCENTER					17
#define LOROCENTER					18
#define LOROSURROUND				19
#define DOLBYSURROUNDEX				20
#define DOLBYHEADPHONE				21
#define ADCONVERTER					22
#define DYNAMICRANGE				23
#define COMPRESSION					24
#define DCHIGHPASS					25
#define BANDWIDTHLOWPASS			26
#define LFELOWPASS					27
#define SURROUND3DBATTN				28
#define SURROUND90PHASE				29
#define BEGINGAIN					30
#define ENDGAIN						31

#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

#define GENERAL_COM					0
#define VOLUME_COM					1
#define FAVOURITE_COM				2
#define LEFT_MIX_COM				3
#define RIGHT_MIX_COM				4
#define SETUP_COM					5

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define LEFT_MIX_SCREEN				11
#define RIGHT_MIX_SCREEN			12
#define VOICE_OVER_SCREEN			13

#define SYSTEM_SETUP_SCREEN			100
#define SETUP_SCREEN				101
#define INPUT_SCREEN				102
#define ASSIGN_SETUP_SCREEN			103
#define VERSION_SCREEN				104
#define EXIT_SCREEN					105

#define VERSION_DISPLAY_SCREEN		120
#define EXIT_VERSION_SCREEN			121

#define EXIT_METADATA_SCREEN		149
#define METADATA_ALL_SCREEN			150
//#define MIX_LEVEL_SCREEN			151
//#define DIAL_NORM_SCREEN			152
//#define DATA_RATE_SCREEN			153
//#define FRAME_RATE_SCREEN			154
#define INFORMATION1_SCREEN			151
#define INFORMATION2_SCREEN			152
#define INFORMATION3_SCREEN			153

#define EXIT_INPUT_SCREEN			170
#define AES75_DISPLAY_SCREEN		171
#define AES110_DISPLAY_SCREEN		172
#define ANALOG_DISPLAY_SCREEN		173
#define SDI12_DISPLAY_SCREEN		174
#define SDI34_DISPLAY_SCREEN		175

#define EXIT_SYSTEM_SCREEN			245
#define MODE_SCREEN					246
#define REFERENCE_SCREEN			247
#define OUTPUT4_SCREEN				248
#define DIALNORM_SCREEN				249
#define VOLUME_SETUP_SCREEN			250
#define OUTPUT_SCREEN				251
#define CALIBRATION_SCREEN			252
#define SPEAKER_SCREEN				253
#define MONITOR_SCREEN				254
#define FAVOURITE_SCREEN			255
#define DIM_SCREEN					255

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define PRESETD_MASK				0x01
#define PRESETC_MASK				0x04
#define PRESETB_MASK				0x10
#define PRESETA_MASK				0x80
#define INPUT12_MASK				0x40

#define CHANNEL1					0
#define CHANNEL2					1
#define CHANNEL3					2
#define CHANNEL4					3
#define CHANNEL5					4
#define CHANNEL6					5
#define CHANNEL7					6
#define CHANNEL8					7

#define AES75_1						0
#define AES75_2						1
#define AES75_3						2
#define AES75_4						3
#define AES110_1					4
#define AES110_2					5
#define AES110_3					6
#define AES110_4					7
#define ANALOG_1					8
#define ANALOG_2					9
#define ANALOG_3					10
#define ANALOG_4					11
#define SDI_1						12
#define SDI_2						13
#define SDI_3						14
#define SDI_4						15
#define SDI_5						16
#define SDI_6						17	 
#define SDI_7						18
#define SDI_8						19

#define ASSIGN1_SCREEN				0
#define ASSIGN2_SCREEN				1
#define ASSIGN3_SCREEN				2
#define ASSIGN4_SCREEN				3
#define EXIT_ASSIGN_SCREEN			4

#define SDI_SOURCE1					0x00
#define SDI_SOURCE2					0x01
#define SDI_SOURCE3					0x02
#define SDI_SOURCE4					0x03
#define SDI_SOURCE5					0x04
#define SDI_SOURCE6					0x05
#define SDI_SOURCE7					0x06
#define SDI_SOURCE8					0x07
#define SDI_BOARD_AVAILABLE			0x08

#define SDI_CARRIER_MASK			0x02
#define SDI_AUDIO_MASK				0x01

#define HD							0
#define SD							1

#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define IN4					0
#define MON					1

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
unsigned int com_counter0, transmit_counter0;
unsigned int com_counter1, transmit_counter1;

unsigned char data_available1 = YES, uart_tx_data1, uart_byte1 = 1;
unsigned char uart_received1, sdi_carrier_lock = 0, sdi_audio_lock = 0;
unsigned char sdi_data_in, sdi_check = 0, sdi_check_counter = 0;
unsigned char sdi_data_out1 = 0xF0, sdi_data_out2 = SDI_SOURCE1;

unsigned char data_available0 = YES, uart_byte0 = GENERAL_COM, uart_byte0_next = GENERAL_COM, uart_received_dollar = YES;
unsigned char information_refresh = NO;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
unsigned char tx_send_data0 = 0, rx_index0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];

unsigned char mute=0, analog=0;
unsigned char pb_release, pb_counter;

unsigned char preset=0, preset_tally=0, preset_left_or_right = LEFT;
unsigned char preset_index = PRESETA;
unsigned int preset_counter;
unsigned char preset_selector = LEFT_AND_RIGHT_OFF;

unsigned char reference = INTERNAL;
unsigned char screen = INFORMATION_SCREEN, display = 0, source = AES75, s_input_number = NO1, input = 0x02, input_number = NO1;
unsigned char psource = AES75;
unsigned char mode5_input_source;
unsigned char level=15, audio=0, volume=VOLUME_START_UP, refresh, mute_level = VOLUME_START_UP;
unsigned char volume_hundreds = VOL_HUND_START, volume_tens = VOL_TENS_START, volume_ones = VOL_ONES_START;
unsigned char volume_hundreds1 = VOL_HUND_START, volume_tens1 = VOL_TENS_START, volume_ones1 = VOL_ONES_START;
unsigned char mode_select1;

unsigned char ext_volume=VOLUME_START_UP;
unsigned char ext_volume_hundreds = VOL_HUND_START, ext_volume_tens = VOL_TENS_START, ext_volume_ones = VOL_ONES_START;
unsigned char ext_volume_hundreds1 = VOL_HUND_START, ext_volume_tens1 = VOL_TENS_START, ext_volume_ones1 = VOL_ONES_START;

unsigned char communication_mode = INFORMATION_SCREEN, communication_refresh;
unsigned int communication_monitor_counter;

unsigned char display_max = CONFIGURATION, display_min = COPYRIGHT;
unsigned char screen_display = INFORMATION_SCREEN;

unsigned int activity_counter;
unsigned char setup_sequence, setup = MODE_SCREEN;
unsigned char speaker = ON, mode = MODE1, setup_screen_mode = MODE1, output = VARIABLE;

unsigned char pushbuttons, pb=NO, led_refresh=NO, leds, input_refresh=YES;
unsigned char assigns_input_source=1, aes75_input_source=1, aes110_input_source=1, sdi12_input_source=1, sdi34_input_source=1;
unsigned char audio_source_max = AES110, audio_source_min = AES75;
unsigned char assign_source = AES75, assign_input = NO1;
unsigned char analog_input_source = 1, analog_available = NO;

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

unsigned char prologic = YES, prologic_hold = YES;

unsigned char mix_channelsA_L[CHANNELS]; 
unsigned char mix_channelsB_L[CHANNELS]; 
unsigned char mix_channelsC_L[CHANNELS]; 
unsigned char mix_channelsD_L[CHANNELS]; 
unsigned char mix_channelsA_Ldata;
unsigned char mix_channelsB_Ldata;
unsigned char mix_channelsC_Ldata;
unsigned char mix_channelsD_Ldata;

unsigned char mix_gainA[CHANNELS]; 
unsigned char mix_gainB[CHANNELS]; 
unsigned char mix_gainC[CHANNELS]; 
unsigned char mix_gainD[CHANNELS]; 

unsigned char mix_gainA_R[CHANNELS]; 
unsigned char mix_gainB_R[CHANNELS]; 
unsigned char mix_gainC_R[CHANNELS]; 
unsigned char mix_gainD_R[CHANNELS]; 

unsigned char mix_channelsA_R[CHANNELS]; 
unsigned char mix_channelsB_R[CHANNELS]; 
unsigned char mix_channelsC_R[CHANNELS]; 
unsigned char mix_channelsD_R[CHANNELS]; 
unsigned char mix_channelsA_Rdata;
unsigned char mix_channelsB_Rdata;
unsigned char mix_channelsC_Rdata;
unsigned char mix_channelsD_Rdata;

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
extern unsigned char volume_setup_level, volume_setup_hundreds, volume_setup_tens, volume_setup_ones;
 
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

unsigned char setup_max = SPEAKER_SCREEN;
unsigned char setup_min = EXIT_SYSTEM_SCREEN;

unsigned char firmware_setup = VERSION_DISPLAY_SCREEN;
unsigned char firmware_min = VERSION_DISPLAY_SCREEN;
unsigned char firmware_max = EXIT_VERSION_SCREEN;

unsigned char input_setup = AES75_DISPLAY_SCREEN;
unsigned char input_max = SDI34_DISPLAY_SCREEN;
unsigned char input_min = EXIT_INPUT_SCREEN;
unsigned char aes75_enabled = YES, aes110_enabled = YES, analog_enabled = YES, sdi12_enabled = YES, sdi34_enabled = YES;
unsigned char inputs_enabled = 5;

unsigned char assignment1 = AES75_1, assignment2 = AES75_1, assignment3 = AES75_1, assignment4 = AES75_1;
unsigned char assign = ASSIGN1_SCREEN;
//unsigned char assign_max = AES110_4;
unsigned char assign_max = SDI_8;
unsigned char assign_min = AES75_1;

unsigned char sdi_available = NO; HD_SD = 0;

char op_line1[] = {chW, chA, chR, chD, chB, chE, chC, chK, NULL};
char op_line2[] = {SPACE, SPACE, chA, chM, chS, NO8, SPACE, SPACE, NULL};
char op_line3[] = {SPACE, SPACE, chv, NO1, NO0, NO2, SPACE, SPACE, NULL};
char line2[] =    {NO7, NO5, OMEGA, SPACE, chL, cho, chR, cho, NULL};
char mute_temp[] = {SPACE, SPACE, chM, chu, cht, che, SPACE, SPACE, NULL};
char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
char information[] =    {SPACE, chN, cho, SPACE, chL, cho, chc, chk, NULL};
char loading[] = {VOLUME_BAR1, VOLUME_BAR2, VOLUME_BAR3, VOLUME_BAR4, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, VOLUME_BAR5, NULL};
char ref_input[] = {chR, che, chf, SPACE, SPACE, chI, chn, cht, NULL};
char presets[] = {chP, chr, che, chs, che, cht, SPACE, SPACE, NULL};
char presetL[] = {SPACE, SPACE, chL, SPACE, chS, che, chl, SPACE, NULL};
char presetR[] = {SPACE, SPACE, chR, SPACE, chS, che, chl, SPACE, NULL};
char line5[] = {SPACE, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char ext_vol[] = {chX, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
char mix_mode[] = {chM, chi, chx, chS, che, cht, chu, chp, NULL};
char gain[] = {SPACE, SPACE, SPACE, SPACE, SPACE, NO0, NO0, SPACE, NULL};
char save[] = {SPACE, SPACE, chS, chA, chV, chE, chD, SPACE, NULL};
char error[] = {SPACE, SPACE, chE, chr, chr, cho, chr, SPACE, NULL};
char no_com0[] = {SPACE, chN, cho, SPACE, chC, cho, chm, SPACE, NULL};

char output4_setup[] = {chO, chu, cht, NO4, SPACE, chI, chn, NO4, NULL};
char speaker_setup[] = {chS, chp, chk, chr, SPACE, chO, chn, SPACE, NULL};
char output_setup[] = {chO, F_SLASH, chP, SPACE, SPACE, chV, cha, chr, NULL};
char mode_setup[] = {SPACE, chM, cho, chd, che, SPACE, NO1, SPACE, NULL};
char dim_setup[] = {chD, chm, SPACE, SPACE, SPACE, SPACE, chd, chB, NULL};
char cal_setup[] = {chC, cha, chl, SPACE, SPACE, SPACE, chd, chB, NULL};
char dialnorm_setup[] = {chD, chn, SPACE, SPACE, chE, chn, chb, chd, NULL};
char All[] = {chA, chl, chl, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
extern char volume_setup[9];

char VoiceOver[] = {chV, chc, chO, chv, che, chr, SPACE, chN, NULL};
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

// for mode5.c

unsigned char mode5_setup = SET1;

extern void MODE5_PRESET_SOURCES(void);
extern void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1);
extern void MODE5_INPUT_SOURCES(void);
extern void MODE5_AUDIO_SOURCE(unsigned char audio_source2);
extern unsigned char SAVE_MODE5_SOURCE(unsigned char data);
extern unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);

// from common.c

extern unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
extern signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state1; // these hold the state machine status of the shaft encoder
extern unsigned char encoder_state2, encoder_state2_large, encoder_state2_fine; // these hold the state machine status of the shaft encoder
extern unsigned char counter, LARGE_change, FINE_change;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
extern unsigned char FINE_counter;		 //holds the data pertaining to how many volumes made in a time frame
extern unsigned char release1, switch1_counter;
extern unsigned char release2, switch2_counter;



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

// these are the subroutines pertaining to the ENCODERS

void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char endcode2);

// these are the subroutines pertaining to the EEPROM

//void EEPROM_initialization(void);
/*void EEPROM_WRITE(unsigned char eeaddress, unsigned char eedata);
unsigned char EEPROM_READ(unsigned char eeaddress);*/

// these are the subroutines pertaining to data translation

void ACTIVITY_MONITOR(void);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
unsigned char INVERT_DATA(unsigned char data);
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
void PROCESS_MIX_SOURCES(void);

void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);

void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);

void REFRESH_MIX_OUTPUT_LEDSA_L(void);
void REFRESH_MIX_OUTPUT_LEDSB_L(void);
void REFRESH_MIX_OUTPUT_LEDSC_L(void);
void REFRESH_MIX_OUTPUT_LEDSD_L(void);

void REFRESH_MIX_OUTPUT_LEDSA_R(void);
void REFRESH_MIX_OUTPUT_LEDSB_R(void);
void REFRESH_MIX_OUTPUT_LEDSC_R(void);
void REFRESH_MIX_OUTPUT_LEDSD_R(void);

void PROCESS_GAIN_SOURCESA(void);
void PROCESS_GAIN_SOURCESB(void);
void PROCESS_GAIN_SOURCESC(void);
void PROCESS_GAIN_SOURCESD(void);

void PROCESS_GAIN_SOURCESA_R(void);
void PROCESS_GAIN_SOURCESB_R(void);
void PROCESS_GAIN_SOURCESC_R(void);
void PROCESS_GAIN_SOURCESD_R(void);

void PROCESS_MIX_GAIN_VALUES(void);
void PROCESS_MIX_GAIN_VALUES_R(void);

signed char ISOLATE_ONES_DIGIT(signed char raw_data);
signed char ISOLATE_TENS_DIGIT(signed char raw_data);
void SAVE_MIX_IN_EEPROM(void);
void RECALL_MIX_FROM_EEPROM(void);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4);

void SAVE_MODE_IN_EEPROM(void);
void RECALL_MODE_FROM_EEPROM(void);
void SAVE_ASSIGN_IN_EEPROM(void);
void RECALL_ASSIGN_FROM_EEPROM(void);


void PROCESS_SETUP_SOURCES(void);
void PROCESS_VOICEOVER_SOURCES(void);
void PROCESS_DIM_INFORMATION(void);
void PROCESS_CALIBRATION_INFORMATION(void);
void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
extern void PROCESS_VOLUME_SETUP_INFORMATION(void);
void PROCESS_OUTPUT4_INFORMATION(void);

void DATA_initialization(void);
void DATA_re_initialization(void);

void PROCESS_SYSTEM_SETUP_SOURCES(void);
//void PROCESS_FAVOURITE_SOURCES(void);
void PROCESS_ASSIGNMENT_SOURCES(void);
void PROCESS_ASSIGNS_OUTPUT(void);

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

void RE_INITIALIZATION_MODE4(void);
void ANALOG_CHECK(void);

// from common.c
extern void wait_ms(int time);
extern void wait_us(int time);
extern void watchdog_init(void);
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);

extern unsigned char READ_ENCODER1(void);
extern unsigned char READ_ENCODER2(void);
extern unsigned char READ_SHAFT_ENCODER1(void);
extern unsigned char READ_SHAFT_ENCODER2(void);
extern void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_FINE(unsigned char shaft);
extern void PROCESS_SHAFT_ENCODER2_LARGE(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
extern void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
extern void SWITCH_ENCODER1(void);
extern void SWITCH_ENCODER2(void);
extern void SHAFT_ENCODER1(void);
extern void SHAFT_ENCODER2(void);
extern void DEBOUNCE_ENCODER1(void);
extern void DEBOUNCE_ENCODER2(void);

extern void RETURN_FROM_INPUT_SCREEN(void);

// from SIEMENS8.C
//these are the subroutines pertaining to the OPTREX LCD

extern void SIEMENS8_lcd_initialization(void);
extern void SIEMENS8_lcd_display(char *data1);
extern void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
extern void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row);
 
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
 	 port_init();
 	 watchdog_init();
 	 uart0_init();
 	 uart1_init();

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
 PORTD = 0x2F;
 DDRD  = 0xF0;
 
 PORTE = 0x1F;
 //DDRE  = 0xE0;
 DDRE  = 0xF0;
 
 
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

void uart0_init(void)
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
/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
 
}
/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/

/****************************************************************/
/*				This is the section for the SHAFT Encoder 1		*/
/****************************************************************/
void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1();		 //read the encoder pins
 TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
}
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & 0x04) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;	   // encoder1 switch is pressed
		   activity_counter = 0;
		   refresh = YES;
		   input_refresh = YES;
		   communication_monitor_counter = 0;
		   
		   if ((pushbuttons == SETUP_SEQUENCE_COUNTER) && (screen != SYSTEM_SETUP_SCREEN)){
		   	  screen = SYSTEM_SETUP_SCREEN;
			  screen_display = SYSTEM_SETUP_SCREEN;
			  system_setup = SETUP_SCREEN;
			  PROCESS_SYSTEM_SETUP_SOURCES();
			  SIEMENS8_lcd_display(SysSetup);
			  input_refresh = NO;
			  information_refresh = YES;
			  
			  communication_mode = SYSTEM_SETUP_SCREEN;
			  communication_refresh = YES;
			  
			  }
			  
		   else if ((screen == INFORMATION_SCREEN) || (screen == PRESET_SCREEN)){
		   	  SIEMENS8_lcd_display(line2);
			  screen = SOURCE_SCREEN;
			  screen_display = SOURCE_SCREEN;
			  
			  communication_mode = SOURCE_SCREEN;
			  
			  if (mode == MODE1){
			  	 preset = 0;
			  	 input &= ~0xA9;  				 // clear presets
				 preset_tally = 0;
				 input_refresh = YES;
				 
				 PROCESS_AUDIO_SOURCE(source);
	   
				 }
			  }
			  
		   else if (screen == SOURCE_SCREEN){
		   	  SIEMENS8_lcd_display(information);
			  screen = INFORMATION_SCREEN;		// display the information configuration screen
			  display = CONFIGURATION;
			  screen_display = INFORMATION_SCREEN;
			  
			  communication_mode = INFORMATION_SCREEN;
			  
			  }
			  
		   else if ((screen == SETUP_SCREEN) && (setup == EXIT_SYSTEM_SCREEN)){
		   	  if (setup_screen_mode != mode){
			  	 mode = setup_screen_mode;
				 DATA_re_initialization();
				 }
			  
			  SAVE_MODE_IN_EEPROM();
			  
			  screen = SYSTEM_SETUP_SCREEN;
			  screen_display = SYSTEM_SETUP_SCREEN;
			  system_setup = SETUP_SCREEN;
			  PROCESS_SYSTEM_SETUP_SOURCES();
			  SIEMENS8_lcd_display(SysSetup);
			  input_refresh = NO;
			  information_refresh = YES;
			  
			  communication_mode = SYSTEM_SETUP_SCREEN;
			  communication_refresh = YES;
			  
			  }
		   	  
		   else if ((screen == VERSION_SCREEN) && (firmware_setup == EXIT_VERSION_SCREEN)){
		   	  screen = SYSTEM_SETUP_SCREEN;
			  screen_display = SYSTEM_SETUP_SCREEN;
			  system_setup = VERSION_SCREEN;
			  PROCESS_SYSTEM_SETUP_SOURCES();
			  SIEMENS8_lcd_display(VerSetup);
			  input_refresh = NO;
			  information_refresh = YES;
			  
			  communication_mode = SYSTEM_SETUP_SCREEN;
			  communication_refresh = YES;
			  
			  }
		   
		   else if ((screen == INPUT_SCREEN) && (input_setup == EXIT_INPUT_SCREEN)){
		   	  screen = SYSTEM_SETUP_SCREEN;
			  screen_display = SYSTEM_SETUP_SCREEN;
			  system_setup = INPUT_SCREEN;
			  PROCESS_SYSTEM_SETUP_SOURCES();
			  SIEMENS8_lcd_display(InputSetup);
			  input_refresh = NO;
			  information_refresh = YES;
			  
			  communication_mode = SYSTEM_SETUP_SCREEN;
			  communication_refresh = YES;
			  
			  SAVE_DATA(ANALOG_ENABLED_ADDRESS, analog_enabled);
		  	  WDR();
		      SAVE_DATA(AES75_ENABLED_ADDRESS, aes75_enabled);
			  WDR();
			  SAVE_DATA(AES110_ENABLED_ADDRESS, aes110_enabled);
			  WDR();
			  SAVE_DATA(SDI12_ENABLED_ADDRESS, sdi12_enabled);
			  WDR();
			  SAVE_DATA(SDI34_ENABLED_ADDRESS, sdi34_enabled);
			  WDR();
			  SAVE_DATA(INPUTS_ENABLED_ADDRESS, inputs_enabled);
			  WDR();
			  
			  // ADDED 
			  RETURN_FROM_INPUT_SCREEN();
			  
			  }
			  	      
		   else if ((screen == ASSIGN_SETUP_SCREEN) && (assign == EXIT_ASSIGN_SCREEN)){
			  SAVE_ASSIGN_IN_EEPROM();
			  
			  screen = SYSTEM_SETUP_SCREEN;
			  screen_display = SYSTEM_SETUP_SCREEN;
			  system_setup = ASSIGN_SETUP_SCREEN;
			  PROCESS_ASSIGNMENT_SOURCES();
			  SIEMENS8_lcd_display(AssignSetup);
			  input_refresh = NO;
			  information_refresh = YES;
			  
			  communication_mode = SYSTEM_SETUP_SCREEN;
			  communication_refresh = YES;
			  
			  PROCESS_AUDIO_SOURCE(source);
			  
			  }
		   
		   else if (screen == SYSTEM_SETUP_SCREEN){
		   	  if (system_setup == SETUP_SCREEN){
			  	  screen = SETUP_SCREEN;
			  	  screen_display = SETUP_SCREEN;
			  	  system_setup = SETUP_SCREEN;
				  setup = MODE_SCREEN;
			  	  PROCESS_SETUP_SOURCES();
			  	  SIEMENS8_lcd_display(mode_setup);
			  	  input_refresh = NO;
			  	  information_refresh = YES;
			  	  
				  communication_mode = SETUP_SCREEN;
				  communication_refresh = YES;
				  
				  }
			  else if (system_setup == ASSIGN_SETUP_SCREEN){
			  	  screen = ASSIGN_SETUP_SCREEN;
			  	  screen_display = ASSIGN_SETUP_SCREEN;
			  	  system_setup = ASSIGN_SETUP_SCREEN;
				  assign = ASSIGN1_SCREEN;
			  	  PROCESS_ASSIGNMENT_SOURCES();
			  	  SIEMENS8_lcd_display(AssignSetup);
			  	  input_refresh = NO;
			  	  information_refresh = YES;
			  	  
				  communication_mode = ASSIGN_SETUP_SCREEN;
				  communication_refresh = YES;
				  
				  }
			  else if (system_setup == VERSION_SCREEN){
			  	  screen = VERSION_SCREEN;
			  	  screen_display = VERSION_SCREEN;
			  	  firmware_setup = VERSION_DISPLAY_SCREEN;
				  SIEMENS8_lcd_display(VersionDis);
			  	  input_refresh = NO;
			  	  information_refresh = YES;
			  	  
				  communication_mode = VERSION_SCREEN;
				  communication_refresh = YES;
				  
				  }
			  
			  else if (system_setup == INPUT_SCREEN){
			  	  screen = INPUT_SCREEN;
			  	  screen_display = INPUT_SCREEN;
			  	  input_setup = AES75_DISPLAY_SCREEN;
				  SIEMENS8_lcd_display(InputDis);
			  	  input_refresh = NO;
			  	  information_refresh = YES;
			  	  
				  communication_mode = INPUT_SCREEN;
				  communication_refresh = YES;
				  
				  }
				  
			  else if (system_setup == EXIT_SCREEN){
			  	 SIEMENS8_lcd_display(information);
			  	 screen = INFORMATION_SCREEN;		// display the information configuration screen
			  	 screen_display = INFORMATION_SCREEN;
			  	 display = CONFIGURATION;	  
			  	 input_refresh = NO;
			  	 information_refresh = YES;
			  	 
				 communication_mode = INFORMATION_SCREEN;
				 communication_refresh = YES;
				 
				 }
			  }
			    
		   else if (screen == LEFT_MIX_SCREEN){
		   	  information_refresh = YES;
			  preset_left_or_right = RIGHT;
			  screen = RIGHT_MIX_SCREEN;
			  gain_index = CHANNEL1;
			  PROCESS_MIX_SOURCES();
			  SIEMENS8_lcd_display(gain);
			  
			  communication_mode = RIGHT_MIX_SCREEN;
			  communication_refresh = YES;
			  
			  }
			  
		   else if (screen == RIGHT_MIX_SCREEN){
		   	  if (mix_information_change == YES){
			  	 	// EEPROM Write Routine
				 	SAVE_MIX_IN_EEPROM();
				 	mix_information_change = NO;
				 	SIEMENS8_lcd_display(save);	 // display save information
				 	wait_ms(500);
				 	}

			  	 SIEMENS8_lcd_display(information);
			  	 screen = INFORMATION_SCREEN;		// display the information configuration screen
			  	 screen_display = INFORMATION_SCREEN;
			  	 display = CONFIGURATION;
				 information_refresh = YES;
				 
				 communication_mode = INFORMATION_SCREEN;
				 communication_refresh = YES;
				 
				 if (mode == MODE4)
				 	RE_INITIALIZATION_MODE4();
			   }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch1 == 1){
		   	   release1 = 1;
			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
}
			

/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}

 
/**************************************************************/
void TRANSLATE_ENCODER2(unsigned char encoder2)
{
	 if ((encoder2 & 0x08) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;	   // encoder2 switch is pressed
		   if ((screen_display != SETUP_SCREEN) && (screen_display != SYSTEM_SETUP_SCREEN) && (screen_display != ASSIGN_SETUP_SCREEN) && (screen_display != VERSION_SCREEN) && (screen_display != LEFT_MIX_SCREEN) && (screen_display != RIGHT_MIX_SCREEN) && (screen_display != INPUT_SCREEN)){
		   	  screen_display = VOLUME_SCREEN;
		   	  
			  communication_mode = VOLUME_SCREEN;
			  
			  if (mute == NO){
		   	  	 mute = YES;
			 	 if (mode != MODE4){
				 	SIEMENS8_lcd_display(mute_temp);
			 	 	// changed october 19, 2006
					//if (volume < Volume_Max)
					if (volume < (Volume_Max+1))
					   mute_level = volume;
			 	 	volume = 255;
					}
				 else{
					//changed october 19, 2006
					//if (volume < Volume_Max)
					if (volume < (Volume_Max+1))
					   mute_level = volume;
			 	 	PROCESS_EXT_VOLUME_INFORMATION(ext_volume);
					SIEMENS8_lcd_display(ext_vol);
					activity_counter = 0;		   //reset counter
					
					communication_monitor_counter = 0;
					
					}
			 	 }
		      else{
		   	  	 mute = NO;
			 	 volume = mute_level;
			 	 PROCESS_VOLUME_INFORMATION(volume);
			 	 SIEMENS8_lcd_display(line5);
			 	 }
			  }
		}
	}
	else{
		// encoder2 switch is not pressed
		if (switch2 == 1)
		   release2 = 1;
	}
}	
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
 if (encoder_action1 != 0){
 	refresh = YES;
	information_refresh = YES;
	
	communication_refresh = YES;
		   
	if (screen == INFORMATION_SCREEN){
	   
	   communication_mode = INFORMATION_SCREEN;
	   
	   if (encoder_action1 == UP){
	   	  if ((mode != MODE2) && (mode != MODE4) && (format == PCM)){
		  	 if (prologic == YES)
		  	    prologic = NO;
		  	 else if (prologic == NO)
		  	    prologic = YES;
		     
			 if ((mode == MODE5) && (mode5_setup == SET3))
			 	prologic = NO;	 // PROLOGIC DISABLE IS NO
			 if ((mode == MODE5) && (mode5_setup == SET1))
			 	prologic = YES;	 // PROLOGIC DISABLE IS YES
			 
			 
			 }
		  
		  else{
		  	 PROCESS_INFORMATION_INCREMENT();
			 }
	       }
		   
		else if (encoder_action1 == DOWN){
		  if ((mode != MODE2) && (mode != MODE4) && (format == PCM)){
		  	 	if (prologic == YES)
		  	 	   prologic = NO;
		  	    else if (prologic == NO)
		  	 	   prologic = YES;
		        
				if ((mode == MODE5) && (mode5_setup == SET3))
			 	   prologic = NO;	 // PROLOGIC DISABLE IS NO
				if ((mode == MODE5) && (mode5_setup == SET1))
			 	   prologic = YES;	 // PROLOGIC DISABLE IS YES
			 	
				
				}
			 
		  else{
		  	 PROCESS_INFORMATION_DECREMENT();
			 }
		   }
	 	}
	
	else if (screen == SYSTEM_SETUP_SCREEN){
	   	  
		  communication_mode = SYSTEM_SETUP_SCREEN;
		  
		  if (encoder_action1 == UP){
	   	  	 if (system_setup == EXIT_SCREEN)
	   	  	 	  system_setup = SETUP_SCREEN;	// reset
	   	  	 else
	   	  	 	  system_setup++;	// increment audio display
		  	 }
	      else if (encoder_action1 == DOWN){
		  	 if (system_setup == SETUP_SCREEN)
		   	 	  system_setup = EXIT_SCREEN; // reset
		  	 else
		  	 	  system_setup--; 	 // decrement audio display
		  	 }
	 	  }
	
	else if (screen == VERSION_SCREEN){
	   	  
		  communication_mode = VERSION_SCREEN;
		  
		  if (encoder_action1 == UP){
	   	  	 if (firmware_setup == firmware_max)
	   	  	 	  firmware_setup = firmware_min;	// reset
	   	  	 else
	   	  	 	  firmware_setup++;	// increment audio display
		  	 }
	      else if (encoder_action1 == DOWN){
		  	 if (firmware_setup == firmware_min)
		   	 	  firmware_setup = firmware_max; // reset
		  	 else
		  	 	  firmware_setup--; 	 // decrement audio display
		  	 }
	 	  }
	
	else if (screen == INPUT_SCREEN){
	   	  
		  communication_mode = INPUT_SCREEN;
		  
		  if (encoder_action1 == UP){
	   	  	 if (input_setup == input_max)
	   	  	 	  input_setup = input_min;	// reset
	   	  	 else
	   	  	 	  input_setup++;	// increment audio display
		  	 }
	      else if (encoder_action1 == DOWN){
		  	 if (input_setup == input_min)
		   	 	  input_setup = input_max; // reset
		  	 else
		  	 	  input_setup--; 	 // decrement audio display
		  	 }
	 	  }
		  	  	  
	else if (screen == SETUP_SCREEN){
	   	  
		  communication_mode = SETUP_SCREEN;
		  
		  if (encoder_action1 == UP){
	   	  	 if (setup == setup_max)
	   	  	 	  setup = setup_min;	// reset
	   	  	 else
	   	  	 	  setup++;	// increment audio display
		  	 }
	      else if (encoder_action1 == DOWN){
		  	 if (setup == setup_min)
		   	 	  setup = setup_max; // reset
		  	 else
		  	 	  setup--; 	 // decrement audio display
		  	 }
	 	  }
		
    // if in ASSIGMENT MODE, adjust accordingly
	else if (screen == ASSIGN_SETUP_SCREEN){
	   	  
		  communication_mode = ASSIGN_SETUP_SCREEN;
		  
		  if (encoder_action1 == UP){
	   	  	 if (assign == EXIT_ASSIGN_SCREEN)
	   	  	 	  assign = ASSIGN1_SCREEN;	// reset
	   	  	 else
	   	  	 	  assign++;	// 
		  	 }
	      else if (encoder_action1 == DOWN){
		  	 if (assign == ASSIGN1_SCREEN)
		   	 	  assign = EXIT_ASSIGN_SCREEN; // reset
		  	 else
		  	 	  assign--; 	 // 
	 	  }
	 }  
	else if (screen == LEFT_MIX_SCREEN){
	   
	   communication_mode = LEFT_MIX_SCREEN;
	   
	   mix_information_change = YES;	// prepare to store changes into EEPROM
	   if (encoder_action1 == UP){
	   	  if (gain_index == CHANNEL8)
	   	  	 gain_index = CHANNEL1;	// reset
	   	  else
	   	  	 gain_index++;	// increment preset display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (gain_index == CHANNEL1)
		   	 gain_index = CHANNEL8; // reset
		  else
		  	 gain_index--; 	 // decrement preset display
		  	 }
	 	}
	else if (screen == RIGHT_MIX_SCREEN){
	   
	   communication_mode = RIGHT_MIX_SCREEN;
	   
	   mix_information_change = YES;	// prepare to store changes into EEPROM
	   if (encoder_action1 == UP){
	   	  if (gain_index == CHANNEL8)
	   	  	 gain_index = CHANNEL1;	// reset
	   	  else
	   	  	 gain_index++;	// increment preset display
		  	 }
	    else if (encoder_action1 == DOWN){
		  if (gain_index == CHANNEL1)
		   	 gain_index = CHANNEL8; // reset
		  else
		  	 gain_index--; 	 // decrement preset display
		  	 }
	 	}
	else if (screen == SOURCE_SCREEN){
	   screen_display = SOURCE_SCREEN;
	   activity_counter = 0;
	   
	   communication_mode = SOURCE_SCREEN;
	   communication_monitor_counter = 0;
	   
	   if (mode == MODE1){
		 preset = 0;
		 input &= ~0xA9;  				 // clear presets
		 }
	   
	   if (encoder_action1 == UP){
	   	  PROCESS_SOURCE_INCREMENT();
		  }
	   else if (encoder_action1 == DOWN){
		  PROCESS_SOURCE_DECREMENT();
		  }
       }
   }
 encoder_action1 = 0;
}
/*************************************************************
void PROCESS_SOURCE_INCREMENT(void)
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
 switch(source){
 	case ANALOG:
		 if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	 source = ANALOG;
		 break;

	case AES75:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else
		 	 source = AES75;
		 break;
	
	case AES110:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else
		 	source = AES110;
		 break;

	case SDI12:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else
		 	source = SDI12;
		 break;

	case SDI34:
		 if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else
		 	source = SDI34;
		 break;

	case ASSIGNS:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	default:
			NOP();
			}
}
 	
/*
 // if analog is not available then skip Analog inputs bank
 if ((analog_available == NO) && (source == (ANALOG - 1)))
	  	 source += 2;

 if (source >= audio_source_max)
	  	 source = audio_source_min;	
 else
  	 source++;	// increment audio display
}*/		  	 
/*************************************************************
void PROCESS_SOURCE_DECREMENT(void)
{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
 switch(source){
 	case ANALOG:
		 if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else
		 	 source = ANALOG;
		 break;

	case AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else
		 	 source = AES75;
		 break;
	
	case AES110:
		 if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else
		 	source = AES110;
		 break;

	case SDI12:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else
		 	source = SDI12;
		 break;

	case SDI34:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	source = SDI34;
		 break;

	case ASSIGNS:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	default:
			NOP();
			}
}
/* // if analog is not available then skip Analog inputs bank
		  if ((analog_available == NO) && (source == (ANALOG + 1)))
		  	 source -= 2;
			 
		  if (source == audio_source_min)
		   	 source = audio_source_max; 
		  else
		  	 source--; 	 // decrement audio display
		  	 }
*/	 	
/*************************************************************/
void RIGHT_ENCODER_UPDATE(void)
{
 if (encoder_action2 != 0){
 	refresh = YES;
	information_refresh = YES;
	
	communication_refresh = YES;
	
	// if in LEFT MIX MODE, adjust levels accordingly
    if (screen == LEFT_MIX_SCREEN){
	  //refresh = NO;
	  information_refresh = NO;
	  
	  communication_refresh = NO;
	  communication_mode = LEFT_MIX_SCREEN;
	 
	  mix_information_change = YES;		// prepare to store information into EEPROM
	  PROCESS_MIX_GAIN_VALUES();
	  }
	 
	// if in RIGHT MIX MODE, adjust levels accordingly
	else if (screen == RIGHT_MIX_SCREEN){
	  //refresh = NO;
	  information_refresh = NO;
	  
	  communication_refresh = NO;
	  communication_mode = RIGHT_MIX_SCREEN;
	  
	  mix_information_change = YES;		// prepare to store information into EEPROM
	  PROCESS_MIX_GAIN_VALUES_R();
	  }
    
	// if in SYSTEM SETUP MODE, do nothing
	else if (screen == SYSTEM_SETUP_SCREEN){
	  refresh = NO;
	  information_refresh = NO;
	  
	  communication_refresh = NO;
	  communication_mode = SYSTEM_SETUP_SCREEN;
	  
	  }
		
	// if in FIRMWARE MODE, do nothing
	else if (screen == VERSION_SCREEN){
	  refresh = NO;
	  information_refresh = NO;
	  
	  communication_refresh = NO;
	  communication_mode = VERSION_SCREEN;
	 
	  }
	
	// if in SETUP MODE, adjust accordingly
	else if (screen == SETUP_SCREEN){
	   
	   communication_mode = SETUP_SCREEN;
	  
	   if (setup == MODE_SCREEN){
	   	  if (encoder_action2 == UP){
	   	  	 //if (setup_screen_mode == MODE4)
			 if (setup_screen_mode == MODE_MAX)
	   	  	 	  setup_screen_mode = MODE1;	// reset
	   	  	 else if (setup_screen_mode == MODE2)
			 	  setup_screen_mode = MODE4;
				  //setup_screen_mode = MODE_MAX;
			 else
	   	  	 	  setup_screen_mode++;	// 
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (setup_screen_mode == MODE1)
		   	 	  //setup_screen_mode = MODE4; // reset
				  setup_screen_mode = MODE_MAX;
		  	 else if (setup_screen_mode == MODE4)
			 //else if (setup_screen_mode == MODE_MAX)
			 	  setup_screen_mode = MODE2;
			 else
		  	 	  setup_screen_mode--; 	 // 
		  	 }
	 	  }
		
	   else if (setup == REFERENCE_SCREEN){
	   	  if (encoder_action2 == UP){
	   	  	 if (reference == REFERENCE_Max)
	   	  	 	reference = REFERENCE_Min;	// reset
	   	     else
	   	  	 	reference++;	// increment audio display
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (reference == REFERENCE_Min)
		   	 	reference = REFERENCE_Max; // reset
		  	 else
		  	 	reference--; 	 // decrement audio display
		  	 }
		  }
		  
	  else if (setup == OUTPUT4_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if (output4_settings == IN4)
		  	 	output4_settings = MON;
		  	 else if (output4_settings == MON)
		  	 	output4_settings = IN4;
		  		}
		   }
	 else if (setup == SPEAKER_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if (speaker == ON)
		  	 	speaker = OFF;
		  	 else if (speaker == OFF)
		  	 	speaker = ON;
		  		}
		   }
		   
	   else if (setup == MONITOR_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if (monitor_output == SPEAKER)
		  	 	monitor_output = LEFT_RIGHT_OUTPUT;
		  	 else if (monitor_output == LEFT_RIGHT_OUTPUT)
		  	 	monitor_output = SPEAKER;
		  		}
		   }
		   
	   else if (setup == DIALNORM_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
		  	 if (dialnorm_settings == YES)
			 	dialnorm_settings = NO;
			 else if (dialnorm_settings == NO)
			 	dialnorm_settings = YES;
			}
		  }
		  
	   else if (setup == OUTPUT_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if (output == FIXED)
		  	 	output = VARIABLE;
		  	 else if (output == VARIABLE)
		  	 	output = FIXED;
		  	}
	       }
	   else if (setup == VOLUME_SETUP_SCREEN){
	   		if (encoder_action2 == UP){
	   	  	 if (volume_setup_level >= Volume_Max)
	   	  	 	  volume_setup_level = Volume_Max;	// reset
	   	  	 else
	   	  	 	  volume_setup_level++;	//
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (volume_setup_level <= Volume_Min)
		   	 	  volume_setup_level = Volume_Min; // reset
		  	 else
		  	 	  volume_setup_level--; 	 //
		  	 }
		  }
	 
	   
	   else if (setup == CALIBRATION_SCREEN){
	   		if (encoder_action2 == UP){
	   	  	 if (cal_level >= CAL_MAX)
	   	  	 	  cal_level = CAL_MAX;	// reset
	   	  	 else
	   	  	 	  //cal_level++;	//
				  cal_level +=2;
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (cal_level <= CAL_MIN)
		   	 	  cal_level = CAL_MIN; // reset
		  	 else
		  	 	  //cal_level--; 	 //
				  cal_level -= 2; 
		  	 }
		  }
	 }  
	
	// if in INPUT MODE, adjust accordingly
	else if (screen == INPUT_SCREEN){
	   
	   communication_mode = INPUT_SCREEN;
	  
	   if (input_setup == AES75_DISPLAY_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if ((aes75_enabled == YES) && (inputs_enabled != 1)){
		  	 	aes75_enabled = NO;
				inputs_enabled--;
				}
		  	 else if (aes75_enabled == NO){
		  	 	aes75_enabled = YES;
				inputs_enabled++;
				}
		  	 }
		  }
	   
	   if (input_setup == AES110_DISPLAY_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if ((aes110_enabled == YES) && (inputs_enabled != 1)){
		  	 	aes110_enabled = NO;
				inputs_enabled--;
				}
		  	 else if (aes110_enabled == NO){
		  	 	aes110_enabled = YES;
				inputs_enabled++;
				}
		  	}
		  }
	   
	   if (input_setup == ANALOG_DISPLAY_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if ((analog_enabled == YES) && (inputs_enabled != 1)){
		  	 	analog_enabled = NO;
				inputs_enabled--;
				}
		  	 else if (analog_enabled == NO){
		  	 	analog_enabled = YES;
				inputs_enabled++;
				}
		  	 }
		  }
	   
	   if (input_setup == SDI12_DISPLAY_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if ((sdi12_enabled == YES) && (inputs_enabled != 1)){
		  	 	sdi12_enabled = NO;
				inputs_enabled--;
				}
		  	 else if (sdi12_enabled == NO){
		  	 	sdi12_enabled = YES;
				inputs_enabled++;
				}
		  	 }
		  }
		
	   if (input_setup == SDI34_DISPLAY_SCREEN){
	   	  if ((encoder_action2 == UP) || (encoder_action2 == DOWN)){
	   	  	 if ((sdi34_enabled == YES) && (inputs_enabled != 1)){
		  	 	sdi34_enabled = NO;
				inputs_enabled--;
				}
		  	 else if (sdi34_enabled == NO){
		  	 	sdi34_enabled = YES;
				inputs_enabled++;
				}
		  	 }
		  }
	 }  
	 
	// if in ASSIGMENT MODE, adjust accordingly
	else if (screen == ASSIGN_SETUP_SCREEN){
	   
	   communication_mode = ASSIGN_SETUP_SCREEN;
	  
	   if (assign == ASSIGN1_SCREEN){ 
		  if (encoder_action2 == UP){
	   	  	 if (assignment1 == assign_max)
	   	  	 	  assignment1 = assign_min;	// reset
	   	  	 else
	   	  	 	  assignment1++;	// 
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (assignment1 == assign_min)
		   	 	  assignment1 = assign_max; // reset
		  	 else
		  	 	  assignment1--; 	 // 
	 	  }
		}
	  if (assign == ASSIGN2_SCREEN){ 
		  if (encoder_action2 == UP){
	   	  	 if (assignment2 == assign_max)
	   	  	 	  assignment2 = assign_min;	// reset
	   	  	 else
	   	  	 	  assignment2++;	// 
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (assignment2 == assign_min)
		   	 	  assignment2 = assign_max; // reset
		  	 else
		  	 	  assignment2--; 	 // 
	 	  }
		}
	  if (assign == ASSIGN3_SCREEN){ 
		  if (encoder_action2 == UP){
	   	  	 if (assignment3 == assign_max)
	   	  	 	  assignment3 = assign_min;	// reset
	   	  	 else
	   	  	 	  assignment3++;	// 
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (assignment3 == assign_min)
		   	 	  assignment3 = assign_max; // reset
		  	 else
		  	 	  assignment3--; 	 // 
	 	  }
		}
	  if (assign == ASSIGN4_SCREEN){ 
		  if (encoder_action2 == UP){
	   	  	 if (assignment4 == assign_max)
	   	  	 	  assignment4 = assign_min;	// reset
	   	  	 else
	   	  	 	  assignment4++;	// 
		  	 }
	      else if (encoder_action2 == DOWN){
		  	 if (assignment4 == assign_min)
		   	 	  assignment4 = assign_max; // reset
		  	 else
		  	 	  assignment4--; 	 // 
	 	  }
		}
	 }  
	// otherwise, RIGHT ENCODER is a volume controller
	else{   
	  //volume_display = YES;
	  screen_display = VOLUME_SCREEN;
	  activity_counter = 0;
	  //volume_check = 1;
	  
	  communication_mode = VOLUME_SCREEN;
	  communication_monitor_counter = NO;
	  
	  if (mode != MODE4){
	  	 if (mute == YES){
	  	 	mute = NO;
		 	volume = mute_level;
		 	}
		 }
	   	
	  if (LARGE_change == YES){
	   if (mode == MODE4){
	   	  if (mute == YES){
		  	 volume = ext_volume;
			 }
		  }
	  
	   if (encoder_action2 == UP){
	   	  if (volume == Volume_Max)
	   	   	 volume = Volume_Max;	// do not allow above 30
	   	  else if ((Volume_Max - volume) < LARGE_INCREMENT)
		  	 volume = Volume_Max;
		  else
	   	  	 volume = volume + LARGE_INCREMENT;	// increment volume
		  	 }
	   else if (encoder_action2 == DOWN){
		  if (volume == Volume_Min)
		   	 volume = Volume_Min; // do not allow below 0
		  else if (volume < LARGE_INCREMENT)
		  	 volume = Volume_Min;
		  else
		  	 volume = volume - LARGE_INCREMENT; 	 // decrement volume
		  }
	     
		if (mode == MODE4){
		 	if (mute == YES){
			   ext_volume = volume;
			   }
			}
			
	   }
	
	else{
	   if (mode == MODE4){
	   	  if (mute == YES){
		  	 volume = ext_volume;
			 }
		  }
		  
	   if (encoder_action2 == UP){
	   	  if (volume == Volume_Max)
	   	   	 volume = Volume_Max;	// do not allow above 30
	   	  else
	   	  	 volume++;	// increment volume
		  	 }
	   else if (encoder_action2 == DOWN){
		  if (volume == Volume_Min)
		   	 volume = Volume_Min; // do not allow below 0
		  else
		  	 volume--; 	 // decrement volume
		  }
		
		if (mode == MODE4){
		 	if (mute == YES){
			   ext_volume = volume;
			   }
			}
		}
 	}
  }
 encoder_action2 = 0;
}
/*************************************************************/
void PROCESS_AUDIO_SOURCE(unsigned char audio_source1)
{
 unsigned char temp;
 
 if (mode != MODE5){
  switch(audio_source1){
	   	case ASSIGNS:
		 	  *(line2 + Audio_Offset) = chA;
			  *(line2 + Audio_Offset + 2) = SPACE;
			  input = preset_tally | SOURCE_CHANGE(assigns_input_source); // the input source has changed use analog information
			  
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			  	 input_number = NO1;
			  else if (temp == 0x04)
			  	 input_number = NO2;
			  else if (temp == 0x10)
			  	 input_number = NO3;
			  else if (temp == 0x40)
			  	 input_number = NO4;
			  
			  PROCESS_ASSIGNS_OUTPUT();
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
		  	  
			  if ((mode != MODE3) && (mode != MODE4))
			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
			  
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			 
			  break;
		
		case AES75:
			  *(line2 + Audio_Offset) = NO7;
			  *(line2 + Audio_Offset + 1) = NO5;
			  *(line2 + Audio_Offset + 2) = OMEGA;
			  *(line2 + Audio_Offset + 3) = SPACE;
			  
			  if (mode == MODE2){
			  	 *(line2 + Audio_Offset + 4) = chL;
			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
			  	 *(line2 + Audio_Offset + 6) = chR;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
			  	 }
			  
			  /*else if ((mode == MODE4) && (input_number != NO4)){
			  	 *(line2 + Audio_Offset + 4) = NO1;
			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
			  	 *(line2 + Audio_Offset + 6) = NO2;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }*/
			  
			  else{
			  	 *(line2 + Audio_Offset + 4) = chL;
			  	 *(line2 + Audio_Offset + 5) = cho;
			  	 *(line2 + Audio_Offset + 6) = chR;
			  	 *(line2 + Audio_Offset + 7) = cho;
				 }
			  if ((mode != MODE3) && (mode != MODE4))
			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
			  
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			 
			  break;
		case AES110:
		 	  *(line2 + Audio_Offset) = NO1;
			  *(line2 + Audio_Offset + 1) = NO1;
			  *(line2 + Audio_Offset + 2) = NO0;
			  *(line2 + Audio_Offset + 3) = OMEGA;
			  
			  if (mode == MODE2){
			  	 *(line2 + Audio_Offset + 4) = SPACE;
			  	 *(line2 + Audio_Offset + 5) = chL;
			  	 *(line2 + Audio_Offset + 6) = F_SLASH;
			  	 *(line2 + Audio_Offset + 7) = chR;
			  	 }
			  
			 /* else if ((mode == MODE4) && (input_number != NO4)){
			  	 *(line2 + Audio_Offset + 4) = NO1;
			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
			  	 *(line2 + Audio_Offset + 6) = NO2;
			  	 *(line2 + Audio_Offset + 7) = SPACE;
				 }*/
				 
			  else{
			  	 *(line2 + Audio_Offset + 4) = chL;
			  	 *(line2 + Audio_Offset + 5) = cho;
			  	 *(line2 + Audio_Offset + 6) = chR;
			  	 *(line2 + Audio_Offset + 7) = cho;
				 }
			  
			  if ((mode != MODE3) && (mode != MODE4))
			  	 input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
			  
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			 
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
			  
			  if ((mode != MODE3) && (mode != MODE4)){
			  	 input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
				 }
			
			  if (mode == MODE2){
			  	 s_input_number = input_number;
				 //if (input_number == NO3)
				 //	s_input_number = NO1;
				 //if (input_number == NO4)
				 //	s_input_number = NO2;
				}
				
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			   	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			    input_number = NO3;
			  else if (temp == 0x40)
			    input_number = NO4;
			      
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
			  
			  if ((mode != MODE3) && (mode != MODE4)){
			  	 input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
				 }
 			  
			  if (mode == MODE2){
			  	 s_input_number = input_number;
				 //if (input_number == NO3)
				 //	s_input_number = NO1;
				 //if (input_number == NO4)
				 //	s_input_number = NO2;
				}
				
			  temp = input;
			  temp &= ~0xA9;
			  
			  if (temp == 0x02)
			  	input_number = NO1;
			  else if (temp == 0x04)
			   	input_number = NO2;
			  else if (temp == 0x10)
			   	input_number = NO3;
			  else if (temp == 0x40)
			   	input_number = NO4;
			     
			  }
		}

	else if (mode == MODE5){
		 MODE5_AUDIO_SOURCE(audio_source1);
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

 if (mode != MODE2){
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
 else if (mode == MODE2){
 	if (preset_index == PRESETA){
 	   *(presets + Preset_Offset - 0) = chA;
	   *(presetL + PresetLR_Offset) = chA;
	   *(presetR + PresetLR_Offset) = chA;
	   // then load mix_channelA left and mix_gainA left information
	   // then load mix_channelA right and mix_gainA right information
	   }
 	else if (preset_index == PRESETB){
 	   *(presets + Preset_Offset - 0) = chB;
	   *(presetL + PresetLR_Offset) = chB;
	   *(presetR + PresetLR_Offset) = chB;
	   // then load mix_channelB left and mix_gainB left information
	   // then load mix_channelB right and mix_gainB right information
	   }
 	else if (preset_index == PRESETC){
 	   *(presets + Preset_Offset - 0) = chC;
	   *(presetL + PresetLR_Offset) = chC;
	   *(presetR + PresetLR_Offset) = chC;
	   // then load mix_channelC left and mix_gainC left information
	   // then load mix_channelC right and mix_gainC right information
	   }
 	else if (preset_index == PRESETD){
 	   *(presets + Preset_Offset - 0) = chD;
	   *(presetL + PresetLR_Offset) = chD;
	   *(presetR + PresetLR_Offset) = chD;
	   // then load mix_channelD left and mix_gainD left information
	   // then load mix_channelD right and mix_gainD right information
	   }
 	} 
 
}
/*************************************************************/
void PROCESS_GAIN_SOURCESA(void)
{
 unsigned int result;
 
	// To display gain information of the display
	
	*(gain + Gain_Offset - 2) = chA;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chL;		  			 // display L
	
	if (mix_channelsA_L[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	// NEGATIVE VALUE
	
	if (mix_gainA[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainA[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainA[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainA[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainA[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainA[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}
	
   commandL1 = mix_gainA[0];
   commandL2 = mix_gainA[1];
   commandL3 = mix_gainA[2];
   commandL4 = mix_gainA[3];
   commandL5 = mix_gainA[4];
   commandL6 = mix_gainA[5];
   commandL7 = mix_gainA[6];
   commandL8 = mix_gainA[7];
	
}
/*************************************************************/
void PROCESS_GAIN_SOURCESB(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chB;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chL;		  			 // display L
	
	if (mix_channelsB_L[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainB[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainB[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainB[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainB[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainB[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainB[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}	
	commandL1 = mix_gainB[0];
	commandL2 = mix_gainB[1];
	commandL3 = mix_gainB[2];
	commandL4 = mix_gainB[3];
	commandL5 = mix_gainB[4];
	commandL6 = mix_gainB[5];
	commandL7 = mix_gainB[6];
	commandL8 = mix_gainB[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESC(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chC;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chL;		  			 // display L
	
	if (mix_channelsC_L[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainC[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainC[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainC[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainC[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainC[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainC[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}

	commandL1 = mix_gainC[0];
	commandL2 = mix_gainC[1];
	commandL3 = mix_gainC[2];
	commandL4 = mix_gainC[3];
	commandL5 = mix_gainC[4];
	commandL6 = mix_gainC[5];
	commandL7 = mix_gainC[6];
	commandL8 = mix_gainC[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESD(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chD;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chL;		  			 // display L
	
	if (mix_channelsD_L[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainD[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainD[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainD[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainD[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainD[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainD[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}			
   
	commandL1 = mix_gainD[0];
	commandL2 = mix_gainD[1];
	commandL3 = mix_gainD[2];
	commandL4 = mix_gainD[3];
	commandL5 = mix_gainD[4];
	commandL6 = mix_gainD[5];
	commandL7 = mix_gainD[6];
	commandL8 = mix_gainD[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESA_R(void)
{
 unsigned int result;
 
	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chA;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chR;		  			 // display R
	
	if (mix_channelsA_R[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainA_R[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainA_R[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainA_R[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainA_R[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainA_R[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainA_R[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}
	   
	commandR1 = mix_gainA_R[0];
	commandR2 = mix_gainA_R[1];
	commandR3 = mix_gainA_R[2];
	commandR4 = mix_gainA_R[3];
	commandR5 = mix_gainA_R[4];
	commandR6 = mix_gainA_R[5];
	commandR7 = mix_gainA_R[6];
	commandR8 = mix_gainA_R[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESB_R(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chB;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chR;		  			 // display R
	
	if (mix_channelsB_R[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainB_R[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainB_R[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainB_R[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainB_R[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainB_R[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainB_R[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}
	
	commandR1 = mix_gainB_R[0];
	commandR2 = mix_gainB_R[1];
	commandR3 = mix_gainB_R[2];
	commandR4 = mix_gainB_R[3];
	commandR5 = mix_gainB_R[4];
	commandR6 = mix_gainB_R[5];
	commandR7 = mix_gainB_R[6];
	commandR8 = mix_gainB_R[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESC_R(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chC;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chR;		  			 // display R
	
	if (mix_channelsC_R[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainC_R[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainC_R[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainC_R[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainC_R[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainC_R[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainC_R[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}
	
	commandR1 = mix_gainC_R[0];
	commandR2 = mix_gainC_R[1];
	commandR3 = mix_gainC_R[2];
	commandR4 = mix_gainC_R[3];
	commandR5 = mix_gainC_R[4];
	commandR6 = mix_gainC_R[5];
	commandR7 = mix_gainC_R[6];
	commandR8 = mix_gainC_R[7];
}
/*************************************************************/
void PROCESS_GAIN_SOURCESD_R(void)
{
 unsigned int result;
  	
	// To display gain information of the display
	
 	*(gain + Gain_Offset - 2) = chD;	  		 		 // display the channel
	*(gain + Gain_Offset + 1) = 0x30 + gain_index + 1;		 // display the channel
	*(gain + Gain_Offset) = chR;		  			 // display R
	
	if (mix_channelsD_R[gain_index] == 0){
	   *(gain + Gain_Offset + 3) = chO;
	   *(gain + Gain_Offset + 4) = chf;
	   *(gain + Gain_Offset + 5) = chf;
	   }
	
	else{
	
	// NEGATIVE VALUE
	
	if (mix_gainD_R[gain_index] < GAIN_OFFSET){   			   	 		 // isolate for the sign
	   *(gain + Gain_Offset + 3) = DASH;
	   
	   result = ISOLATE_TENS_DIGIT(GAIN_OFFSET - mix_gainD_R[gain_index]);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(GAIN_OFFSET - mix_gainD_R[gain_index]); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	}
	
	// POSITIVE VALUE
	
	else if (mix_gainD_R[gain_index] > GAIN_OFFSET){
	   *(gain + Gain_Offset + 3) = PLUS;
	
	   result = ISOLATE_TENS_DIGIT(mix_gainD_R[gain_index] - GAIN_OFFSET);	 // isolate for tens digit
	   if (result == 0)
	   	  *(gain + Gain_Offset + 4) = SPACE;
	   else
	      *(gain + Gain_Offset + 4) = 0x30 + result;
	
	   result = ISOLATE_ONES_DIGIT(mix_gainD_R[gain_index] - GAIN_OFFSET); 	 // isolate for ones digit
	   *(gain + Gain_Offset + 5) = 0x30 + result;
	   }
	
	// ZERO
	
	else{
	   *(gain + Gain_Offset + 3) = SPACE;
	   *(gain + Gain_Offset + 4) = SPACE;
	   *(gain + Gain_Offset + 5) = NO0;
	   }
	}			
	   
	commandR1 = mix_gainD_R[0];
	commandR2 = mix_gainD_R[1];
	commandR3 = mix_gainD_R[2];
	commandR4 = mix_gainD_R[3];
	commandR5 = mix_gainD_R[4];
	commandR6 = mix_gainD_R[5];
	commandR7 = mix_gainD_R[6];
	commandR8 = mix_gainD_R[7];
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
void PROCESS_MIX_GAIN_VALUES(void)
{
 if (preset_index == PRESETA){
 	if (encoder_action2 == UP){
	    if (mix_gainA[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainA[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainA[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainA[gain_index] == GAIN_MIN_TRIM)
		 mix_gainA[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainA[gain_index]--; 	 // decrement volume
		}
	 }
 else if (preset_index == PRESETB){
 	if (encoder_action2 == UP){
	    if (mix_gainB[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainB[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainB[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainB[gain_index] == GAIN_MIN_TRIM)
		 mix_gainB[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainB[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETC){
 	if (encoder_action2 == UP){
	    if (mix_gainC[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainC[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainC[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainC[gain_index] == GAIN_MIN_TRIM)
		 mix_gainC[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainC[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETD){
 	if (encoder_action2 == UP){
	    if (mix_gainD[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainD[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainD[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainD[gain_index] == GAIN_MIN_TRIM)
		 mix_gainD[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainD[gain_index]--; 	 // decrement volume
		}
   }
}
/*************************************************************/
void PROCESS_MIX_GAIN_VALUES_R(void)
{
 if (preset_index == PRESETA){
 	if (encoder_action2 == UP){
	    if (mix_gainA_R[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainA_R[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainA_R[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainA_R[gain_index] == GAIN_MIN_TRIM)
		 mix_gainA_R[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainA_R[gain_index]--; 	 // decrement volume
		}
	 }
 else if (preset_index == PRESETB){
 	if (encoder_action2 == UP){
	    if (mix_gainB_R[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainB_R[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainB_R[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainB_R[gain_index] == GAIN_MIN_TRIM)
		 mix_gainB_R[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainB_R[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETC){
 	if (encoder_action2 == UP){
	    if (mix_gainC_R[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainC_R[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainC_R[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainC_R[gain_index] == GAIN_MIN_TRIM)
		 mix_gainC_R[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainC_R[gain_index]--; 	 // decrement volume
		}
	 }
  else if (preset_index == PRESETD){
 	if (encoder_action2 == UP){
	    if (mix_gainD_R[gain_index] == GAIN_MAX_TRIM)
	   	 mix_gainD_R[gain_index] = GAIN_MAX_TRIM;	// do not allow above 30
	    else
	   	 mix_gainD_R[gain_index]++;	// increment volume
		 }
	  else if (encoder_action2 == DOWN){
		if (mix_gainD_R[gain_index] == GAIN_MIN_TRIM)
		 mix_gainD_R[gain_index] = GAIN_MIN_TRIM; // do not allow below 0
		else
		 mix_gainD_R[gain_index]--; 	 // decrement volume
		}
   }
}

/*************************************************************/
void PROCESS_PRESET_SOURCES(void)
{
 if (mode != MODE5){
  if (mode == MODE2){
 	if ((input & PRESET_MASK) == 0){
 	   *(presets + Preset_Offset - 7) = chN;
	   *(presets + Preset_Offset - 6) = cho;
	   *(presets + Preset_Offset - 5) = chP;
	   *(presets + Preset_Offset - 4) = chr;
	   *(presets + Preset_Offset - 3) = che;
	   *(presets + Preset_Offset - 2) = chs;
	   *(presets + Preset_Offset - 1) = che;
	   *(presets + Preset_Offset - 0) = cht;
	   }
    else{
 	   *(presets + Preset_Offset - 7) = chP;
	   *(presets + Preset_Offset - 6) = chr;
	   *(presets + Preset_Offset - 5) = che;
	   *(presets + Preset_Offset - 4) = chs;
	   *(presets + Preset_Offset - 3) = che;
	   *(presets + Preset_Offset - 2) = cht;
	   *(presets + Preset_Offset - 1) = SPACE;
	   *(presets + Preset_Offset - 0) = preset;
	   }
  	}
 else if (mode == MODE3){
 	*(presets + Preset_Offset - 7) = chP;
	*(presets + Preset_Offset - 6) = chg;
	*(presets + Preset_Offset - 5) = chm;
	
	if ((input & PRESET_MASK) == 0){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = chL;
	   *(presets + Preset_Offset - 2) = cho;
	   *(presets + Preset_Offset - 1) = chR;
	   *(presets + Preset_Offset - 0) = cho;
	   }
    else if (preset == chA){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = NO1;
	   *(presets + Preset_Offset - 2) = F_SLASH;
	   *(presets + Preset_Offset - 1) = NO2;
	   *(presets + Preset_Offset - 0) = SPACE;
	   }
    else if (preset == chB){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = NO3;
	   *(presets + Preset_Offset - 2) = F_SLASH;
	   *(presets + Preset_Offset - 1) = NO4;
	   *(presets + Preset_Offset - 0) = SPACE;
	   }
    else if (preset == chC){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = NO5;
	   *(presets + Preset_Offset - 2) = F_SLASH;
	   *(presets + Preset_Offset - 1) = NO6;
	   *(presets + Preset_Offset - 0) = SPACE;
	   }
    else if (preset == chD){
 	   *(presets + Preset_Offset - 4) = SPACE;
	   *(presets + Preset_Offset - 3) = NO7;
	   *(presets + Preset_Offset - 2) = F_SLASH;
	   *(presets + Preset_Offset - 1) = NO8;
	   *(presets + Preset_Offset - 0) = SPACE;
	   }
	} 
 else if (mode == MODE4){
 	if (input_number == NO4){
	   *(presets + Preset_Offset - 7) = chI;
	   *(presets + Preset_Offset - 6) = chn;
	   *(presets + Preset_Offset - 5) = NO4;
	   }
	else{
	   *(presets + Preset_Offset - 7) = chP;
	   *(presets + Preset_Offset - 6) = chg;
	   *(presets + Preset_Offset - 5) = chm;
	   }   
    
	if ((input & PRESET_MASK) == 0){
 	   //if (input_number == NO4){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chL;
	   	  *(presets + Preset_Offset - 2) = cho;
	   	  *(presets + Preset_Offset - 1) = chR;
	   	  *(presets + Preset_Offset - 0) = cho;
	   /*	  }
	   else{
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO1;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  }*/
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
 
 else{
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
   }
 else
 	 MODE5_PRESET_SOURCES();
  
}
/*************************************************************/
void PROCESS_SETUP_SOURCES(void)
{
 if (setup == SPEAKER_SCREEN){
 	if (speaker == ON){
	   *(speaker_setup + Speaker_Offset + 0) = SPACE;
	   *(speaker_setup + Speaker_Offset + 1) = chO;
	   *(speaker_setup + Speaker_Offset + 2) = chn;
	   }
 	//else if (speaker == OFF){
	else{
	   speaker = OFF;
	   *(speaker_setup + Speaker_Offset + 0) = chO;
	   *(speaker_setup + Speaker_Offset + 1) = chf;
	   *(speaker_setup + Speaker_Offset + 2) = chf;
	   }
	}
 
 else if (setup == MODE_SCREEN){
 	if (setup_screen_mode == MODE1)
	   *(mode_setup + Mode_Offset) = NO1;
 	else if (setup_screen_mode == MODE2)
	   *(mode_setup + Mode_Offset) = NO2;
	else if (setup_screen_mode == MODE3)
	   *(mode_setup + Mode_Offset) = NO3;
	else if (setup_screen_mode == MODE4)
	   *(mode_setup + Mode_Offset) = NO4;
	else if (setup_screen_mode == MODE5)
	   *(mode_setup + Mode_Offset) = NO5;
	else{
		 setup_screen_mode = MODE1;
		 *(mode_setup + Mode_Offset) = NO1;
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
	
} 
/*************************************************************/
void PROCESS_INPUT_SETUP_SOURCES(void)
{
 if (input_setup == AES75_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = NO7;
	*(InputDis + Speaker_Offset - 4) = NO5;
	*(InputDis + Speaker_Offset - 3) = OMEGA;
	*(InputDis + Speaker_Offset - 2) = SPACE;
	*(InputDis + Speaker_Offset - 1) = SPACE;
    *(InputDis + Speaker_Offset + 0) = SPACE;
	*(InputDis + Speaker_Offset + 1) = SPACE;
  
	if (aes75_enabled == YES){
	   *(InputDis + Speaker_Offset + 2) = chY;
	   }
 	else if (aes75_enabled == OFF){
	   *(InputDis + Speaker_Offset + 2) = chN;
	   }
	else{
		 aes75_enabled = YES;
		 *(InputDis + Speaker_Offset + 2) = chY;
	    }
	}
	
 if (input_setup == AES110_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = NO1;
	*(InputDis + Speaker_Offset - 4) = NO1;
	*(InputDis + Speaker_Offset - 3) = NO0;
	*(InputDis + Speaker_Offset - 2) = OMEGA;
	*(InputDis + Speaker_Offset - 1) = SPACE;
	*(InputDis + Speaker_Offset + 0) = SPACE;
	*(InputDis + Speaker_Offset + 1) = SPACE;
    
	if (aes110_enabled == YES){
	   *(InputDis + Speaker_Offset + 2) = chY;
	   }
 	else if (aes110_enabled == NO){
	   *(InputDis + Speaker_Offset + 2) = chN;
	   }
	else{
		 aes110_enabled = YES;
		 *(InputDis + Speaker_Offset + 2) = chY;
	    }
	
	}

 if (input_setup == ANALOG_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = chA;
	*(InputDis + Speaker_Offset - 4) = chn;
	*(InputDis + Speaker_Offset - 3) = cha;
	*(InputDis + Speaker_Offset - 2) = chl;
	*(InputDis + Speaker_Offset - 1) = cho;
	*(InputDis + Speaker_Offset + 0) = chg;
	*(InputDis + Speaker_Offset + 1) = SPACE;
       
	if (analog_enabled == YES){
	   *(InputDis + Speaker_Offset + 2) = chY;
	   }
 	else if (analog_enabled == NO){
	   *(InputDis + Speaker_Offset + 2) = chN;
	   }
	else{
		 analog_enabled = YES;
		 *(InputDis + Speaker_Offset + 2) = chY;
	    }
	}

 if (input_setup == SDI12_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = chS;
	*(InputDis + Speaker_Offset - 4) = chD;
	*(InputDis + Speaker_Offset - 3) = chI;
	*(InputDis + Speaker_Offset - 2) = NO1;
	*(InputDis + Speaker_Offset - 1) = F_SLASH;
	*(InputDis + Speaker_Offset + 0) = NO2;
	*(InputDis + Speaker_Offset + 1) = SPACE;
       
	if (sdi12_enabled == YES){
	   *(InputDis + Speaker_Offset + 2) = chY;
	   }
 	else if (sdi12_enabled == NO){
	   *(InputDis + Speaker_Offset + 2) = chN;
	   }
	else{
		 sdi12_enabled = YES;
		 *(InputDis + Speaker_Offset + 2) = chY;
	    }
	}
	
 if (input_setup == SDI34_DISPLAY_SCREEN){
	*(InputDis + Speaker_Offset - 5) = chS;
	*(InputDis + Speaker_Offset - 4) = chD;
	*(InputDis + Speaker_Offset - 3) = chI;
	*(InputDis + Speaker_Offset - 2) = NO3;
	*(InputDis + Speaker_Offset - 1) = F_SLASH;
	*(InputDis + Speaker_Offset + 0) = NO4;
	*(InputDis + Speaker_Offset + 1) = SPACE;
       
	if (sdi34_enabled == YES){
	   *(InputDis + Speaker_Offset + 2) = chY;
	   }
 	else if (sdi34_enabled == NO){
	   *(InputDis + Speaker_Offset + 2) = chN;
	   }
	else{
		 sdi34_enabled = YES;
		 *(InputDis + Speaker_Offset + 2) = chY;
	    }
	}
  
  inputs_enabled = 0;
  if (aes75_enabled == YES)
  	 inputs_enabled++;
  if (aes110_enabled == YES)
  	 inputs_enabled++;
  if (analog_enabled == YES)
  	 inputs_enabled++;
  if (sdi12_enabled == YES)
  	 inputs_enabled++;
  if (sdi34_enabled == YES)
  	 inputs_enabled++;

} 
/*************************************************************/
void PROCESS_SYSTEM_SETUP_SOURCES(void)
{
 if (system_setup == SETUP_SCREEN)
 	PROCESS_SETUP_SOURCES();
 else if (system_setup == ASSIGN_SETUP_SCREEN)
 	PROCESS_ASSIGNMENT_SOURCES();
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
/************************************************************/
void PROCESS_ASSIGNS_OUTPUT(void)
{
 if (input_number == NO1){
 	*(line2 + Audio_Offset + 1) = NO1;
	if (assignment1 == AES75_1){
 	   assign_source = AES75;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment1 == AES75_2){
 	   assign_source = AES75;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment1 == AES75_3){
 	   assign_source = AES75;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
	else if (assignment1 == AES75_4){
 	   assign_source = AES75;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment1 == AES110_1){
 	   assign_source = AES110;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment1 == AES110_2){
 	   assign_source = AES110;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
	else if (assignment1 == AES110_3){
 	   assign_source = AES110;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment1 == AES110_4){
 	   assign_source = AES110;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment1 == ANALOG_1){
 	   assign_source = ANALOG;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment1 == ANALOG_2){
 	   assign_source = ANALOG;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment1 == ANALOG_3){
 	   assign_source = ANALOG;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment1 == ANALOG_4){
 	   assign_source = ANALOG;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment1 == SDI_1){
 	   assign_source = SDI12;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
	else if (assignment1 == SDI_2){
 	   assign_source = SDI12;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment1 == SDI_3){
 	   assign_source = SDI12;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment1 == SDI_4){
 	   assign_source = SDI12;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment1 == SDI_5){
 	   assign_source = SDI34;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO5;
	   }
 	else if (assignment1 == SDI_6){
 	   assign_source = SDI34;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO6;
	   }
 	else if (assignment1 == SDI_7){
 	   assign_source = SDI34;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO7;
	   }
	else if (assignment1 == SDI_8){
 	   assign_source = SDI34;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO8;
	   }
	}
 
 
 if (input_number == NO2){
 	*(line2 + Audio_Offset + 1) = NO2;
	if (assignment2 == AES75_1){
 	   assign_source = AES75;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment2 == AES75_2){
 	   assign_source = AES75;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment2 == AES75_3){
 	   assign_source = AES75;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
	else if (assignment2 == AES75_4){
 	   assign_source = AES75;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment2 == AES110_1){
 	   assign_source = AES110;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment2 == AES110_2){
 	   assign_source = AES110;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
	else if (assignment2 == AES110_3){
 	   assign_source = AES110;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment2 == AES110_4){
 	   assign_source = AES110;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment2 == ANALOG_1){
 	   assign_source = ANALOG;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment2 == ANALOG_2){
 	   assign_source = ANALOG;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment2 == ANALOG_3){
 	   assign_source = ANALOG;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment2 == ANALOG_4){
 	   assign_source = ANALOG;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment2 == SDI_1){
 	   assign_source = SDI12;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
	else if (assignment2 == SDI_2){
 	   assign_source = SDI12;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment2 == SDI_3){
 	   assign_source = SDI12;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment2 == SDI_4){
 	   assign_source = SDI12;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment2 == SDI_5){
 	   assign_source = SDI34;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO5;
	   }
 	else if (assignment2 == SDI_6){
 	   assign_source = SDI34;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO6;
	   }
 	else if (assignment2 == SDI_7){
 	   assign_source = SDI34;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO7;
	   }
	else if (assignment2 == SDI_8){
 	   assign_source = SDI34;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO8;
	   }
	}
  if (input_number == NO3){
 	*(line2 + Audio_Offset + 1) = NO3;
	if (assignment3 == AES75_1){
 	   assign_source = AES75;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment3 == AES75_2){
 	   assign_source = AES75;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment3 == AES75_3){
 	   assign_source = AES75;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
	else if (assignment3 == AES75_4){
 	   assign_source = AES75;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment3 == AES110_1){
 	   assign_source = AES110;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment3 == AES110_2){
 	   assign_source = AES110;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
	else if (assignment3 == AES110_3){
 	   assign_source = AES110;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment3 == AES110_4){
 	   assign_source = AES110;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
    else if (assignment3 == ANALOG_1){
 	   assign_source = ANALOG;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment3 == ANALOG_2){
 	   assign_source = ANALOG;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment3 == ANALOG_3){
 	   assign_source = ANALOG;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment3 == ANALOG_4){
 	   assign_source = ANALOG;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment3 == SDI_1){
 	   assign_source = SDI12;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
	else if (assignment3 == SDI_2){
 	   assign_source = SDI12;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment3 == SDI_3){
 	   assign_source = SDI12;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment3 == SDI_4){
 	   assign_source = SDI12;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment3 == SDI_5){
 	   assign_source = SDI34;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO5;
	   }
 	else if (assignment3 == SDI_6){
 	   assign_source = SDI34;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO6;
	   }
 	else if (assignment3 == SDI_7){
 	   assign_source = SDI34;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO7;
	   }
	else if (assignment3 == SDI_8){
 	   assign_source = SDI34;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO8;
	   }
	}
	
  if (input_number == NO4){
 	*(line2 + Audio_Offset + 1) = NO4;
	if (assignment4 == AES75_1){
 	   assign_source = AES75;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment4 == AES75_2){
 	   assign_source = AES75;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment4 == AES75_3){
 	   assign_source = AES75;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
	else if (assignment4 == AES75_4){
 	   assign_source = AES75;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = SPACE;
	   *(line2 + Audio_Offset + 4) = NO7;
	   *(line2 + Audio_Offset + 5) = NO5;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment4 == AES110_1){
 	   assign_source = AES110;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment4 == AES110_2){
 	   assign_source = AES110;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
	else if (assignment4 == AES110_3){
 	   assign_source = AES110;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment4 == AES110_4){
 	   assign_source = AES110;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = NO1;
	   *(line2 + Audio_Offset + 4) = NO1;
	   *(line2 + Audio_Offset + 5) = NO0;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
    else if (assignment4 == ANALOG_1){
 	   assign_source = ANALOG;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
 	else if (assignment4 == ANALOG_2){
 	   assign_source = ANALOG;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment4 == ANALOG_3){
 	   assign_source = ANALOG;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment4 == ANALOG_4){
 	   assign_source = ANALOG;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chA;
	   *(line2 + Audio_Offset + 4) = chN;
	   *(line2 + Audio_Offset + 5) = chL;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
 	else if (assignment4 == SDI_1){
 	   assign_source = SDI12;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO1;
	   }
	else if (assignment4 == SDI_2){
 	   assign_source = SDI12;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO2;
	   }
 	else if (assignment4 == SDI_3){
 	   assign_source = SDI12;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO3;
	   }
 	else if (assignment4 == SDI_4){
 	   assign_source = SDI12;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO4;
	   }
	else if (assignment4 == SDI_5){
 	   assign_source = SDI34;
	   assign_input = NO1;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO5;
	   }
 	else if (assignment4 == SDI_6){
 	   assign_source = SDI34;
	   assign_input = NO2;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO6;
	   }
 	else if (assignment4 == SDI_7){
 	   assign_source = SDI34;
	   assign_input = NO3;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO7;
	   }
	else if (assignment4 == SDI_8){
 	   assign_source = SDI34;
	   assign_input = NO4;
	   *(line2 + Audio_Offset + 3) = chS;
	   *(line2 + Audio_Offset + 4) = chD;
	   *(line2 + Audio_Offset + 5) = chI;
 	   *(line2 + Audio_Offset + 6) = DASH;
	   *(line2 + Audio_Offset + 7) = NO8;
	   }
	}
}
/*************************************************************/
void PROCESS_ASSIGNMENT_SOURCES(void)
{
 if (assign == ASSIGN1_SCREEN){
 	*(AssignSetup + Assign_Offset) = NO1;
 	if (assignment1 == AES75_1){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment1 == AES75_2){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment1 == AES75_3){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
	else if (assignment1 == AES75_4){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment1 == AES110_1){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment1 == AES110_2){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
	else if (assignment1 == AES110_3){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment1 == AES110_4){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment1 == ANALOG_1){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment1 == ANALOG_2){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment1 == ANALOG_3){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment1 == ANALOG_4){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment1 == SDI_1){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
	else if (assignment1 == SDI_2){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment1 == SDI_3){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment1 == SDI_4){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment1 == SDI_5){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO5;
	   }
 	else if (assignment1 == SDI_6){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO6;
	   }
 	else if (assignment1 == SDI_7){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO7;
	   }
	else if (assignment1 == SDI_8){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO8;
	   }
	}
 
 
 else if (assign == ASSIGN2_SCREEN){
 	*(AssignSetup + Assign_Offset) = NO2;
 	if (assignment2 == AES75_1){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment2 == AES75_2){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment2 == AES75_3){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
	else if (assignment2 == AES75_4){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment2 == AES110_1){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment2 == AES110_2){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
	else if (assignment2 == AES110_3){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment2 == AES110_4){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment2 == ANALOG_1){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment2 == ANALOG_2){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment2 == ANALOG_3){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment2 == ANALOG_4){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment2 == SDI_1){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
	else if (assignment2 == SDI_2){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment2 == SDI_3){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment2 == SDI_4){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment2 == SDI_5){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO5;
	   }
 	else if (assignment2 == SDI_6){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO6;
	   }
 	else if (assignment2 == SDI_7){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO7;
	   }
	else if (assignment2 == SDI_8){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO8;
	   }
	} 
 
 else if (assign == ASSIGN3_SCREEN){
 	*(AssignSetup + Assign_Offset) = NO3;
 	if (assignment3 == AES75_1){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment3 == AES75_2){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment3 == AES75_3){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
	else if (assignment3 == AES75_4){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment3 == AES110_1){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment3 == AES110_2){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
	else if (assignment3 == AES110_3){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment3 == AES110_4){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment3 == ANALOG_1){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment3 == ANALOG_2){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment3 == ANALOG_3){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment3 == ANALOG_4){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment3 == SDI_1){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
	else if (assignment3 == SDI_2){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment3 == SDI_3){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment3 == SDI_4){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment3 == SDI_5){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO5;
	   }
 	else if (assignment3 == SDI_6){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO6;
	   }
 	else if (assignment3 == SDI_7){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO7;
	   }
	else if (assignment3 == SDI_8){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO8;
	   }
	}
	
  else if (assign == ASSIGN4_SCREEN){
 	*(AssignSetup + Assign_Offset) = NO4;
 	if (assignment4 == AES75_1){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment4 == AES75_2){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment4 == AES75_3){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
	else if (assignment4 == AES75_4){
 	   *(AssignSetup + Assign_Offset + 2) = SPACE;
   	   *(AssignSetup + Assign_Offset + 3) = NO7;
 	   *(AssignSetup + Assign_Offset + 4) = NO5;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment4 == AES110_1){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment4 == AES110_2){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
	else if (assignment4 == AES110_3){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment4 == AES110_4){
 	   *(AssignSetup + Assign_Offset + 2) = NO1;
   	   *(AssignSetup + Assign_Offset + 3) = NO1;
 	   *(AssignSetup + Assign_Offset + 4) = NO0;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment4 == ANALOG_1){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
 	else if (assignment4 == ANALOG_2){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment4 == ANALOG_3){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment4 == ANALOG_4){
 	   *(AssignSetup + Assign_Offset + 2) = chA;
   	   *(AssignSetup + Assign_Offset + 3) = chN;
 	   *(AssignSetup + Assign_Offset + 4) = chL;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
 	else if (assignment4 == SDI_1){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO1;
	   }
	else if (assignment4 == SDI_2){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO2;
	   }
 	else if (assignment4 == SDI_3){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO3;
	   }
 	else if (assignment4 == SDI_4){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO4;
	   }
	else if (assignment4 == SDI_5){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO5;
	   }
 	else if (assignment4 == SDI_6){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO6;
	   }
 	else if (assignment4 == SDI_7){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO7;
	   }
	else if (assignment4 == SDI_8){
 	   *(AssignSetup + Assign_Offset + 2) = chS;
   	   *(AssignSetup + Assign_Offset + 3) = chD;
 	   *(AssignSetup + Assign_Offset + 4) = chI;
 	   *(AssignSetup + Assign_Offset + 6) = NO8;
	   }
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
			  if (prologic == YES){  //prologic disabled?
			  	 *(information + NoLock_Offset) = SPACE;
			  	 *(information + NoLock_Offset + 1) = SPACE;
			  	 *(information + NoLock_Offset + 2) = SPACE;
			  	 *(information + NoLock_Offset + 3) = chP;
			  	 *(information + NoLock_Offset + 4) = chC;
			  	 *(information + NoLock_Offset + 5) = chM;
			  	 *(information + NoLock_Offset + 6) = SPACE;
			  	 *(information + NoLock_Offset + 7) = SPACE;
			  	 }
				 
			  if (prologic == NO){	//prologic disabled?
			  	 *(information + NoLock_Offset) = chP;
			  	 *(information + NoLock_Offset + 1) = chC;
			  	 *(information + NoLock_Offset + 2) = chM;
			  	 *(information + NoLock_Offset + 3) = SPACE;
			  	 *(information + NoLock_Offset + 4) = F_SLASH;
			  	 *(information + NoLock_Offset + 5) = chP;
			  	 *(information + NoLock_Offset + 6) = chL;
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
void PROCESS_VOICEOVER_SOURCES(void)
{
 if (voiceover == YES)
 	*(VoiceOver + VoiceOver_Offset) = chY;
 else if (voiceover == NO)
 	*(VoiceOver + VoiceOver_Offset) = chN;
}
/*************************************************************/
void UPDATE_DISPLAY(void)
{
	//if (mode == MODE5)
	//   MODE5_INPUT_SOURCES();
	   
	if (screen_display == VOLUME_SCREEN){
	   if (mode != MODE4){
	   	  if (screen_display == VOLUME_SCREEN){
		  	 PROCESS_VOLUME_INFORMATION(volume);
		  	 }
	   	   }
		else{
		  if ((screen_display == VOLUME_SCREEN) && (mute == YES)){
		   PROCESS_EXT_VOLUME_INFORMATION(ext_volume);
		   }
		  else{
		   PROCESS_VOLUME_INFORMATION(volume);
		   }
	    }
	 }
	else if (screen == INFORMATION_SCREEN){
		PROCESS_METADATA_INFORMATION();
		}
	else if (screen == LEFT_MIX_SCREEN){
	   //screen_display = LEFT_MIX_SCREEN;
	   if (preset_index == PRESETA)
	  	 PROCESS_GAIN_SOURCESA();
	   if (preset_index == PRESETB)
	  	 PROCESS_GAIN_SOURCESB();
	   if (preset_index == PRESETC)
	  	 PROCESS_GAIN_SOURCESC();
	   if (preset_index == PRESETD)
	  	 PROCESS_GAIN_SOURCESD();
	   }
	   
	else if (screen == RIGHT_MIX_SCREEN){
	   //screen_display = RIGHT_MIX_SCREEN;
	   if (preset_index == PRESETA)
	  	 PROCESS_GAIN_SOURCESA_R();
	   if (preset_index == PRESETB)
	  	 PROCESS_GAIN_SOURCESB_R();
	   if (preset_index == PRESETC)
	  	 PROCESS_GAIN_SOURCESC_R();
	   if (preset_index == PRESETD)
	  	 PROCESS_GAIN_SOURCESD_R();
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
/*	else if (screen == FAVOURITE_SCREEN){
	   screen_display = FAVOURITE_SCREEN;
	   PROCESS_FAVOURITE_SOURCES();
	   }*/
	else if (screen == ASSIGN_SETUP_SCREEN){
	   screen_display = ASSIGN_SETUP_SCREEN;
	   PROCESS_ASSIGNMENT_SOURCES();
	   }
	else if (screen == PRESET_SCREEN){
	   screen_display = PRESET_SCREEN;
	   PROCESS_PRESET_SOURCES();
	   }
	else if (screen == INPUT_SCREEN){
	   screen_display = INPUT_SCREEN;
	   PROCESS_INPUT_SETUP_SOURCES();
	   }
	else if (screen == SETUP_SCREEN){
	   screen_display = SETUP_SCREEN;
	   PROCESS_SETUP_SOURCES();
	   }
	else if (screen == VOICE_OVER_SCREEN){
	   screen_display = VOICE_OVER_SCREEN;
	   PROCESS_VOICEOVER_SOURCES();
	   }
	else if (screen == SYSTEM_SETUP_SCREEN){
	   screen_display = SYSTEM_SETUP_SCREEN;
	   PROCESS_SYSTEM_SETUP_SOURCES();
	   }
	   
	if (refresh){
 	   if (screen_display != VOLUME_SCREEN){
	   	  if ((screen_display == SOURCE_SCREEN) || (screen == SOURCE_SCREEN)){
		  	 	SIEMENS8_lcd_display(line2);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	input_refresh = YES;
	   			}
		  else if ((screen_display == VOICE_OVER_SCREEN) || (screen == VOICE_OVER_SCREEN)){
		  	 	SIEMENS8_lcd_display(VoiceOver);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else if ((screen_display == PRESET_SCREEN) || (screen == PRESET_SCREEN)){
		  	 	SIEMENS8_lcd_display(presets);
	   	  	 	refresh = NO;					// lcd has been refreshed
	   	  	 	}
		  else if ((screen_display == ASSIGN_SETUP_SCREEN) || (screen == ASSIGN_SETUP_SCREEN)){
		  	 	if (assign != EXIT_ASSIGN_SCREEN){
				   SIEMENS8_lcd_display(AssignSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (assign == EXIT_ASSIGN_SCREEN){
				   SIEMENS8_lcd_display(ExitSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				}
		  else if ((screen_display == SETUP_SCREEN) || (screen == SETUP_SCREEN)){
		  	 	if (setup == SPEAKER_SCREEN){
				   SIEMENS8_lcd_display(speaker_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == REFERENCE_SCREEN){
				   SIEMENS8_lcd_display(ref_input);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == MODE_SCREEN){
				   SIEMENS8_lcd_display(mode_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == OUTPUT4_SCREEN){
				   SIEMENS8_lcd_display(output4_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == DIM_SCREEN){
				   SIEMENS8_lcd_display(dim_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == VOLUME_SETUP_SCREEN){
				   SIEMENS8_lcd_display(volume_setup);
				   refresh = NO;
				   }
				if (setup == CALIBRATION_SCREEN){
				   SIEMENS8_lcd_display(cal_setup);
				   refresh = NO;
				   }
				if (setup == DIALNORM_SCREEN){
				   SIEMENS8_lcd_display(dialnorm_setup);
				   refresh = NO;
				   }
				if (setup == MONITOR_SCREEN){
				   SIEMENS8_lcd_display(MonitorOutput);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == OUTPUT_SCREEN){
				   SIEMENS8_lcd_display(output_setup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == FAVOURITE_SCREEN){
				   SIEMENS8_lcd_display(FavSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (setup == EXIT_SYSTEM_SCREEN){
				   SIEMENS8_lcd_display(ExitSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				}
		  else if ((screen_display == SYSTEM_SETUP_SCREEN) || (screen == SYSTEM_SETUP_SCREEN)){
		  	 	if (system_setup == SETUP_SCREEN){
				   SIEMENS8_lcd_display(SysSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
				   }
				if (system_setup == ASSIGN_SETUP_SCREEN){
				   SIEMENS8_lcd_display(AssSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (system_setup == VERSION_SCREEN){
				   SIEMENS8_lcd_display(VerSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (system_setup == INPUT_SCREEN){
				   SIEMENS8_lcd_display(InputSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				if (system_setup == EXIT_SCREEN){
				   SIEMENS8_lcd_display(ExitSetup);
	   	  	 	   refresh = NO;					// lcd has been refreshed
	   	  	 	   }
				}
		  else if ((screen_display == LEFT_MIX_SCREEN) || (screen == LEFT_MIX_SCREEN)){
		  	    SIEMENS8_lcd_display(gain);
	   	  	 	refresh = NO;					// lcd has been refreshed
				user_change = NO;
				}
		  else if ((screen_display == RIGHT_MIX_SCREEN) || (screen == RIGHT_MIX_SCREEN)){
		  	    SIEMENS8_lcd_display(gain);
	   	  	 	refresh = NO;					// lcd has been refreshed
				user_change = NO;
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
		  else if (screen == INPUT_SCREEN){
		  	   if (input_setup != EXIT_INPUT_SCREEN){
			   	  SIEMENS8_lcd_display(InputDis);
	   	  	   	  refresh = NO;					// lcd has been refreshed
				  }
			   else if (input_setup == EXIT_INPUT_SCREEN){
			   	  SIEMENS8_lcd_display(ExitSetup);
	   	  	   	  refresh = NO;					// lcd has been refreshed
				  }	  
	   	  	   }
		  else if (screen == VERSION_SCREEN){
		  	   if (firmware_setup == VERSION_DISPLAY_SCREEN){
			   	  SIEMENS8_lcd_display(VersionDis);
	   	  	   	  refresh = NO;					// lcd has been refreshed
				  }
			   if (firmware_setup == EXIT_VERSION_SCREEN){
			   	  SIEMENS8_lcd_display(ExitSetup);
	   	  	   	  refresh = NO;					// lcd has been refreshed
				  }	  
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
 	if (screen_display == INFORMATION_SCREEN){	
  	   activity_counter = 0;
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
  /*else if (screen_display == REFERENCE_SCREEN){
  	 if (activity_counter == NO_ACTIVITY_THRESHOLD){
	 	screen_display = INFORMATION_SCREEN;
		refresh = YES;
		screen = INFORMATION_SCREEN;
		information_refresh = YES;
		}
	 else
	   activity_counter++;
	   }*/
  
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
  
    // if there is no voiceover activity for threshold time return 0
  	else if (screen_display == VOICE_OVER_SCREEN){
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
	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
  if ((data & PUSHBUTTON_MASK) != 0){
	if (pb_release == NO && pb == NO){
		   pb = YES;	   	  // pb is pressed
		   input_refresh = YES;
		}
	
	else if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN)){
	// press and hold the select button to change preset settings
	    if ((mode == MODE2) && ((data & PRESETA_MASK) != 0)){
			 activity_counter = 0;
			 
			 communication_monitor_counter = 0;
			 
			 if (preset_counter < PRESET_DEBOUNCE)
	   		 	preset_counter++;
			 else{
				screen = LEFT_MIX_SCREEN;
	   			input_refresh = YES;		   // update leds
	   			screen_display = LEFT_MIX_SCREEN;
	   			preset_left_or_right = LEFT;
				gain_index = CHANNEL1;
	   			PROCESS_MIX_SOURCES();
				SIEMENS8_lcd_display(gain);
				information_refresh = YES;
				
				communication_refresh = YES;
				communication_mode = LEFT_MIX_SCREEN;
				
				pushbuttons &= ~PRESETA_MASK;
				if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
			   	  }
				}
			}
	
	// press and hold the select button to change preset settings
	    else if ((mode == MODE4) && ((data & INPUT12_MASK) != 0)){
			 activity_counter = 0;
			 
			 communication_monitor_counter = 0;
			 
			 if (preset_counter < PRESET_DEBOUNCE)
	   		 	preset_counter++;
			 else{
				screen = LEFT_MIX_SCREEN;
	   			input_refresh = YES;		   // update leds
	   			screen_display = LEFT_MIX_SCREEN;
	   			preset_left_or_right = LEFT;
	   			gain_index = CHANNEL1;
	   			PROCESS_MIX_SOURCES();
				SIEMENS8_lcd_display(gain);
				information_refresh = YES;
			  	
				communication_mode = LEFT_MIX_SCREEN;
				communication_refresh = YES;
				
				pushbuttons &= ~PRESETA_MASK;
				pushbuttons &= ~INPUT12_MASK;
				if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  //preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
			   	  }
				}
			}
			
	// press and hold the select button to change preset settings
	    else if ((mode == MODE2) && ((data & PRESETB_MASK) != 0)){
			 activity_counter = 0;
			 
			 communication_monitor_counter = 0;
			 
			 if (preset_counter < PRESET_DEBOUNCE)
	   		 	preset_counter++;
			 else{
				screen = LEFT_MIX_SCREEN;
	   			input_refresh = YES;		   // update leds
	   			screen_display = LEFT_MIX_SCREEN;
	   			preset_left_or_right = LEFT;
	   			gain_index = CHANNEL1;
	   			PROCESS_MIX_SOURCES();
				SIEMENS8_lcd_display(gain);
				information_refresh = YES;
			  	
				communication_refresh = YES;
				communication_mode = LEFT_MIX_SCREEN;
				
				pushbuttons &= ~PRESETB_MASK;
			  	if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETB;
			   	  }
				}
			}
	
	// press and hold the select button to change preset settings
	    else if ((mode == MODE2) && ((data & PRESETC_MASK) != 0)){
			 activity_counter = 0;
			 
			 communication_monitor_counter = 0;
			 
			 if (preset_counter < PRESET_DEBOUNCE)
	   		 	preset_counter++;
			 else{
				screen = LEFT_MIX_SCREEN;
	   			input_refresh = YES;		   // update leds
	   			screen_display = LEFT_MIX_SCREEN;
	   			preset_left_or_right = LEFT;
	   			gain_index = CHANNEL1;
	   			PROCESS_MIX_SOURCES();
				SIEMENS8_lcd_display(gain);
				information_refresh = YES;
			  	
				communication_refresh = YES;
				communication_mode = LEFT_MIX_SCREEN;
				
				pushbuttons &= ~PRESETC_MASK;
			  	if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETC;
			   	  }
				}
			}
	
	// press and hold the select button to change preset settings
	    else if ((mode == MODE2) && ((data & PRESETD_MASK) != 0)){
			 activity_counter = 0;
			 
			 communication_monitor_counter = 0;
			 
			 if (preset_counter < PRESET_DEBOUNCE)
	   		 	preset_counter++;
			 else{
				screen = LEFT_MIX_SCREEN;
	   			input_refresh = YES;		   // update leds
	   			screen_display = LEFT_MIX_SCREEN;
	   			preset_left_or_right = LEFT;
	   			gain_index = CHANNEL1;
	   			PROCESS_MIX_SOURCES();
				SIEMENS8_lcd_display(gain);
				information_refresh = YES;
			  	
				communication_refresh = YES;
				communication_mode = LEFT_MIX_SCREEN;
				
				pushbuttons &= ~PRESETD_MASK;
			  	if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_index = PRESETD;
			   	  }
				}
			}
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
 if (mode == MODE1){
 	if (input_refresh == YES){
 	   switch (screen){
	   case SOURCE_SCREEN:			// different source inputs
		 activity_counter = 0;		//reset the counter for supplementary screens
		 screen_display = SOURCE_SCREEN;	 // display the source screen
		 
		 communication_mode = SOURCE_SCREEN;
		 communication_monitor_counter = 0;
		 
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
			preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			}
		 }
 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			}
		 }
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	   communication_mode = PRESET_SCREEN;
		 	   
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}  */ 	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //information_refresh = YES; // send preset information
		 
 		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		 
		 if ((data & 0x01) != 0){	 // preset D
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   else{
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   else{
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   else{
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }
			   else{
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		    }
		 
		 // SOURCE CHANGES
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			communication_mode = INFORMATION_SCREEN;
		 
		 	if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   }
		 }
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data);
			REFRESH_MIX_OUTPUT_LEDSD_L();
			command1 = mix_channelsD_Ldata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
	
	case SETUP_SCREEN:
		 // if in SETUP the pushbuttons will do nothing
		 break;
	
	case SYSTEM_SETUP_SCREEN:
		 // if in SYSTEM SETUP the pushbuttons will do nothing
		 break;
	
	case ASSIGN_SETUP_SCREEN:
		 // if in ASSIGN SETUP the pushbuttons will do nothing
		 break;
		 
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;

    case INPUT_SCREEN:
		 // if in INPUT the pushbuttons will do nothing
		 break;
		 	
	case FAVOURITE_SCREEN:
		 // if in FAVOURITE the pushbuttons will do nothing
		 break;
				 	 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 //activity_counter = 0;		//reset the counter for supplementary screens
		 if (screen_display == VOLUME_SCREEN){
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
		    }
		 else{
		 	activity_counter = 0;		//reset the counter for supplementary screens
		    communication_monitor_counter = 0;
		    }
			
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   /*else if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		    }
		/* }
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = SOURCE_SCREEN;
		    
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = SOURCE_SCREEN;
		    
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = SOURCE_SCREEN;
		    
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = SOURCE_SCREEN;
		    
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   }
		 }
	  SAVE_INPUT_SOURCE_INFORMATION();
	  }
 	 PORTA = OUTPUT_LEDS(input, 0xFF);
 	 input_refresh = NO;
 	 }
   }
 
 else if (mode == MODE5){
 	  MODE5_TRANSLATE_PUSHBUTTONS(data);
	  }
	   
 else if (mode == MODE2){
  if (input_refresh == YES){
 	switch (screen){
	case SOURCE_SCREEN:			// different source inputs
		 screen_display = SOURCE_SCREEN;	 // display the source screen
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 communication_mode = SOURCE_SCREEN;
		 
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
//			   if ((source == SDI12) || (source == SDI34)){
//			   	  s_input_number = NO2;
//				  }
			}
		 }
 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
//			   if ((source == SDI12) || (source == SDI34)){
//			   	  s_input_number = NO1;
//				  }
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   s_input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			}
		 }
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_index = PRESETD;
			   	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETD;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETC;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETC;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETB;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETB;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
			   	  }
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
 		 communication_monitor_counter = 0;
		 communication_mode = PRESET_SCREEN;
		 
		 if ((data & 0x01) != 0){	// preset D
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x80) == 0){
			   input |=  0x80;	  	 // turn on preset D
			   input &= ~0x29;    	 // turn off input A-C
			   preset = chD;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETD;
			   }
			else{
			   input &= ~0x80;		// turn off preset D
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETD;
			   }
		 }
 		 if ((data & 0x04) != 0){ 	// preset C
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x20) == 0){
			   input |=  0x20;	  	 // turn on preset C
			   input &= ~0x89;    	 // turn off input A,B,D
			   preset = chC;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETC;
			   }
			else{
			   input &= ~0x20;		// turn off preset C
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETC;
			   }
		 }
 		 if ((data & 0x10) != 0){ 	// preset B
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x08) == 0){
			   input |=  0x08;	  	 // turn on preset B
			   input &= ~0xA1;    	 // turn off input A,C,D
			   preset = chB;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETB;
			   }
			else{
			   input &= ~0x08; 		// turn off preset B
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETB;
			   }
		 }
 		 if ((data & 0x80) != 0){ 	// preset A
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x01) == 0){
			   input |=  0x01;	  	 // turn on preset A
			   input &= ~0xA8;    	 // turn off input B-D
			   preset = chA;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETA;
			   }
			else{
			   input &= ~0x01;		// turn off preset A
			   preset = 0;
			   preset_tally = input & PRESET_MASK;
			   preset_index = PRESETA;
			   }
		 }
		 
		 // SOURCE CHANGES
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
//			   if ((source == SDI12) || (source == SDI34)){
//				  s_input_number = NO2;
//				  }
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
//			   if ((source == SDI12) || (source == SDI34)){
//				  s_input_number = NO1;
//				  }
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   s_input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 }
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data);
			REFRESH_MIX_OUTPUT_LEDSD_L();
			command1 = mix_channelsD_Ldata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;

	case SETUP_SCREEN:
		 // if in SETUP the pushbuttons will do nothing
		 break;
	
	case SYSTEM_SETUP_SCREEN:
		 // if in SYSTEM SETUP the pushbuttons will do nothing
		 break;
	
	case ASSIGN_SETUP_SCREEN:
		 // if in ASSIGN SETUP the pushbuttons will do nothing
		 break;
		 
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
	
	case INPUT_SCREEN:
		 // if in INPUT the pushbuttons will do nothing
		 break;
		 
	case FAVOURITE_SCREEN:
		 // if in FAVOURITE the pushbuttons will do nothing
		 break;
			 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 //activity_counter = 0;		//reset the counter for supplementary screens
		 if (screen_display == VOLUME_SCREEN){
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
		 	}							  
		 else{
		 	activity_counter = 0;		//reset the counter for supplementary screens
		    communication_monitor_counter = 0;
		 	}
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		       
			   communication_mode = PRESET_SCREEN;
		 
			   //information_refresh = YES; // send preset information
		 	   
			   /*screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   */
			   
			   information_refresh = YES; // send preset information
		 	   
			   communication_refresh = YES;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETD;
				  
				  /*SAVE_INPUT_SOURCE_INFORMATION();
				  input &= ~0x80;		// turn off preset D
				  
				  preset_index = PRESETD;
				  screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   	  REFRESH_MIX_OUTPUT_LEDSD_L();
			   	  //STORE_MIX_CHANNELS_VALUESD_L(data);*/
				  command1 = mix_channelsD_Ldata;
				  command2 = mix_channelsD_Rdata;
				  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
				  
				  communication_mode = PRESET_SCREEN;
		 
				  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 
			   //information_refresh = YES; // send preset information
		 	   /*
			   screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   */
			   refresh = YES;	   //you must update the screen to acknowledge the change
		   	   information_refresh = YES; // send preset information
		 	   
			   communication_refresh = YES;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETC;
				  
				  /*SAVE_INPUT_SOURCE_INFORMATION();
				  input &= ~0x20;		// turn off preset C
				  
				  preset_index = PRESETC;
				  screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   	  REFRESH_MIX_OUTPUT_LEDSC_L();
			   	  //STORE_MIX_CHANNELS_VALUESC_L(data);*/
				  command1 = mix_channelsC_Ldata;
				  command2 = mix_channelsC_Rdata;
				  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
				  
				  communication_mode = PRESET_SCREEN;
		 
				  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 
			   //information_refresh = YES; // send preset information
		 	   
			   /*screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   */
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   information_refresh = YES; // send preset information
		 	   
			   communication_refresh = YES;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETB;
				  
				  /*SAVE_INPUT_SOURCE_INFORMATION();
				  input &= ~0x08;		// turn off preset B
				  
				  preset_index = PRESETB;
				  screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   	  REFRESH_MIX_OUTPUT_LEDSB_L();
			   	  //STORE_MIX_CHANNELS_VALUESB_L(data);*/
				  command1 = mix_channelsB_Ldata;
				  command2 = mix_channelsB_Rdata;
				  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
				  
				  communication_mode = PRESET_SCREEN;
		 
				  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 			   
			   //information_refresh = YES; // send preset information
		 	   
			   /*screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   */
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   information_refresh = YES; // send preset information
		 	   
			   communication_refresh = YES;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
				  
				  /*SAVE_INPUT_SOURCE_INFORMATION();
				  input &= ~0x01;		// turn off preset A
				  
				  preset_index = PRESETA;
				  screen = MIX_CHANNEL_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = MIX_CHANNEL_SCREEN;	 // display the preset screen
 	   	 	   	  REFRESH_MIX_OUTPUT_LEDSA_L();
			   	  //STORE_MIX_CHANNELS_VALUESA_L(data);*/
				  command1 = mix_channelsA_Ldata;
				  command2 = mix_channelsA_Rdata;
				  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
				  
				  communication_mode = PRESET_SCREEN;
		 
				  }
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = SOURCE_SCREEN;
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
//			   if ((source == SDI12) || (source == SDI34)){
//				  s_input_number = NO2;
//				  }
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_mode = SOURCE_SCREEN;
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
//			   if ((source == SDI12) || (source == SDI34)){
//				  s_input_number = NO1;
//				  }
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   s_input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		    communication_mode = SOURCE_SCREEN;
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 }
	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
		SAVE_INPUT_SOURCE_INFORMATION();
	  }
     PORTA = OUTPUT_LEDS(input, 0xFF);
     input_refresh = NO;
     }
   }
 
 if (mode == MODE4){
 	if (input_refresh == YES){
 	   switch (screen){
	   case SOURCE_SCREEN:			// different source inputs
		 screen_display = SOURCE_SCREEN;	 // display the source screen
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 communication_mode = SOURCE_SCREEN;
			
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			}
		 }
 		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			   	  
			
			if ((input & 0x10) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x04) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x02) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO1;
			}
		 }
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  //preset_selector = LEFT;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }*/
			   /*else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  //preset_selector = LEFT;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  //preset_selector = LEFT;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  //preset_selector = LEFT;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}  */ 	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
 		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		
		 if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  //if (input_number == NO4){
				  	 input &= ~0x80;		// turn off preset D
			   	  	 preset = 0;
			   	  	 preset_tally = input & PRESET_MASK;
					 preset_selector = LEFT_AND_RIGHT_OFF;
					// }
				  //else{
				  	// preset = chD;
			   	  	// preset_tally = input & PRESET_MASK;
				  	// preset_selector = LEFT;
			   	  	// }
			    }			   	
				else{
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }  
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  //if (input_number == NO4){
				  	 input &= ~0x20;		// turn off preset C
			   	  	 preset = 0;
			   	  	 preset_tally = input & PRESET_MASK;
					 preset_selector = LEFT_AND_RIGHT_OFF;
					// }
				  //else{
				  //	 preset = chC;
			   	  //	 preset_tally = input & PRESET_MASK;
				  //	 preset_selector = LEFT;
			   	  //	 }
				  }
			    else{
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  //if (input_number == NO4){
				  	 input &= ~0x08;		// turn off preset B
			   	  	 preset = 0;
			   	  	 preset_tally = input & PRESET_MASK;
					 preset_selector = LEFT_AND_RIGHT_OFF;
					// }
				  //else{
				  //	 preset = chB;
			   	  //	 preset_tally = input & PRESET_MASK;
				  //	 preset_selector = LEFT;
			   	  //	 }
				  }
			    else{
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
			   	  //if (input_number == NO4){
				  	 input &= ~0x01;		// turn off preset A
			   	  	 preset = 0;
			   	  	 preset_tally = input & PRESET_MASK;
					 preset_selector = LEFT_AND_RIGHT_OFF;
					// }
				  //else{
				  //	 preset = chA;
			   	  //	 preset_tally = input & PRESET_MASK;
				  //	 preset_selector = LEFT;
			   	  //	 }
				  }
			    else{
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
		    }
		 
		 // SOURCE CHANGES
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = INFORMATION_SCREEN;   
		 			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change

			communication_mode = INFORMATION_SCREEN;   
		 			 
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x10) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_mode = INFORMATION_SCREEN;   
		 	
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x04) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;   
		 	
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x02) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO1;
			   }
		 }
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data);
			REFRESH_MIX_OUTPUT_LEDSD_L();
			command1 = mix_channelsD_Ldata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
	
	case SETUP_SCREEN:
		 // if in SETUP the pushbuttons will do nothing
		 break;
	
	case SYSTEM_SETUP_SCREEN:
		 // if in SYSTEM SETUP the pushbuttons will do nothing
		 break;
	
	case ASSIGN_SETUP_SCREEN:
		 // if in ASSIGN SETUP the pushbuttons will do nothing
		 break;
		 
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
	
	case INPUT_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
		 
	case FAVOURITE_SCREEN:
		 // if in FAVOURITE the pushbuttons will do nothing
		 break;
	 	 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 //activity_counter = 0;		//reset the counter for supplementary screens
		 if (screen_display == VOLUME_SCREEN){
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			}
		 else{
		 	activity_counter = 0;		//reset the counter for supplementary screens
		    communication_monitor_counter = 0;
			}
		 //activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		   
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x80) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			 	  }
			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_PLUS_RIGHT;
			 	  }
			   else{
			   	  input &= ~0x80;		// turn off preset D
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x20) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x20;		// turn off preset C
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x08) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x08;		// turn off preset B
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   
			   communication_mode = PRESET_SCREEN;
			
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   /*else if (((input & 0x01) != 0) && (preset_selector == LEFT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT;
			   	  }
			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_PLUS_RIGHT;
			   	  }
			   else{
			   	  input &= ~0x01;		// turn off preset A
			   	  preset = 0;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT_AND_RIGHT_OFF;
			   	  }*/
		    }
		/* }
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = SOURCE_SCREEN;
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 }
		 if ((data & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = SOURCE_SCREEN;
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
						
			if ((input & 0x10) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = SOURCE_SCREEN;
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x04) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		    communication_mode = SOURCE_SCREEN;
			
			//input |= 0x01; 	 					 //preset A
			//preset = chA;
			//preset_tally = input & PRESET_MASK;
			//preset_selector = LEFT;
			
			if ((input & 0x02) == 0){
			   input |= 0x16;	 // turn on input 1,2 and 3
			   input &= ~0x40;	 // turn off input 4
			   input_number = NO1;
			   }
		 }
	  SAVE_INPUT_SOURCE_INFORMATION();
	  }
 	 PORTA = OUTPUT_LEDS(input, 0xFF);
 	 input_refresh = NO;
 	 }
   }
 else if (mode == MODE3){
  if (input_refresh == YES){
 	switch (screen){
	case SOURCE_SCREEN:			// different source inputs
		 screen_display = SOURCE_SCREEN;	 // display the source screen
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 communication_mode = SOURCE_SCREEN;
		 
		 // as you enter the screen assume voiceover is activated until deactivated by input 4
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
			
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	refresh = YES;
			activity_counter = 0;
			
			communication_monitor_counter = 0;
		 	communication_mode = VOICE_OVER_SCREEN;
		 
			if (voiceover == YES){
			   input &= ~0x40;	  	// turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	    // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
 		 /*if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			}
		 }*/
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		    }
		/* }
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case VOICE_OVER_SCREEN:			// different source inputs
		 // as you enter the screen assume voiceover is activated until deactivated by input 4
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
			
 		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	refresh = YES;
			activity_counter = 0;
		    
			communication_mode = VOICE_OVER_SCREEN;
		    communication_monitor_counter = 0;
		 
			if (voiceover == YES){
			   input &= ~0x40;	  	// turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	    // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
 		 /*if ((data & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			}
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			}
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			}
		 }*/
 		 
		 // PRESET CHANGES
		 
		 //if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		       
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		 
 		 if ((data & 0x01) != 0){	// preset D
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x80) == 0){
			   input |=  0x80;	  	 // turn on preset D
			   input &= ~0x29;    	 // turn off input A-C
			   preset = chD;
			   preset_tally = input & PRESET_MASK;
			   preset_selector = LEFT_AND_RIGHT;
			   }
		 }
 		 if ((data & 0x04) != 0){ 	// preset C
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x20) == 0){
			   input |=  0x20;	  	 // turn on preset C
			   input &= ~0x89;    	 // turn off input A,B,D
			   preset = chC;
			   preset_tally = input & PRESET_MASK;
			   preset_selector = LEFT_AND_RIGHT;
			   }
		 }
 		 if ((data & 0x10) != 0){ 	// preset B
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x08) == 0){
			   input |=  0x08;	  	 // turn on preset B
			   input &= ~0xA1;    	 // turn off input A,C,D
			   preset = chB;
			   preset_tally = input & PRESET_MASK;
			   preset_selector = LEFT_AND_RIGHT;
			   }
		 }
 		 if ((data & 0x80) != 0){ 	// preset A
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x01) == 0){
			   input |=  0x01;	  	 // turn on preset A
			   input &= ~0xA8;    	 // turn off input B-D
			   preset = chA;
			   preset_tally = input & PRESET_MASK;
			   preset_selector = LEFT_AND_RIGHT;
			   }
		 }
		 
		 // SOURCE CHANGES
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	activity_counter = 0;
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_mode = VOICE_OVER_SCREEN;
		    communication_monitor_counter = 0;
		 
			if (voiceover == YES){
			   input &=  ~0x40;	 // turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |= 0x40;  	 // turn on input 4
			   voiceover = NO;
			   voiceover_tally = 0x40;
			   }
		 }
		 /*if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			   }
		 }*/
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data);
			REFRESH_MIX_OUTPUT_LEDSD_L();
			command1 = mix_channelsD_Ldata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
	
	case SETUP_SCREEN:
		 // if in SETUP the pushbuttons will do nothing
		 break;
	
	case SYSTEM_SETUP_SCREEN:
		 // if in SYSTEM SETUP the pushbuttons will do nothing
		 break;
	
	case ASSIGN_SETUP_SCREEN:
		 // if in ASSIGN SETUP the pushbuttons will do nothing
		 break;
		 
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
	
	case INPUT_SCREEN:
		 // if in INPUT the pushbuttons will do nothing
		 break;
		 
	case FAVOURITE_SCREEN:
		 // if in FAVOURITE the pushbuttons will do nothing
		 break;
		 	 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 refresh = YES;	   //you must update the screen to acknowledge the change
		 //PROCESS_AUDIO_SOURCE(source);
		 input |= 0x06;	 	 		// turn on input 1 and 2
		 if (voiceover == YES)		
		 	input |= 0x40;	  		// turn on input 4
		   
		// if (format > PCM){
		    
			if ((data & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   refresh = YES;
			   activity_counter = 0;
			   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		 	}
		 	if ((data & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_monitor_counter = 0;
		 
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_selector = LEFT_AND_RIGHT;
			   	  }
		    }
		 /*}
		 else{	  // if the format is PCM or NO LOCK, the presets are not applicable
		   	//information_refresh = YES; // send preset information
		 	input &= ~0xA9;    	 // turn off input A-D
			preset = 0;
			preset_tally = input & PRESET_MASK;
			}*/   	  
 		 
		 if ((data & 0x02) != 0){ 	// input 4
 	   	 	screen = VOICE_OVER_SCREEN;	 //next time in go to voiceover screen
		 	screen_display = VOICE_OVER_SCREEN;	 // display the voiceover screen
 	   	 	
			communication_mode = VOICE_OVER_SCREEN;
		 
			if (voiceover == YES){
			   input &= ~0x40;   // turn off input 4
			   voiceover = NO;
			   voiceover_tally = 0;
			   }
			else if (voiceover == NO){
			   input |=  0x40;	 // turn on input 4
			   voiceover = YES;
			   voiceover_tally = 0x40;
			   }
		 }
		 /*if ((data & 0x08) != 0){ 	// input 3
 	   	 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  }
 		 if ((data & 0x20) != 0){ 	// input 2
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x02;	 // turn off input 1
			   input_number = NO2;
			   }
		 }
 		 if ((data & 0x40) != 0){ 	// input 1
		 	screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x04;	 // turn off input 2
			   input_number = NO1;
			   }
		 }*/
		SAVE_INPUT_SOURCE_INFORMATION();
		}
 	PORTA = OUTPUT_LEDS(input, 0xFF);
 	input_refresh = NO;
 	}
  }
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsA_L[CHANNEL8] = mix_channelsA_L[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsA_L[CHANNEL7] = mix_channelsA_L[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsA_L[CHANNEL6] = mix_channelsA_L[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsA_L[CHANNEL5] = mix_channelsA_L[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsA_L[CHANNEL4] = mix_channelsA_L[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsA_L[CHANNEL3] = mix_channelsA_L[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsA_L[CHANNEL2] = mix_channelsA_L[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsA_L[CHANNEL1] = mix_channelsA_L[CHANNEL1] ^ 0x01;
		 	}
		 
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsB_L[CHANNEL8] = mix_channelsB_L[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsB_L[CHANNEL7] = mix_channelsB_L[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsB_L[CHANNEL6] = mix_channelsB_L[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsB_L[CHANNEL5] = mix_channelsB_L[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsB_L[CHANNEL4] = mix_channelsB_L[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsB_L[CHANNEL3] = mix_channelsB_L[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsB_L[CHANNEL2] = mix_channelsB_L[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsB_L[CHANNEL1] = mix_channelsB_L[CHANNEL1] ^ 0x01;
		 	}
		
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsC_L[CHANNEL8] = mix_channelsC_L[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsC_L[CHANNEL7] = mix_channelsC_L[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsC_L[CHANNEL6] = mix_channelsC_L[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsC_L[CHANNEL5] = mix_channelsC_L[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsC_L[CHANNEL4] = mix_channelsC_L[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsC_L[CHANNEL3] = mix_channelsC_L[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsC_L[CHANNEL2] = mix_channelsC_L[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsC_L[CHANNEL1] = mix_channelsC_L[CHANNEL1] ^ 0x01;
		 	}
		
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsD_L[CHANNEL8] = mix_channelsD_L[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsD_L[CHANNEL7] = mix_channelsD_L[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsD_L[CHANNEL6] = mix_channelsD_L[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsD_L[CHANNEL5] = mix_channelsD_L[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsD_L[CHANNEL4] = mix_channelsD_L[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsD_L[CHANNEL3] = mix_channelsD_L[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsD_L[CHANNEL2] = mix_channelsD_L[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsD_L[CHANNEL1] = mix_channelsD_L[CHANNEL1] ^ 0x01;
		 	}
		
		 
} 
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsA_R[CHANNEL8] = mix_channelsA_R[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsA_R[CHANNEL7] = mix_channelsA_R[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsA_R[CHANNEL6] = mix_channelsA_R[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsA_R[CHANNEL5] = mix_channelsA_R[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsA_R[CHANNEL4] = mix_channelsA_R[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsA_R[CHANNEL3] = mix_channelsA_R[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsA_R[CHANNEL2] = mix_channelsA_R[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsA_R[CHANNEL1] = mix_channelsA_R[CHANNEL1] ^ 0x01;
		 	}
		
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsB_R[CHANNEL8] = mix_channelsB_R[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsB_R[CHANNEL7] = mix_channelsB_R[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsB_R[CHANNEL6] = mix_channelsB_R[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsB_R[CHANNEL5] = mix_channelsB_R[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsB_R[CHANNEL4] = mix_channelsB_R[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsB_R[CHANNEL3] = mix_channelsB_R[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsB_R[CHANNEL2] = mix_channelsB_R[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsB_R[CHANNEL1] = mix_channelsB_R[CHANNEL1] ^ 0x01;
		 	}
		
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsC_R[CHANNEL8] = mix_channelsC_R[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsC_R[CHANNEL7] = mix_channelsC_R[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsC_R[CHANNEL6] = mix_channelsC_R[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsC_R[CHANNEL5] = mix_channelsC_R[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsC_R[CHANNEL4] = mix_channelsC_R[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsC_R[CHANNEL3] = mix_channelsC_R[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsC_R[CHANNEL2] = mix_channelsC_R[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsC_R[CHANNEL1] = mix_channelsC_R[CHANNEL1] ^ 0x01;
		 	}
		
		 
}
/**********************************************************************/
void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1)
{
 	 	 if ((data1 & 0x01) != 0){	// ch 8
		 	input = input ^ 0x80;
			mix_channelsD_R[CHANNEL8] = mix_channelsD_R[CHANNEL8] ^ 0x01;
		 	}
 		 if ((data1 & 0x04) != 0){ 	// ch 7
 	   	 	input = input ^ 0x20;
			mix_channelsD_R[CHANNEL7] = mix_channelsD_R[CHANNEL7] ^ 0x01;
		 	}
		 if ((data1 & 0x10) != 0){ 	// ch 6
 	   	 	input = input ^ 0x08;
			mix_channelsD_R[CHANNEL6] = mix_channelsD_R[CHANNEL6] ^ 0x01;
		 	}
		 if ((data1 & 0x80) != 0){ 	// ch 5
 	   	 	input = input ^ 0x01;
			mix_channelsD_R[CHANNEL5] = mix_channelsD_R[CHANNEL5] ^ 0x01;
		 	}
		 if ((data1 & 0x02) != 0){ 	// ch 4
 	   	 	input = input ^ 0x40;
			mix_channelsD_R[CHANNEL4] = mix_channelsD_R[CHANNEL4] ^ 0x01;
		 	}
 		 if ((data1 & 0x08) != 0){ 	// ch 3
 	   	 	input = input ^ 0x10;
			mix_channelsD_R[CHANNEL3] = mix_channelsD_R[CHANNEL3] ^ 0x01;
		 	}
 		 if ((data1 & 0x20) != 0){ 	// ch 2
		 	input = input ^ 0x04;
			mix_channelsD_R[CHANNEL2] = mix_channelsD_R[CHANNEL2] ^ 0x01;
		 	}
 		 if ((data1 & 0x40) != 0){ 	// ch 1
		 	input = input ^ 0x02;
			mix_channelsD_R[CHANNEL1] = mix_channelsD_R[CHANNEL1] ^ 0x01;
		 	}
 
} 
/**********************************************************************/
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask)
{	 
	 data = data & mask;  //isolate bits for changing

 return data;
}

/**************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSA_L(void)
{
 
 		 if (mix_channelsA_L[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsA_L[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsA_L[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsA_L[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsA_L[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsA_L[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsA_L[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsA_L[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsA_Ldata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSB_L(void)
{
 
 		 if (mix_channelsB_L[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsB_L[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsB_L[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsB_L[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsB_L[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsB_L[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsB_L[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsB_L[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsB_Ldata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSC_L(void)
{
 
 		 if (mix_channelsC_L[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsC_L[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsC_L[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsC_L[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsC_L[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsC_L[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsC_L[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsC_L[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsC_Ldata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSD_L(void)
{
 
 		 if (mix_channelsD_L[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsD_L[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsD_L[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsD_L[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsD_L[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsD_L[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsD_L[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsD_L[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsD_Ldata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSA_R(void)
{
 
 		 if (mix_channelsA_R[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsA_R[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsA_R[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsA_R[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsA_R[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsA_R[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsA_R[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsA_R[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsA_Rdata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSB_R(void)
{
 
 		 if (mix_channelsB_R[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsB_R[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsB_R[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsB_R[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsB_R[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsB_R[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsB_R[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsB_R[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsB_Rdata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSC_R(void)
{
 
 		 if (mix_channelsC_R[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsC_R[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsC_R[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsC_R[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsC_R[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsC_R[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsC_R[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsC_R[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
			
		mix_channelsC_Rdata = input;
		 
			
}
/**************************************************************/
void REFRESH_MIX_OUTPUT_LEDSD_R(void)
{
 
 		 if (mix_channelsD_R[CHANNEL8] != NO)	// ch 8
		 	input |= 0x80;
		 else
		 	input &= ~0x80;
		 	
 		 if (mix_channelsD_R[CHANNEL7] != NO)	// ch 7
 	   	 	input |= 0x20;
		 else
		 	input &= ~0x20;
		 	
		 if (mix_channelsD_R[CHANNEL6] != NO)	// ch 6
 	   	 	input |= 0x08;
		 else
		    input &= ~0x08;
			
		 if (mix_channelsD_R[CHANNEL5] != NO)	// ch 5
 	   	 	input |= 0x01;
		 else
		 	input &= ~0x01;
			
		 if (mix_channelsD_R[CHANNEL4] != NO)	// ch 4
 	   	 	input |= 0x40;
		 else
		 	input &= ~0x40;
			
 		 if (mix_channelsD_R[CHANNEL3] != NO)	// ch 3
 	   	 	input |= 0x10;
		 else
		 	input &= ~0x10;
			
 		 if (mix_channelsD_R[CHANNEL2] != NO)	// ch 2
		 	input |= 0x04;
		 else
		    input &= ~0x04;
			
 		 if (mix_channelsD_R[CHANNEL1] != NO)	// ch 1
		 	input |= 0x02;
		 else
		 	input &= ~0x02;
		
		mix_channelsD_Rdata = input;
		 
			
}
/**************************************************************
unsigned char SOURCE_CHANGE(unsigned char input_source)
{
 unsigned char data;
 
 	switch(input_source){
		case 1:
			 data = 0x02;
			 break;
		case 2:
			 data = 0x04;
			 break;
		case 3:
			 data = 0x10;
			 break;
		default:
			 data = 0x40;
			 }
 return data;
}
/**************************************************************
unsigned char SAVE_SOURCE(unsigned char data)
{
 unsigned char input_source;
 
 if ((data & 0x40) != 0)
	input_source = 4;	 // turn on input 4
 else if ((data & 0x10) != 0)
	input_source = 3;	 // turn on input 3
 else if ((data & 0x04) != 0)
	input_source = 2;	 // turn on input 2
 else if ((data & 0x02) != 0)
	input_source = 1;	 // turn on input 1
	
return input_source;
}
/*************************************************************/
void SAVE_INPUT_SOURCE_INFORMATION(void)
{
 if (mode != MODE5){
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
 else 
 	  mode5_input_source = SAVE_MODE5_SOURCE(input);
	  
}
/*************************************************************/
void SAVE_MIX_IN_EEPROM(void)
{
 UART0_disable();
 
 if (preset_index == PRESETA){
  	// Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS, KEY))
		WDR();
		
 	WDR();
	SAVE(mix_channelsA_L, mix_channelsA_R, mix_gainA, mix_gainA_R);
	}
 else if (preset_index == PRESETB){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
  	while (EEPROMwrite(KEY_ADDRESS-1, KEY))
		WDR();
		
	WDR();
	SAVE(mix_channelsB_L, mix_channelsB_R, mix_gainB, mix_gainB_R);
	}
 else if (preset_index == PRESETC){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-2, KEY))
		WDR();
		
 	WDR();
	SAVE(mix_channelsC_L, mix_channelsC_R, mix_gainC, mix_gainC_R);
	}
 else if (preset_index == PRESETD){
    // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
    while (EEPROMwrite(KEY_ADDRESS-3, KEY))
		WDR();
		 
 	WDR();
	SAVE(mix_channelsD_L, mix_channelsD_R, mix_gainD, mix_gainD_R);
	}
	
 UART0_enable();
 
}
/*************************************************************/
void SAVE(unsigned char *data1, unsigned char *data2, unsigned char *data3, unsigned char *data4)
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
 
}
/*************************************************************/
void RECALL_MIX_FROM_EEPROM(void)
{
 unsigned char data, index=1, array_index=0;
 
 data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
    index = 1;
	while (array_index < 8){
	  mix_channelsA_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	
	while (array_index < 8){
	  mix_channelsA_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainA[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	 
	  array_index = 0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainA_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 }
 
 data = EEPROMread(KEY_ADDRESS-1);		// check if valid data has been stored in EEPROM
 array_index=0
 // clear watchdog timer, just in case
 WDR();
 if (data == KEY){
	index = 33;
	while (array_index < 8){
	  mix_channelsB_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
 
    while (array_index < 8){
	  mix_channelsB_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
 
 	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainB[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	  
	  array_index=0;
 	  // clear watchdog timer, just in case
 	  WDR();
	  
	while (array_index < 8){
	  mix_gainB_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
  }
  
  data = EEPROMread(KEY_ADDRESS-2);		// check if valid data has been stored in EEPROM
  array_index=0;
  // clear watchdog timer, just in case
  WDR();
  if (data == KEY){
	index = 65;
	while (array_index < 8){
	  mix_channelsC_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_channelsC_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_gainC[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	  
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_gainC_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
   }
   
   data = EEPROMread(KEY_ADDRESS-3);		// check if valid data has been stored in EEPROM
   array_index=0;
   // clear watchdog timer, just in case
   WDR();
   if (data == KEY){
   	 index = 97;
	 while (array_index < 8){
	  mix_channelsD_L[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	
	while (array_index < 8){
	  mix_channelsD_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	    
	while (array_index < 8){
	  mix_gainD[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	  
	  array_index=0;
	  // clear watchdog timer, just in case
	  WDR();
	    
	while (array_index < 8){
	  mix_gainD_R[array_index] = EEPROMread(index);
	  index++;
	  array_index++;
	  }
	}
}
/*************************************************************/
void SAVE_MODE_IN_EEPROM(void)
{
 UART0_disable();
 
 // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(MODE_ADDRESS, mode);
	WDR();
	SAVE_DATA(OUTPUT_ADDRESS, output);
	WDR();
	SAVE_DATA(DIM_ADDRESS, dim_level);
	WDR();
	SAVE_DATA(SPEAKER_ADDRESS, speaker);
	WDR();
	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	WDR();
	SAVE_DATA(REFERENCE_ADDRESS, reference);
	WDR();
	SAVE_DATA(CALIBRATION_ADDRESS, cal_level);
	WDR();
	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_settings);
	WDR();
	SAVE_DATA(VOLUME_SETUP_ADDRESS, volume_setup_level);
	WDR();
		
 UART0_enable();
 
}
/*************************************************************/
void SAVE_ASSIGN_IN_EEPROM(void)
{
 
 // Store key information, if startup does not read 0xAA at address 200 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ASSIGN_ADDRESS, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(ASSIGN1_ADDRESS, assignment1);
	WDR();
	SAVE_DATA(ASSIGN2_ADDRESS, assignment2);
	WDR();
	SAVE_DATA(ASSIGN3_ADDRESS, assignment3);
	WDR();
	SAVE_DATA(ASSIGN4_ADDRESS, assignment4);
	WDR();
	
}
/*************************************************************/
void RECALL_ASSIGN_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ASSIGN_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	assignment1 = EEPROMread(ASSIGN1_ADDRESS);
	WDR();
	assignment2 = EEPROMread(ASSIGN2_ADDRESS);
	WDR();
	assignment3 = EEPROMread(ASSIGN3_ADDRESS);
	WDR();
	assignment4 = EEPROMread(ASSIGN4_ADDRESS);
	WDR();
	}
}
/*************************************************************/
void RECALL_MODE_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	mode = EEPROMread(MODE_ADDRESS);
	WDR();
	output = EEPROMread(OUTPUT_ADDRESS);
	WDR();
	dim_level = EEPROMread(DIM_ADDRESS);
	WDR();
	speaker = EEPROMread(SPEAKER_ADDRESS);
	WDR();
	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	WDR();
	reference = EEPROMread(REFERENCE_ADDRESS);
	WDR();
	cal_level = EEPROMread(CALIBRATION_ADDRESS);
	WDR();
	dialnorm_settings = EEPROMread(DIALNORM_ADDRESS);
	WDR();
	volume_setup_level = EEPROMread(VOLUME_SETUP_ADDRESS);
	volume = volume_setup_level;
	ext_volume = volume;
	WDR();
	}
}
/*************************************************************/
unsigned char RECALL(unsigned char offset)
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
}
/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
 if (communication_refresh == YES){
 	communication_refresh = NO;
	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	if (communication_mode == VOLUME_SCREEN){
	   uart_byte0_next = VOLUME_COM;	   
	   }	   
	else if (communication_mode == INFORMATION_SCREEN){
	   switch (display){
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
	else if (communication_mode == SOURCE_SCREEN){
		 uart_byte0_next = GENERAL_COM;
         }
	else if (communication_mode == FAVOURITE_SCREEN){
		 uart_byte0_next = FAVOURITE_COM;
		 }
	else if (communication_mode == LEFT_MIX_SCREEN){
		 uart_byte0_next = LEFT_MIX_COM;
		 }
	else if (communication_mode == RIGHT_MIX_SCREEN){
		 uart_byte0_next = RIGHT_MIX_COM;
		 }
	else if (communication_mode == SETUP_SCREEN){
		 uart_byte0_next = SETUP_COM;
		 }
	else{
		 uart_byte0_next = GENERAL_COM;
		 }
	}
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   //uart_received0 = 0;		   //reset uart received flag
	   switch(uart_byte0){
	   	  case VOLUME_COM:		  	// F command transmission
			 if (mode != MODE4){
			   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_source);
				  else
					 UART0_transmit(source);
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			    if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  
				  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 9){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_source);
				  else
					 UART0_transmit(source);
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}   
			   break;
/*		   case 2:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
/*		   case FAVOURITE_COM:	 		   
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chK);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(DialNormEnabled);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(MixLevelEnabled);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DataRateEnabled);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(FrameRateEnabled);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		  /* case 8:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		   case SETUP_COM:	 		   // setup command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chL);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(dim_hundreds);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(dim_tens);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(dim_ones);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chM);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(setup_screen_mode);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(chO);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(output);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(chS);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(speaker);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(chN);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(monitor_output);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chY);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(cal_tens);
				  }
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(cal_ones);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chQ);
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(dialnorm_settings);
				  }
			   else if (uart_tx_data0 == 20){
			      UART0_transmit(chZ);
				  }
			   else if (uart_tx_data0 == 21){
			      UART0_transmit(output4_settings);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
		   case LEFT_MIX_COM:   // J command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chJ);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command1);	  // channel L information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandL1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandL2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandL3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandL4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandL5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandL6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandL7);      // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandL8);      // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	
		   
		   case RIGHT_MIX_COM:   // H command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chH);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command2);	  // channel R information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandR1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandR2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandR3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandR4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandR5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandR6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandR7);  // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandR8);  // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	   
		   default:			 // GENERAL COM
		   	  if (mode != MODE4){ 
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_source);
				  else
					 UART0_transmit(source);
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 9){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 16){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
  				  if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(chV);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(voiceover);	
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  
				  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_source);
				  else
					 UART0_transmit(source);
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 19){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
				  else if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			}
	   }
	}
}
/****************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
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
}
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	//com_counter0 = 0;
	}
}
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
}		
/*************************************************************/
void UART0_receive_buffer(unsigned char data)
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
}

/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
 unsigned char index2=0;
 unsigned char i = 0;
   
 
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	com_counter0 = 0;
	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_POUND0 = YES;
			rx_index_temp0 = 0;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	   if (*(data_buffer + translate_index0) == DOLLAR){
		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
		else{
			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
    	}
	
	else{
		 if (translate_index0 == UART_RECEIVE_BUFFER)
	   	 	translate_index0 = 0;
		else
	   		translate_index0++;
		}
	}
	
	else{
	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  mixlevel1 = rx_buffer[8];
			  frame_rate1 = rx_buffer[10];
			  data_rate1 = rx_buffer[12];
			  mode_select1 = rx_buffer[17];
			  if (rx_buffer[13] == chX){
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
			  if (mode_select1 != mode){
			  	 uart_byte0 = SETUP_COM;
				 }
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
			  if (mixlevel1 != mixlevel){
			  	 mixlevel = mixlevel1;
				 refresh = YES;
			  	 }
			  if (frame_rate1 != frame_rate){
			  	 frame_rate = frame_rate1;
				 refresh = YES;
			  	 }
			  if (data_rate1 != data_rate){
			  	 data_rate = data_rate1;
				 refresh = YES;
			  	 }
			  if (dolbybitstream1 != dolbybitstream){
			  	 dolbybitstream = dolbybitstream1;
				 refresh = YES;
				 }
			  if (dolbysurround1 != dolbysurround){
			  	 dolbysurround = dolbysurround1;
				 refresh = YES;
				 }
			  if (centermix1 != centermix){
			  	 centermix = centermix1;
				 refresh = YES;
				 }
			  if (surroundmix1 != surroundmix){
			  	 surroundmix = surroundmix1;
				 refresh = YES;
				 }
			  if (rfovermodulation1 != rfovermodulation){
			  	 rfovermodulation = rfovermodulation1;
				 refresh = YES;
				 }
			  if (begingain1 != begingain){
			  	 begingain = begingain1;
				 refresh = YES;
				 }
			  if (endgain1 != endgain){
			  	 endgain = endgain1;
				 refresh = YES;
				 }
			  if (roomtype1 != roomtype){
			  	 roomtype = roomtype1;
				 refresh = YES;
				 }
              if (samplerate1 != samplerate){
			  	 samplerate = samplerate1;
				 refresh = YES;
				 }
			  
			  if (bitdepth1 != bitdepth){
			  	 bitdepth = bitdepth1;
				 refresh = YES;
				 }	 	
			  
			  if (copyright1 != copyright){
			  	 copyright = copyright1;
				 refresh = YES;
				 }
				
			  if (originalbitstream1 != originalbitstream){
			  	 originalbitstream = originalbitstream1;
				 refresh = YES;
				 }
				 	 			 
			  while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			  }
	   
	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  reference_lock = rx_buffer[5] - 0x30;
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  
			  while (i < RX_BUFFER){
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
	    
		else{
			 uart_received_POUND0 = NO;
	   		 uart_received_DOLLAR0 = NO;
	   		 uart_sort_data0 = NO;
			 rx_index_temp0 = 0;
	    	 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
		}
		
	  else if (uart_received_POUND0 != YES){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   rx_index_temp0 = 0;
	   }
	}
}
/***************************************************************/
void UART0_com_check(void)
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
} 

/***************************************************************/
void UART1_transmit_counter(void)
{
 if (data_available1 == YES){
 	if (transmit_counter1 != Transmit_Counter)
	   transmit_counter1++;
	else{
	   transmit_counter1 = 0;	   //start the transmit counter
	   com_counter1 = 0;
	   if (uart_byte1 == 0){
	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
	   	  UART1_transmit(sdi_data_out1);
		  uart_byte1 = 1;
		  }
	   
	   else if (uart_byte1 == 1){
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
		  
		  if (sdi_check == 0){
		  	 sdi_check_counter++;
		  	 if (sdi_check_counter == 10){
			 	sdi_check = 1;
				if (analog_available == YES)
				   audio_source_max = ANALOG;
				else
					audio_source_max = AES110;
				uart_byte1 = 3;
				sdi_available = NO;
				if (source > AES110)
				   source = AES75;
				}	
		  	 }
		  }

		}
	}
}
/****************************************************************/
unsigned char UART1_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR1;
		   uart_received1++;
		   //SIEMENS8_lcd_display(com_good);
		   com_counter1 = 0;
		   }
		else{
			dummy = UDR1;
			//SIEMENS8_lcd_display(error);
			UART1_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	//uart_tx_data1++;
	}
}
/****************************************************************/
void UART1_RX_RESET(void)
{
 UCSR1B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR1B |= 0x10;			//enable RXEN
}		
/*************************************************************/
void UART1_translate(unsigned char data1)
{
 if ((data_available1 == NO) && (sdi_check == 0)){
  	if (uart_received1 != 0){
 	   data_available1 = YES;
	   uart_received1 = 0;

   	   if ((data1 & 0xE0) != 0){
		 sdi_check = 1;	 // sdi board is available
 		 audio_source_max = SDI34;
		 sdi_available = YES;
		 }
	   }
    }
 
  else if (uart_received1 != 0){
      data_available1 = YES;
	  uart_received1 = 0;
	  
	  if ((data1 & BIT6) == 0){
	   	 if (HD_SD == SD)
		 	refresh = YES;
		 HD_SD = HD;
		 }
	  else{
	   	 if (HD_SD == HD)
		 	refresh = YES;
		 HD_SD = SD;
		 }
	   
	  if ((data1 & SDI_CARRIER_MASK) == 0){
	   	 if (sdi_carrier_lock == NO)
		 	refresh = YES;
		 sdi_carrier_lock = YES;
		 }
	  else{
	   	 if (sdi_carrier_lock == YES)
		 	refresh = YES;
		 sdi_carrier_lock = NO;
		 }
	   
	  if ((data1 & SDI_AUDIO_MASK) == 0){
	  	 if (sdi_audio_lock == NO)
		 	refresh = YES;
	   	 sdi_audio_lock = YES;
		 }
	  else{
	   	 if (sdi_audio_lock == YES)
		 	refresh = YES;
		 sdi_audio_lock = NO;
	   	 }
   	  }

 else{
 	sdi_data_out2 = 0x70; 
	if (sdi_check != 0){
       if (mode == MODE2){
	      if ((source == SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   
	   	  else if ((source == SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
			 
	   	  else if ((source == SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
			 
		  }
		  
	   else if ((mode == MODE1) && (source == ASSIGNS)){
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
		  
	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
	      if ((source == SET1_SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SET1_SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
			 
		  }
	   else if (mode == MODE5){
	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
		  }
	   else{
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
}
/***************************************************************/
void UART1_com_check(void)
{
 	if (com_counter1 != Communication_Counter)
	   com_counter1++;
	else{
	   com_counter1 = 0;	   //start the com counter
	   data_available1 = YES;
	   //SIEMENS8_lcd_display(no_com0);
	   }
} 
/*************************************************************/
void DATA_initialization(void)
{
 unsigned char i;
 unsigned char data;
 
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
// if (data == KEY){
// 	source = EEPROMread(SOURCE_ADDRESS);
// 	WDR();
//	analog_enabled = EEPROMread(ANALOG_ENABLED_ADDRESS);
//	WDR();
//	aes75_enabled = EEPROMread(AES75_ENABLED_ADDRESS);
//	WDR();
//	aes110_enabled = EEPROMread(AES110_ENABLED_ADDRESS);
//	WDR();
//	sdi12_enabled = EEPROMread(SDI12_ENABLED_ADDRESS);
//	WDR();
//	sdi34_enabled = EEPROMread(SDI34_ENABLED_ADDRESS);
//	WDR();
//	inputs_enabled = EEPROMread(INPUTS_ENABLED_ADDRESS);
//	WDR();
//	}
 //else
//   source = AES75;
 
// ANALOG_CHECK();
		
// if (sdi_available == NO){
//	if (analog_available == YES){
//	  if (source > ANALOG)
//	   source = AES75;
//	   }
//	else if (source > AES110)
//	  source = AES75;
//	}
	  
 i=0;
 while (i<8){
 	   mix_gainA[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainB[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainC[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainD[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainA_R[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainB_R[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainC_R[i] = 61;
	   i++;
	   }
 i=0;
 while (i<8){
 	   mix_gainD_R[i] = 61;
	   i++;
	   }
	   
 command1 = mix_channelsA_Ldata;
 command2 = mix_channelsA_Rdata;
 
 commandL1 = mix_gainA[0];
 commandL2 = mix_gainA[1];
 commandL3 = mix_gainA[2];
 commandL4 = mix_gainA[3];
 commandL5 = mix_gainA[4];
 commandL6 = mix_gainA[5];
 commandL7 = mix_gainA[6];
 commandL8 = mix_gainA[7];

 commandR1 = mix_gainA_R[0];
 commandR2 = mix_gainA_R[1];
 commandR3 = mix_gainA_R[2];
 commandR4 = mix_gainA_R[3];
 commandR5 = mix_gainA_R[4];
 commandR6 = mix_gainA_R[5];
 commandR7 = mix_gainA_R[6];
 commandR8 = mix_gainA_R[7];

/* if (mode == MODE3){
 	setup_screen_mode = MODE3;
	input = 0x07;
	input_number = NO1;
	preset = chA;
	preset_tally = 0x07;
	preset_left_or_right = LEFT;
	preset_index = PRESETA;
	preset_selector = LEFT_AND_RIGHT;
	preset_counter = 0;
	voiceover = NO;
	analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	//source = AES75;
	if (data == KEY){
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
   		source = AES75;
 
    ANALOG_CHECK();
		
    if (sdi_available == NO){
 	   //if (source > AES110)
	   if (analog_available == YES){
	   	  if (source > ANALOG)
	   	  	 source = AES75;
	      }
	   else if (source > AES110)
	   		source = AES75;
	   }

	if (source > audio_source_max)
	   source = AES75;
	
	PROCESS_AUDIO_SOURCE(source);
	prologic = YES;
	audio_source_min = AES75;
	}
 */
 
 if (mode == MODE1){
 	setup_screen_mode = MODE1;
	input = 0x02;
	input_number = NO1;
	voiceover = NO;
    analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	//source = AES75;
	
	if (data == KEY){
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
   	   source = AES75;
 
    ANALOG_CHECK();
		
 	if (sdi_available == NO){
 	   //if (source > AES110)
	   if (analog_available == YES){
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
 
 else if (mode == MODE5){
 	setup_screen_mode = MODE5;
	input = 0x02;
	input_number = NO1;
	voiceover = NO;
    analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	source = SET1_AES75;
	if (data == KEY){
 	   //source = EEPROMread(SOURCE_ADDRESS);
 	   //WDR();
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
    else{
   	  source = SET1_AES75;
      mode5_setup = SET1;
	  }
	  
	ANALOG_CHECK();
	
	if (sdi_available == NO){
 	   if (source < SET1_AES75){
	   	  source = SET1_AES110;
		  mode5_setup = SET1;
		  }
	}
	
	if (source > audio_source_max)
	   source = AES75;
	
	preset = 0;
	preset_tally = 0;
	preset_left_or_right = LEFT;
	preset_index = PRESETA;
	preset_counter = 0;
	prologic = YES;
	audio_source_min = SET1_ANALOG;
	}
	
 else if (mode == MODE2){
 	setup_screen_mode = MODE2;
	input = 0x02;
	input_number = NO1;
	s_input_number = NO1;
	voiceover = NO;
    analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	source = AES75;
    if (data == KEY){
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
   	  source = AES75;
    
	ANALOG_CHECK();
	
	if (sdi_available == NO){
 	   if (analog_available == YES){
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
	audio_source_min = AES75;
	}

 else if (mode == MODE4){
 	setup_screen_mode = MODE4;
	input = 0x16;
	input_number = NO1;
	voiceover = NO;
    analog_input_source = 1;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	source = AES75;
	
	if (data == KEY){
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
      source = AES75;

	ANALOG_CHECK();
	
	if (sdi_available == NO){
 	   if (analog_available == YES){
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
	audio_source_min = AES75;
	PROCESS_EXT_VOLUME_INFORMATION(ext_volume);
	}
	
 SAVE_INPUT_SOURCE_INFORMATION();
 PORTA = OUTPUT_LEDS(input, 0xFF);
		
}
/*************************************************************/
void DATA_re_initialization(void)
{
 unsigned char i;
 unsigned char data;
 
 if (mode == MODE3){
 	setup_screen_mode = MODE3;
	input = 0x07;
	input_number = NO1;
	preset = chA;
	preset_tally = 0x07;
	preset_left_or_right = LEFT;
	preset_index = PRESETA;
	preset_counter = 0;
	voiceover = NO;
	aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	//source = AES75;
	PROCESS_AUDIO_SOURCE(source);
	prologic = YES;
	audio_source_min = AES75;
	if (source > SDI34){
	   source = ASSIGNS;
	   PROCESS_SOURCE_INCREMENT();
	   }
	}
 
 else if (mode == MODE1){
 	setup_screen_mode = MODE1;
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
 
 else if (mode == MODE5){
 	setup_screen_mode = MODE5;
	input = 0x02;
	input_number = NO1;
	voiceover = NO;
    aes75_input_source = 1;
	aes110_input_source = 1;
	sdi12_input_source = 1;
	sdi34_input_source = 1;
	mode5_input_source = 1;
	//source = AES75;
	preset = 0;
	preset_tally = 0;
	preset_left_or_right = LEFT;
	preset_index = PRESETA;
	preset_counter = 0;
	prologic = YES;
	audio_source_min = SET1_ANALOG;
	if (source < SET1_ANALOG){
	   source = SET1_ANALOG;
	   PROCESS_SOURCE_INCREMENT();
	   }
	}
 
 else if (mode == MODE2){
 	setup_screen_mode = MODE2;
	input = 0x02;
	input_number = NO1;
	s_input_number = NO1;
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
	audio_source_min = AES75;
	if (source > SDI34){
	   source = ASSIGNS;
	   PROCESS_SOURCE_INCREMENT();
	   }
	// added october 19, 2006
	if (source < AES75){
	   source = ASSIGNS;
	   PROCESS_SOURCE_INCREMENT();
	   }
	}

 else if (mode == MODE4){
 	setup_screen_mode = MODE4;
	input = 0x16;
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
	audio_source_min = AES75;
	mute = NO;
	refresh = YES;
	volume = mute_level;
    PROCESS_EXT_VOLUME_INFORMATION(ext_volume);
	
	if ((source < AES75) || (source > SDI34)){
	   source = ASSIGNS;
	   PROCESS_SOURCE_INCREMENT();
	   }
	
	}
	
 SAVE_INPUT_SOURCE_INFORMATION();
 PORTA = OUTPUT_LEDS(input, 0xFF);
 PROCESS_PRESET_SOURCES();
 		
}
/*************************************************************/
void RE_INITIALIZATION_MODE4(void)
{
 if (input_number != NO4){
 	input = 0;
	input |= 0x16;
	}
 else{
 	input_number = NO4;
	input = 0;
	input |= 0x40;
	}

 mute = NO;
 volume = mute_level;
 PORTA = OUTPUT_LEDS(input, 0xFF);
}
/*************************************************************/
void ANALOG_CHECK(void)
{
   analog_available = YES;
   if (audio_source_max < ANALOG)
   	  audio_source_max = ANALOG;
//	NOP();
}
/****************** THE END OF THE SUBROUTINES ***************/
/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 
	 SIEMENS8_lcd_display(op_line2);
	 
	 wait_ms(500);					 // opening window delay
	 wait_ms(500);
	 	 
	 RECALL_MODE_FROM_EEPROM();
	 RECALL_ASSIGN_FROM_EEPROM();

	 while(sdi_check == 0){	// check for sdi board availabilty
	 
	 		WDR();
			
			// UART1 COMMUNICATIONS
			
			UART1_transmit_counter();				//this routine co-ordinates transmitting data
			sdi_data_in = UART1_receive();		    //this routine recieves data from the UART
			UART1_translate(sdi_data_in);			// translate data from main board and return that data is valid and allow for tranmission to occur
			UART1_com_check();

			}
	 
	 DATA_initialization();
	 RECALL_MIX_FROM_EEPROM();
	 
	 SIEMENS8_lcd_display(information);
	 PROCESS_VOLUME_INFORMATION(volume);
	 //ANALOG_CHECK();
			  
	 while(1)
	 		{		  //this is the program

		  	WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL SHAFT ENCODERS
				
			SWITCH_ENCODER1();	  			 		// translates the shaft encoder switch #1
			SWITCH_ENCODER2();				 		// translates the shaft encoder switch #2
			SHAFT_ENCODER1();				 		// translates the shaft encoder #1
			SHAFT_ENCODER2();				 		// translates the shaft encoder #2
			
			WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL PUSH BUTTONS
			
			PROCESS_PUSHBUTTONS();			 		// translates the front panel pushbuttons
			TRANSLATE_PUSHBUTTONS(pushbuttons);		//this routine translates the pushbutton information
			
			WDR();
			
			// SIEMENS 8 CHARACTER DISPLAY
			
			LEFT_ENCODER_UPDATE();					//this routine updates the audio input data
			RIGHT_ENCODER_UPDATE();					//this routine updates the volume data
			ACTIVITY_MONITOR();
			UPDATE_DISPLAY();						//this routine updates the display with the current input and volume data
			COMMUNICATION_MONITOR();
			
			WDR();
			
			// UART0 COMMUNICATIONS
			
			UART0_setup();		   					//this routine updates what is to be transmitted to MOTHERBOARD
			UART0_transmit_counter();				//this routine co-ordinates transmitting data
			UART0_translate(uart_rx_buffer0);		// translate data from main board and return that data is valid and allow for tranmission to occur
			
			WDR();
			
			// UART1 COMMUNICATIONS
			
			UART1_transmit_counter();				//this routine co-ordinates transmitting data
			sdi_data_in = UART1_receive();		    //this routine recieves data from the UART
			UART1_translate(sdi_data_in);			// translate data from main board and return that data is valid and allow for tranmission to occur
			UART1_com_check();
						
			//ANALOG_CHECK();
			
			}
}	