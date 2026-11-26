#ifndef __COMMON_H
#define __COMMON_H

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
//#include "AMS8-5.h"
//#include "mode5.h"
//#include "cs84xx.h"
//#include "eeprom.h"
//#include "SIEMENS83.h"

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

#define DOLBY_MODE			 MODE1
#define NORMAL_OPERATION	 MODE2

#define REVISION1			 NO1
#define REVISION2			 NO0
#define REVISION3			 NO0
#define REVISION4			 NO1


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

#define MULTI_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
#define ANALOG_ADDRESS			KEY_ADDRESS_MODE-11
#define AES75_ADDRESS			KEY_ADDRESS_MODE-12
#define AES110_ADDRESS			KEY_ADDRESS_MODE-13
#define SDI12_ADDRESS			KEY_ADDRESS_MODE-14
#define SDI34_ADDRESS			KEY_ADDRESS_MODE-15
#define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16
#define MONITOR_MODE_ADDRESS	KEY_ADDRESS_MODE-17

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

#define MON_51						0
#define STEREO						1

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

#define EXIT_SYSTEM_SCREEN			240
#define VERSION_DISPLAY_SCREEN		241
#define VOLUME_SETUP_SCREEN			242
#define OUTPUT_SCREEN				243
#define SPEAKER_SCREEN				244
#define CALIBRATION_SCREEN			245
#define AES75_DISPLAY_SCREEN		246
#define REFERENCE_SCREEN			247
#define MULTI_SCREEN				248
#define DIALNORM_SCREEN				249
#define OUTPUT4_SCREEN				250
#define MONITOR_MODE_SCREEN			251
#define MONITOR_SCREEN				255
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

#define SWITCH1_DEBOUNCE   		255
#define SWITCH2_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

#define INPUT1				 BIT1
#define INPUT2				 BIT2
#define LEFT_BUTTON			 BIT0
#define RIGHT_BUTTON		 BIT3
#define INPUT3				 BIT4
#define DOLBY				 BIT5
#define INPUT4				 BIT6
#define MULTI_MODE			 BIT7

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
	
#endif
