#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define ASSIGNS						0
#define INTERNAL					0
#define HD							0
#define SD							1

#define NO							0
#define YES							1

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
#define SET4						4

#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255
#define NOT_APPLICABLE				255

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
#define NULL						0x00
#define DASH						0x2D
#define F_SLASH						0x2F
#define PLUS						0x2B
#define OMEGA						0x12

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define LEFT_MIX_SCREEN				11
#define RIGHT_MIX_SCREEN			12
#define VOICE_OVER_SCREEN			13

#define PRESET_MASK			 0xA9

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define SYSTEM_SETUP_SCREEN			100
#define SETUP_SCREEN				101
#define INPUT_SCREEN				102
#define ASSIGN_SETUP_SCREEN			103
#define VERSION_SCREEN				104
#define EXIT_SCREEN					105

#define NO_ACTIVITY_THRESHOLD   10000
#define CHANGE_COMMUNICATION_THRESHOLD   1000

#define Audio_Offset 		 0
#define Preset_Offset		 7

unsigned char SAVE_MODE5_SOURCE(unsigned char data);
unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);

extern unsigned char mode5_input_source;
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
extern unsigned char input_refresh;
extern unsigned int activity_counter;
extern unsigned char communication_mode;
extern unsigned char preset;
extern unsigned char input;
extern unsigned char preset_tally;
extern unsigned char input_number;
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
extern unsigned char s_input_number;
extern unsigned char information_refresh;
extern unsigned char communication_refresh;
extern unsigned char HD_SD;

extern char InputSources[];
extern char presets[];
extern char line2[];

extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);

extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);

extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);

extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);

extern void SAVE_INPUT_SOURCE_INFORMATION(void);
extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
extern void PROCESS_PRESET_SOURCES(void);
extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
		 			
/***************************************************************************/
void MODE5_SOURCE_INCREMENT(void)
{
 preset_tally = 0;				 // no presets
 
 switch(source){
 	 case SET1_ANALOG:
		 if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else if (aes110_enabled == YES){
		 	 source = SET1_AES110;
			 mode5_setup = SET1;
			 }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else{
	        source = SET2_ANALOG;
			mode5_setup = SET2;
			}
		 break;

	  case SET1_AES75:
		 if (aes110_enabled == YES){
		 	source = SET1_AES110;
			mode5_setup = SET1;
			}
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			 }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			 }
		 else{
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  }
		 break;

	 case SET1_AES110:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  }
		 else{
		 	 source = SET2_AES110;
			 mode5_setup = SET2;
			 }
		 break;
		 
	 case SET1_SDI12:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET2_AES75;
			 mode5_setup = SET2;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 break;

	 case SET1_SDI34:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET2_AES75;
			 mode5_setup = SET2;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 break;

     case SET2_ANALOG:
		 if (aes75_enabled == YES){
		 	 source = SET2_AES75;
			 mode5_setup = SET2;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }			  
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else{
	          source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 break;

	  case SET2_AES75:
		 if (aes110_enabled == YES){
		 	 source = SET2_AES110;
			 mode5_setup = SET2;
			 }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET3_AES75;
			  mode5_setup = SET3;
			  }
		 break;

	 case SET2_AES110:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET3_AES75;
			  mode5_setup = SET3;
			  }
		 else{
		 	 source = SET3_AES110;
			 mode5_setup = SET3;
			 }
		 break;
	
	 
	 case SET2_SDI12:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else if (aes110_enabled == YES){
		 	 source = SET3_AES110;
			 mode5_setup = SET3;
			 }
		 else{
		 	  source = SET3_SDI12;
			  mode5_setup = SET2;
			  }
		 break;

	 case SET2_SDI34:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET3_AES75;
			  mode5_setup = SET3;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET3_AES110;
			  mode5_setup = SET3;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 break;

	 case SET3_ANALOG:
		 if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET3_AES110;
			  mode5_setup = SET3;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET3_AES75:
		 if (aes110_enabled == YES){
		 	 source = SET3_AES110;
			 mode5_setup = SET3;
			 }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET1_AES75;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET3_AES110:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else{ 
		 	 source = SET1_AES110;
			 mode5_setup = SET2;
			 }
		 break;
	
	 
	 case SET3_SDI12:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET1_AES110;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET3_SDI34:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else if (aes110_enabled == YES){
		 	  source = SET1_AES110;
			  mode5_setup = SET1;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 break;
		 
	 
	 default:
			NOP();
			}
	}
	/*****************************************************************/
	void MODE5_SOURCE_DECREMENT(void)
	{
	 preset_tally = 0;				 // no presets
  
	 switch(source){
 	 case SET1_ANALOG:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET3_AES110;
			  mode5_setup = SET3;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else{
	          source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 break;

	  case SET1_AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET3_AES110;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET3_AES75;
			  mode5_setup = SET3;
			  }
		 break;

	 case SET1_AES110:
		 if (aes75_enabled == YES){
		 	  source = SET1_AES75;
			  mode5_setup = SET1;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else{
		 	 source = SET3_AES110;
			 mode5_setup = SET3;
			 }
		 break;
		 
	 case SET1_SDI12:
		 if (aes110_enabled == YES){
		 	 source = SET1_AES110;
			 mode5_setup = SET1;
			 }
		 else if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 break;

	 case SET1_SDI34:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET1_AES110;
			  mode5_setup = SET1;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET1_AES75;
			 mode5_setup = SET1;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET3_SDI34;
			  mode5_setup = SET3;
			  }
		 break;

     case SET2_ANALOG:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET1_AES110;
			  mode5_setup = SET1;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET1_AES75;
			  mode5_setup = SET1;
			  }
		 else{
	          source = SET1_ANALOG;
			  mode5_setup = SET1;
			  }
		 break;

	  case SET2_AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET1_AES110;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET1_AES75;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET2_AES110:
		 if (aes75_enabled == YES){
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 else{
		 	 source = SET1_AES110;
			 mode5_setup = SET1;
			 }
		 break;
	
	 
	 case SET2_SDI12:
		 if (aes110_enabled == YES){
		 	 source = SET2_AES110;
			 mode5_setup = SET2;
			 }
		 else if (aes75_enabled == YES){
		 	 source = SET2_AES75;
			 mode5_setup = SET2;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 else{
		 	  source = SET1_SDI12;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET2_SDI34:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET1_SDI34;
			  mode5_setup = SET1;
			  }
		 break;

	 case SET3_ANALOG:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }
		 else if (aes75_enabled == YES){
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET2_ANALOG;
			  mode5_setup = SET2;
			  }
		 break;

	 case SET3_AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET2_AES110;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET2_AES75;
			  mode5_setup = SET2;
			  } 
		 break;

	 case SET3_AES110:
		 if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 else{ 
		 	   source = SET2_AES110;
			   mode5_setup = SET2;
			   }
		 break;
	
	 
	 case SET3_SDI12:
		 if (aes110_enabled == YES){
		 	 source = SET3_AES110;
			 mode5_setup = SET3;
			 }
		 else if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 else{
		 	  source = SET2_SDI12;
			  mode5_setup = SET2;
			  }
		 break;

	 case SET3_SDI34:
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  source = SET3_SDI12;
			  mode5_setup = SET3;
			  }
		 else if (aes110_enabled == YES){
		 	  source = SET3_AES110;
			  mode5_setup = SET3;
			  }
		 else if (aes75_enabled == YES){
		 	 source = SET3_AES75;
			 mode5_setup = SET3;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = SET3_ANALOG;
			  mode5_setup = SET3;
			  }
		 else{
		 	  source = SET2_SDI34;
			  mode5_setup = SET2;
			  }
		 break;
		 
	 
	 default:
			NOP();
			}
	}
/**************************************************************************/
void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
{
 if ((mode5_setup == SET2) || (mode5_setup == SET1)){
 	if (input_refresh == YES){
 	   switch (screen){
	   case SOURCE_SCREEN:			// different source inputs
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_mode = SOURCE_SCREEN;
		 
 		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
			preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
			   //if ((source == SDI12) || (source == SDI34)){
			   //	  s_input_number = NO2;
				  
			}
		 }
 		 
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
			   //if ((source == SDI12) || (source == SDI34)){
			   //	  s_input_number = NO1;
				  
			}
		  }
 		 
		 if ((data1 & 0x20) != 0){ 	// input 2
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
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
 		 
		 if ((data1 & 0x40) != 0){ 	// input 1
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		 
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
		 
		 if (mode5_setup != SET1){
			if ((data1 & 0x01) != 0){	 // preset D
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
		 	}
		 	
			if ((data1 & 0x04) != 0){ 	// preset C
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
		 	}
		 	
			if ((data1 & 0x10) != 0){ 	// preset B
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
		 	}
		 	
			if ((data1 & 0x80) != 0){ 	// preset A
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
		    }
		   }
		   
		 SAVE_INPUT_SOURCE_INFORMATION();
		 PROCESS_AUDIO_SOURCE(source);
		 
		 break;
		 
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //information_refresh = YES; // send preset information
		 
		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		 
 		 if ((data1 & 0x01) != 0){	 // preset D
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
		 	if ((data1 & 0x04) != 0){ 	// preset C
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
		 	if ((data1 & 0x10) != 0){ 	// preset B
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
		 	if ((data1 & 0x80) != 0){ 	// preset A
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
		 
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
			   }
		  PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   s_input_number = NO2;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		    communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
		 SAVE_INPUT_SOURCE_INFORMATION();
	  	 PROCESS_AUDIO_SOURCE(source);
		 
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data1);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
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
		 	 
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data1);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data1);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 activity_counter = 0;		//reset the counter for supplementary screens

		 communication_monitor_counter = 0;
		 		   
		 if (mode5_setup != SET1){
			if ((data1 & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 			   
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		    }
 		  }
		  
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
		    
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
						
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   s_input_number = NO3;
			   }
		  PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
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
		 PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    //screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
	  SAVE_INPUT_SOURCE_INFORMATION();
	  PROCESS_AUDIO_SOURCE(source);
	  }
 	 PORTA = OUTPUT_LEDS(input, 0xFF);
	 input_refresh = NO;
 	 }
   }
  
 else if (mode5_setup == SET1){
  if (input_refresh == YES){
 	switch (screen){
	case SOURCE_SCREEN:			// different source inputs
		 //screen_display = SOURCE_SCREEN;	 // display the source screen
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 
 		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   s_input_number = NO4;
			   //if ((source == SDI12) || (source == SDI34)){
			   //	  s_input_number = NO2;
				//  }
    		}
		 }
 		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
		   	   input_number = NO3;
			   s_input_number = NO3;
			   //if ((source == SDI12) || (source == SDI34)){
			//	  s_input_number = NO1;
			//	  }
			}
		  }
 		 if ((data1 & 0x20) != 0){ 	// input 2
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
 		 if ((data1 & 0x40) != 0){ 	// input 1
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
		    
			if ((data1 & 0x01) != 0){	 // preset D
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
		 	if ((data1 & 0x04) != 0){ 	// preset C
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
		 	if ((data1 & 0x10) != 0){ 	// preset B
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
		 	if ((data1 & 0x80) != 0){ 	// preset A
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
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
			 
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 //information_refresh = YES; // send preset information
		 
		 communication_monitor_counter = 0;
		 communication_mode = PRESET_SCREEN;
		 
 		 if ((data1 & 0x01) != 0){	// preset D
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
 		 if ((data1 & 0x04) != 0){ 	// preset C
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
 		 if ((data1 & 0x10) != 0){ 	// preset B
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
 		 if ((data1 & 0x80) != 0){ 	// preset A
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
		 
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    
			communication_mode = INFORMATION_SCREEN;
		 
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
		   	   input_number = NO4;
			   s_input_number = NO4;
			   //if ((source == SDI12) || (source == SDI34)){
			//	  s_input_number = NO2;
				//  }
			   }
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	
			communication_mode = INFORMATION_SCREEN;
		 
			//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
		   	   input_number = NO3;
			   s_input_number = NO3;
			   //if ((source == SDI12) || (source == SDI34)){
				//  s_input_number = NO1;
				 // }
			   }
		  }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	
			communication_mode = INFORMATION_SCREEN;
		 
			//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   s_input_number = NO2;
			   }
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	
			communication_mode = INFORMATION_SCREEN;
		 
			//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 }
		 SAVE_INPUT_SOURCE_INFORMATION();
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data1);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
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
		 
	case INPUT_SCREEN:
		 // if in INPUT the pushbuttons will do nothing
		 break;
	
	case VERSION_SCREEN:
		 // if in VERSION the pushbuttons will do nothing
		 break;
	
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data1);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data1);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_monitor_counter = 0;
		 
		 //if (format > PCM){
		    
			if ((data1 & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
			   information_refresh = YES; // send preset information
		 	   
			   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETD;
				  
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
		 	if ((data1 & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
			   refresh = YES;	   //you must update the screen to acknowledge the change
		   	   information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_refresh = YES;
			   
			   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETC;
				  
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
		 	if ((data1 & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_refresh = YES;
			   
			   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETB;
				  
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
		 	if ((data1 & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 	   communication_refresh = YES;
			   
			   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
			   	  preset_index = PRESETA;
				  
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
 		 
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			   
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
		   	   input_number = NO4;
			   s_input_number = NO4;			   
			   //if ((source == SDI12) || (source == SDI34)){
				//  s_input_number = NO2;
				 // }
			   }
		 PROCESS_PRESET_SOURCES();
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
		   	   input_number = NO3;
			   s_input_number = NO3;
			   //if ((source == SDI12) || (source == SDI34)){
			//	  s_input_number = NO1;
			//	  }
			   }
		  PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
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
		 PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
		 	preset = 0;
		    input &= ~0xA9;
		    preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 
			if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   s_input_number = NO1;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
		SAVE_INPUT_SOURCE_INFORMATION();
	  }
     PORTA = OUTPUT_LEDS(input, 0xFF);
     input_refresh = NO;
     }
   }
 
 if (mode5_setup == SET3){
 	 	if (input_refresh == YES){
 	   switch (screen){
	   case SOURCE_SCREEN:			// different source inputs
		 activity_counter = 0;		//reset the counter for supplementary screens
		 
		 communication_mode = SOURCE_SCREEN;
		 
 		 if ((data1 & 0x02) != 0){ 	// input 4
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
 		 
		 if ((data1 & 0x08) != 0){ 	// input 3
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
 		 
		 if ((data1 & 0x20) != 0){ 	// input 2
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
 		 
		 if ((data1 & 0x40) != 0){ 	// input 1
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
		    
			if ((data1 & 0x01) != 0){	 // preset D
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
		 	}
		 	
			if ((data1 & 0x04) != 0){ 	// preset C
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
		 	}
		 	
			if ((data1 & 0x10) != 0){ 	// preset B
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
		 	}
		 	
			if ((data1 & 0x80) != 0){ 	// preset A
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
		    }
			
		 SAVE_INPUT_SOURCE_INFORMATION();
		 PROCESS_AUDIO_SOURCE(source);
		 
		 break;
		 
	case PRESET_SCREEN:			// different mix inputs
		 activity_counter = 0;
		 screen_display = PRESET_SCREEN;	 // display the source screen
 		 //information_refresh = YES; // send preset information
		 
		 communication_mode = PRESET_SCREEN;
		 communication_monitor_counter = 0;
		 
 		 if ((data1 & 0x01) != 0){	 // preset D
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
		 	if ((data1 & 0x04) != 0){ 	// preset C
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
		 	if ((data1 & 0x10) != 0){ 	// preset B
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
		 	if ((data1 & 0x80) != 0){ 	// preset A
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
		 
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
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
		 PROCESS_PRESET_SOURCES();
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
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
		  PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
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
		 PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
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
		 PROCESS_PRESET_SOURCES();
		 }
		 SAVE_INPUT_SOURCE_INFORMATION();
	  	 PROCESS_AUDIO_SOURCE(source);
		 
		 break;
	
	case LEFT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = LEFT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_L(data1);
			REFRESH_MIX_OUTPUT_LEDSA_L();
			command1 = mix_channelsA_Ldata;
			}
		 
		 if (preset_index == PRESETB){
		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
			REFRESH_MIX_OUTPUT_LEDSB_L();
			command1 = mix_channelsB_Ldata;
			}
		 
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
			REFRESH_MIX_OUTPUT_LEDSC_L();
			command1 = mix_channelsC_Ldata;
			}
		 
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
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
	
	case RIGHT_MIX_SCREEN:
		 refresh = YES;	   //you must update the screen to acknowledge the change
		 
		 communication_mode = RIGHT_MIX_SCREEN;
		 
		 if (preset_index == PRESETA){
			STORE_MIX_CHANNELS_VALUESA_R(data1);
			REFRESH_MIX_OUTPUT_LEDSA_R();
			command2 = mix_channelsA_Rdata;
			}
		 if (preset_index == PRESETB){
		    STORE_MIX_CHANNELS_VALUESB_R(data1);
			REFRESH_MIX_OUTPUT_LEDSB_R();
			command2 = mix_channelsB_Rdata;
			}
		 if (preset_index == PRESETC){
		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
			REFRESH_MIX_OUTPUT_LEDSC_R();
			command2 = mix_channelsC_Rdata;
			}
		 if (preset_index == PRESETD){
		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
			REFRESH_MIX_OUTPUT_LEDSD_R();
			command2 = mix_channelsD_Rdata;
			}
			
		 user_change = YES;		   // do not show the MIX SETUP window
		 		  
		 break;
		 
	default:			// different source inputs
 		 //refresh = YES;	   //you must update the screen to acknowledge the change
		 PROCESS_AUDIO_SOURCE(source);
		 activity_counter = 0;		//reset the counter for supplementary screens

		 communication_monitor_counter = 0;
		 		   
		 //if (format > PCM){
		    
			if ((data1 & 0x01) != 0){	 // preset D
		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x80) == 0){
			   	  input |=  0x80;	  	 // turn on preset D
			   	  input &= ~0x29;    	 // turn off input A-C
			   	  preset = chD;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x04) != 0){ 	// preset C
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 			   
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x20) == 0){
			   	  input |=  0x20;	  	 // turn on preset C
			   	  input &= ~0x89;    	 // turn off input A,B,D
			   	  preset = chC;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x10) != 0){ 	// preset B
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x08) == 0){
			   	  input |=  0x08;	  	 // turn on preset B
			   	  input &= ~0xA1;    	 // turn off input A,C,D
			   	  preset = chB;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		 	}
		 	if ((data1 & 0x80) != 0){ 	// preset A
 	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
 	   	 	   //information_refresh = YES; // send preset information
		 	   
			   communication_mode = PRESET_SCREEN;
		 
			   refresh = YES;	   //you must update the screen to acknowledge the change
		 	   if ((input & 0x01) == 0){
			   	  input |=  0x01;	  	 // turn on preset A
			   	  input &= ~0xA8;    	 // turn off input B-D
			   	  preset = chA;
			   	  preset_tally = input & PRESET_MASK;
				  preset_selector = LEFT;
			   	  }
		    }
 		 
		 if ((data1 & 0x02) != 0){ 	// input 4
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
		    
			if ((input & 0x40) == 0){
			   input |=  0x40;	 // turn on input 4
			   input &= ~0x16;   // turn off input 1-3
			   input_number = NO4;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
		 if ((data1 & 0x08) != 0){ 	// input 3
 	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
						
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x10) == 0){
			   input |= 0x10;	 // turn on input 3
			   input &= ~0x46;	 // turn off input 1,2 and 4
			   input_number = NO3;
			   }
		  PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x20) != 0){ 	// input 2
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		 	if ((input & 0x04) == 0){
			   input |= 0x04;	 // turn on input 2
			   input &= ~0x52;	 // turn off input 1,3 and 4
			   input_number = NO2;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
 		 if ((data1 & 0x40) != 0){ 	// input 1
		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
		 	
			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
			
			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
		    //screen_display = SOURCE_SCREEN;	 // display the source screen
		 	preset = 0;
		 	input &= ~0xA9;
			preset_tally = 0;  				 // clear presets
			refresh = YES;	   //you must update the screen to acknowledge the change
		    if ((input & 0x02) == 0){
			   input |= 0x02;	 // turn on input 1
			   input &= ~ 0x54;	 // turn off input 2-4
			   input_number = NO1;
			   }
		 PROCESS_PRESET_SOURCES();
		 }
	  SAVE_INPUT_SOURCE_INFORMATION();
	  PROCESS_AUDIO_SOURCE(source);
	  }
 	 PORTA = OUTPUT_LEDS(input, 0xFF);
	 input_refresh = NO;
 	 }
   }
}
/*************************************************************/
void MODE5_PRESET_SOURCES(void)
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

	   
	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
 	   	  *(line2 + Audio_Offset + 0) = chS;
	   	  *(line2 + Audio_Offset + 1) = chE;
	   	  *(line2 + Audio_Offset + 2) = chT;
 	   	  if (mode5_setup == SET1)
	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	   	  if (mode5_setup == SET2)
	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	   	  if (mode5_setup == SET3)
	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	
	   	  *(line2 + Audio_Offset + 4) = SPACE;
	   	  *(line2 + Audio_Offset + 5) = NO7;
	   	  *(line2 + Audio_Offset + 6) = NO5;
 	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	   	  }
	   
	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	   	  if (HD_SD == SD)
		  	 *(line2 + Audio_Offset + 0) = chS;
		  else if (HD_SD == HD)
		     *(line2 + Audio_Offset + 0) = chH;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO2;
		  *(line2 + Audio_Offset + 3) = SPACE;

		  *(line2 + Audio_Offset + 4) = SPACE;
	   	  *(line2 + Audio_Offset + 5) = NO1;
	   	  *(line2 + Audio_Offset + 6) = DASH;
	   	  *(line2 + Audio_Offset + 7) = NO4;
	      }
	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	   	  if (HD_SD == SD)
		  	 *(line2 + Audio_Offset + 0) = chS;
		  else if (HD_SD == HD)
		     *(line2 + Audio_Offset + 0) = chH;
		  *(line2 + Audio_Offset + 1) = NO3;
		  *(line2 + Audio_Offset + 2) = NO4;
		  *(line2 + Audio_Offset + 3) = SPACE;

		  *(line2 + Audio_Offset + 4) = SPACE;
	   	  *(line2 + Audio_Offset + 5) = NO5;
	   	  *(line2 + Audio_Offset + 6) = DASH;
	   	  *(line2 + Audio_Offset + 7) = NO8;
	   	  }

	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
 	   		*(line2 + Audio_Offset + 0) = chS;
	   		*(line2 + Audio_Offset + 1) = chE;
	   		*(line2 + Audio_Offset + 2) = chT;
	   		if (mode5_setup == SET1)
	   		   *(line2 + Audio_Offset + 3) = NO1;
	   		if (mode5_setup == SET2)
	   		   *(line2 + Audio_Offset + 3) = NO2;
	   		if (mode5_setup == SET3)
	   		   *(line2 + Audio_Offset + 3) = NO3;
	
	   		*(line2 + Audio_Offset + 4) = SPACE;
	   		*(line2 + Audio_Offset + 5) = NO1;
	   		*(line2 + Audio_Offset + 6) = NO1;
	   		*(line2 + Audio_Offset + 7) = NO0;
	   		}
	   
	  
//	   else{
//	   	  *(line2 + Audio_Offset + 4) = SPACE;
//	   	  *(line2 + Audio_Offset + 5) = NO1;
//	   	  *(line2 + Audio_Offset + 6) = DASH;
//   	  *(line2 + Audio_Offset + 7) = NO4;
//	      }
		  
	   }
    else if (preset == chA){
 	   
	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	   	  *(line2 + Audio_Offset + 0) = NO7;
		  *(line2 + Audio_Offset + 1) = NO5;
		  *(line2 + Audio_Offset + 2) = OMEGA;
		  *(line2 + Audio_Offset + 3) = SPACE;
		  }
	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	   	  *(line2 + Audio_Offset + 0) = NO1;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO0;
		  *(line2 + Audio_Offset + 3) = OMEGA;
		  }
	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO2;
		  *(line2 + Audio_Offset + 3) = SPACE;
	      }
	   
	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO3;
		  *(line2 + Audio_Offset + 2) = NO4;
		  *(line2 + Audio_Offset + 3) = SPACE;
	   	  }
	   
	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO1;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO1;
	   	  }
	   
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO2;
	   	  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	      *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO1;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO1;
	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	   	  *(line2 + Audio_Offset + 7) = NO2;
	   	  }
	   else if (preset_selector == LEFT_PLUS_RIGHT){
	      *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO1;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO2;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO1;
	   	  *(line2 + Audio_Offset + 6) = PLUS;
	   	  *(line2 + Audio_Offset + 7) = NO2;
	   	  }
	   }
    else if (preset == chB){
 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	   	  *(line2 + Audio_Offset + 0) = NO7;
		  *(line2 + Audio_Offset + 1) = NO5;
		  *(line2 + Audio_Offset + 2) = OMEGA;
		  *(line2 + Audio_Offset + 3) = SPACE;
		  }
	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	   	  *(line2 + Audio_Offset + 0) = NO1;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO0;
		  *(line2 + Audio_Offset + 3) = OMEGA;
		  }
	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO2;
		  *(line2 + Audio_Offset + 3) = SPACE;
	      }
	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO3;
		  *(line2 + Audio_Offset + 2) = NO4;
		  *(line2 + Audio_Offset + 3) = SPACE;
	   	  }
	   
	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO3;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO3;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO4;
	   	  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO3;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  
		  *(line2 + Audio_Offset + 5) = NO3;
	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	   	  *(line2 + Audio_Offset + 7) = NO4;
	   	  }
	   else if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO3;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO4;
	   	  *(presets + Preset_Offset - 0) = SPACE;
		  
		  *(line2 + Audio_Offset + 5) = NO3;
	   	  *(line2 + Audio_Offset + 6) = PLUS;
	   	  *(line2 + Audio_Offset + 7) = NO4;
	   	  }  
	   }
    else if (preset == chC){
 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	   	  *(line2 + Audio_Offset + 0) = NO7;
		  *(line2 + Audio_Offset + 1) = NO5;
		  *(line2 + Audio_Offset + 2) = OMEGA;
		  *(line2 + Audio_Offset + 3) = SPACE;
		  }
	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	   	  *(line2 + Audio_Offset + 0) = NO1;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO0;
		  *(line2 + Audio_Offset + 3) = OMEGA;
		  }
	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO2;
		  *(line2 + Audio_Offset + 3) = SPACE;
	      }
	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO3;
		  *(line2 + Audio_Offset + 2) = NO4;
		  *(line2 + Audio_Offset + 3) = SPACE;
	   	  }
		  
	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO5;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO5;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO6;
	   	  }
	   else if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO5;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO5;
	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	   	  *(line2 + Audio_Offset + 7) = NO6;
	   	  }
		else if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO5;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO6;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO5;
	   	  *(line2 + Audio_Offset + 6) = PLUS;
	   	  *(line2 + Audio_Offset + 7) = NO6;
	   	  }
		}
    else if (preset == chD){
 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	   	  *(line2 + Audio_Offset + 0) = NO7;
		  *(line2 + Audio_Offset + 1) = NO5;
		  *(line2 + Audio_Offset + 2) = OMEGA;
		  *(line2 + Audio_Offset + 3) = SPACE;
		  }
	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	   	  *(line2 + Audio_Offset + 0) = NO1;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO0;
		  *(line2 + Audio_Offset + 3) = OMEGA;
		  }
	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO1;
		  *(line2 + Audio_Offset + 2) = NO2;
		  *(line2 + Audio_Offset + 3) = SPACE;
	      }
	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = NO3;
		  *(line2 + Audio_Offset + 2) = NO4;
		  *(line2 + Audio_Offset + 3) = SPACE;
	   	  }
		  
	   if (preset_selector == LEFT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO7;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO7;
	   	  }
	   if (preset_selector == RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = chC;
	   	  *(presets + Preset_Offset - 2) = chh;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = chC;
	   	  *(line2 + Audio_Offset + 6) = chh;
	   	  *(line2 + Audio_Offset + 7) = NO8;
	   	  }
	   if (preset_selector == LEFT_AND_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO7;
	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO7;
	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	   	  *(line2 + Audio_Offset + 7) = NO8;
	   	  }
		if (preset_selector == LEFT_PLUS_RIGHT){
	   	  *(presets + Preset_Offset - 4) = SPACE;
	   	  *(presets + Preset_Offset - 3) = NO7;
	   	  *(presets + Preset_Offset - 2) = PLUS;
	   	  *(presets + Preset_Offset - 1) = NO8;
	   	  *(presets + Preset_Offset - 0) = SPACE;
	   	  
		  *(line2 + Audio_Offset + 5) = NO7;
	   	  *(line2 + Audio_Offset + 6) = PLUS;
	   	  *(line2 + Audio_Offset + 7) = NO8;
	   	  }
	}
}

/************************************************************/
void MODE5_INPUT_SOURCES(void)
{
// if (source == SET1_AES75){
  if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
 	*(line2 + Audio_Offset + 0) = chS;
	*(line2 + Audio_Offset + 1) = chE;
	*(line2 + Audio_Offset + 2) = chT;
 	if (mode5_setup == SET1)
	   *(line2 + Audio_Offset + 3) = NO1;
	if (mode5_setup == SET2)
	   *(line2 + Audio_Offset + 3) = NO2;
	if (mode5_setup == SET3)
	   *(line2 + Audio_Offset + 3) = NO3;
	
	*(line2 + Audio_Offset + 4) = SPACE;
	*(line2 + Audio_Offset + 5) = NO7;
	*(line2 + Audio_Offset + 6) = NO5;
 	*(line2 + Audio_Offset + 7) = OMEGA;
	}
 
// else if ((source == SET2_AES75) || (source == SET3_AES75)){
//    if (mode5_setup == SET2)
//		*(line2 + Audio_Offset + 0) = NO2;
//	else if (mode5_setup == SET3)
//		*(line2 + Audio_Offset + 0) = NO3;
	
//	*(line2 + Audio_Offset + 1) = NO7;
//	*(line2 + Audio_Offset + 2) = NO5;
// 	*(line2 + Audio_Offset + 3) = OMEGA;
//	}
 
// else if (source == SET1_AES110){
  else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
 	*(line2 + Audio_Offset + 0) = chS;
	*(line2 + Audio_Offset + 1) = chE;
	*(line2 + Audio_Offset + 2) = chT;
	if (mode5_setup == SET1)
	   *(line2 + Audio_Offset + 3) = NO1;
	if (mode5_setup == SET2)
	   *(line2 + Audio_Offset + 3) = NO2;
	if (mode5_setup == SET3)
	   *(line2 + Audio_Offset + 3) = NO3;
	
	*(line2 + Audio_Offset + 4) = SPACE;
	*(line2 + Audio_Offset + 5) = NO1;
	*(line2 + Audio_Offset + 6) = NO1;
	*(line2 + Audio_Offset + 7) = NO0;
	}
 
// else if ((source == SET2_AES110) || (source == SET3_AES110)){
// 	if (mode5_setup == SET2)
//		*(line2 + Audio_Offset + 0) = NO2;
//	else if (mode5_setup == SET3)
//		*(line2 + Audio_Offset + 0) = NO3;
	
//	*(line2 + Audio_Offset + 1) = NO1;
//	*(line2 + Audio_Offset + 2) = NO1;
//	*(line2 + Audio_Offset + 3) = NO0;
//  //*(line2 + Audio_Offset + 3) = OMEGA;
//	}
 
 //else if (source == SET1_ANALOG){
 else if ((source == SET1_ANALOG) || (source == SET2_ANALOG) || (source == SET3_ANALOG)){
 	*(line2 + Audio_Offset + 0) = chS;
	*(line2 + Audio_Offset + 1) = chE;
	*(line2 + Audio_Offset + 2) = chT;
 	if (mode5_setup == SET1)
	   *(line2 + Audio_Offset + 3) = NO1;
	if (mode5_setup == SET2)
	   *(line2 + Audio_Offset + 3) = NO2;
	if (mode5_setup == SET3)
	   *(line2 + Audio_Offset + 3) = NO3;
	
	*(line2 + Audio_Offset + 4) = SPACE;
	*(line2 + Audio_Offset + 5) = chA;
	*(line2 + Audio_Offset + 6) = chL;
 	*(line2 + Audio_Offset + 7) = chG;
	}
	
// else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
// 	if (mode5_setup == SET2)
//		*(line2 + Audio_Offset + 0) = NO2;
//	else if (mode5_setup == SET3)
//		*(line2 + Audio_Offset + 0) = NO3;
	
//	//*(line2 + Audio_Offset + 0) = chA;
//	*(line2 + Audio_Offset + 1) = chA;
//	*(line2 + Audio_Offset + 2) = chL;
// 	*(line2 + Audio_Offset + 3) = chG;
//	}
 
 //else if (source == SET1_SDI12){
 else if ((source == SET1_SDI12) || (source == SET2_SDI12) || (source == SET3_SDI12)){
 	if (HD_SD == SD){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = chE;
	   	  *(line2 + Audio_Offset + 2) = chT;
 	   	  if (mode5_setup == SET1)
	   	  	 *(line2 + Audio_Offset + 3) = NO1;
		  if (mode5_setup == SET2)
	   	  	 *(line2 + Audio_Offset + 3) = NO2;
		  if (mode5_setup == SET3)
	   	  	 *(line2 + Audio_Offset + 3) = NO3;
		  
		  *(line2 + Audio_Offset + 4) = SPACE;
		  *(line2 + Audio_Offset + 5) = chS;
	   	  *(line2 + Audio_Offset + 6) = NO1;
 	   	  *(line2 + Audio_Offset + 7) = NO2;
	   	  }
	else if (HD_SD == HD){
	      *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = chE;
	   	  *(line2 + Audio_Offset + 2) = chT;
 	   	  if (mode5_setup == SET1)
	   	  	 *(line2 + Audio_Offset + 3) = NO1;
		  if (mode5_setup == SET2)
	   	  	 *(line2 + Audio_Offset + 3) = NO2;
		  if (mode5_setup == SET3)
	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	   	  
		  *(line2 + Audio_Offset + 4) = SPACE;
		  *(line2 + Audio_Offset + 5) = chH;
	   	  *(line2 + Audio_Offset + 6) = NO1;
 	   	  *(line2 + Audio_Offset + 7) = NO2;
	   	  }
	}
 
// else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
// 	if ((input & PRESET_MASK) == 0){
//	   if (HD_SD == SD){
//	   	  if (mode5_setup == SET2)
//		  	   *(line2 + Audio_Offset + 0) = NO2;
//		  else if (mode5_setup == SET3)
//		  	   *(line2 + Audio_Offset + 0) = NO3;
	
//		  *(line2 + Audio_Offset + 1) = chS;
//	   	  *(line2 + Audio_Offset + 2) = chD;
//	   	  *(line2 + Audio_Offset + 3) = SPACE;
//	   	  }
//	   else if (HD_SD == HD){
//	      if (mode5_setup == SET2)
//		  	   *(line2 + Audio_Offset + 0) = NO2;
//		  else if (mode5_setup == SET3)
//		  	   *(line2 + Audio_Offset + 0) = NO3;
	
//		  //*(line2 + Audio_Offset + 0) = SPACE;
//	   	  *(line2 + Audio_Offset + 1) = chH;
//	   	  *(line2 + Audio_Offset + 2) = chD;
//	   	  *(line2 + Audio_Offset + 3) = SPACE;
//	   	  }
//	}
//	else{
//	   if (HD_SD == SD){
//		  *(line2 + Audio_Offset + 0) = chS;
//	   	  *(line2 + Audio_Offset + 1) = NO1;
//	   	  *(line2 + Audio_Offset + 2) = DASH;
// 	   	  *(line2 + Audio_Offset + 3) = NO4;
//	   	  }
//	   else if (HD_SD == HD){
//	      *(line2 + Audio_Offset + 0) = chH;
//	   	  *(line2 + Audio_Offset + 1) = NO1;
//	   	  *(line2 + Audio_Offset + 2) = DASH;
// 	   	  *(line2 + Audio_Offset + 3) = NO4;
//	   	  }
//	   }
//	}
 
 //else if (source == SET1_SDI34){
 else if ((source == SET1_SDI34) || (source == SET2_SDI34) || (source == SET3_SDI34)){
 	if (HD_SD == SD){
	   	  *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = chE;
	   	  *(line2 + Audio_Offset + 2) = chT;
 	   	  if (mode5_setup == SET1)
	   	  	 *(line2 + Audio_Offset + 3) = NO1;
		  if (mode5_setup == SET2)
	   	  	 *(line2 + Audio_Offset + 3) = NO2;
		  if (mode5_setup == SET3)
	   	  	 *(line2 + Audio_Offset + 3) = NO3;
		  
		  *(line2 + Audio_Offset + 4) = SPACE;
		  *(line2 + Audio_Offset + 5) = chS;
	   	  *(line2 + Audio_Offset + 6) = NO3;
 	   	  *(line2 + Audio_Offset + 7) = NO4;
	   	  }
	else if (HD_SD == HD){
	      *(line2 + Audio_Offset + 0) = chS;
		  *(line2 + Audio_Offset + 1) = chE;
	   	  *(line2 + Audio_Offset + 2) = chT;
 	   	  if (mode5_setup == SET1)
	   	  	 *(line2 + Audio_Offset + 3) = NO1;
		  if (mode5_setup == SET2)
	   	  	 *(line2 + Audio_Offset + 3) = NO2;
		  if (mode5_setup == SET3)
	   	  	 *(line2 + Audio_Offset + 3) = NO3;
		  
		  *(line2 + Audio_Offset + 4) = SPACE;
		  *(line2 + Audio_Offset + 5) = chH;
	   	  *(line2 + Audio_Offset + 6) = NO3;
 	   	  *(line2 + Audio_Offset + 7) = NO4;
	   	  }
	}
 
// else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
// 	if ((input & PRESET_MASK) == 0){
//	   if (HD_SD == SD){
//	   	  if (mode5_setup == SET2)
//		  	   *(line2 + Audio_Offset + 0) = NO2;
//		  else if (mode5_setup == SET3)
//		  	   *(line2 + Audio_Offset + 0) = NO3;
	
//		  //*(line2 + Audio_Offset + 0) = SPACE;
//	   	  *(line2 + Audio_Offset + 1) = chS;
//	   	  *(line2 + Audio_Offset + 2) = chD;
// 	   	  *(line2 + Audio_Offset + 3) = SPACE;
//	   	  }
//	   else if (HD_SD == HD){
//	      if (mode5_setup == SET2)
//		  	   *(line2 + Audio_Offset + 0) = NO2;
//		  else if (mode5_setup == SET3)
//		  	   *(line2 + Audio_Offset + 0) = NO3;
	
//		  //*(line2 + Audio_Offset + 0) = SPACE;
//	   	  *(line2 + Audio_Offset + 1) = chH;
//	   	  *(line2 + Audio_Offset + 2) = chD;
//	   	  *(line2 + Audio_Offset + 3) = SPACE;
//	   	  }
//	   }
//	else{
//	   if (HD_SD == SD){
//	   	  *(line2 + Audio_Offset + 0) = chS;
//	   	  *(line2 + Audio_Offset + 1) = NO5;
//	   	  *(line2 + Audio_Offset + 2) = DASH;
//	   	  *(line2 + Audio_Offset + 3) = NO8;
//	   	  }
//	   else if (HD_SD == HD){
//	   	  *(line2 + Audio_Offset + 0) = chH;
//	   	  *(line2 + Audio_Offset + 1) = NO5;
//	   	  *(line2 + Audio_Offset + 2) = DASH;
//	   	  *(line2 + Audio_Offset + 3) = NO8;
//	   	  }
//	   }
//	}
}
/*************************************************************/
void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
{
 unsigned char temp;
 
 //switch(audio_source2){
/*	   	case ASSIGNS:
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
			  break;*/
		
		input = preset_tally | MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
			  
		
		//case ANALOG:
		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
		  	 //if (mode5_setup == SET1)
			 //	 	*(line2 + Audio_Offset + 0) = NO1;
			 //else if (mode5_setup == SET2)
			 //	 	*(line2 + Audio_Offset + 0) = NO2;
			 //else if (mode5_setup == SET3)
			 //	 	*(line2 + Audio_Offset + 0) = NO3;
			 
			 //*(line2 + Audio_Offset + 1) = SPACE;
			 //*(line2 + Audio_Offset + 2) = chA;
		  	 //*(line2 + Audio_Offset + 3) = chn;
		  	 //*(line2 + Audio_Offset + 4) = cha;
		  	 //*(line2 + Audio_Offset + 5) = chl;
		  	 //*(line2 + Audio_Offset + 6) = cho;
		  	 //*(line2 + Audio_Offset + 7) = chg;
		  	 //*(line2 + Audio_Offset + 7) = SPACE;
			 
			 *(line2 + Audio_Offset + 0) = chS;
			 *(line2 + Audio_Offset + 1) = chE;
			 *(line2 + Audio_Offset + 2) = chT;
 			 if (mode5_setup == SET1)
	   		 	*(line2 + Audio_Offset + 3) = NO1;
			 if (mode5_setup == SET2)
	   		 	*(line2 + Audio_Offset + 3) = NO2;
			 if (mode5_setup == SET3)
	   		 	*(line2 + Audio_Offset + 3) = NO3;
	
			 *(line2 + Audio_Offset + 4) = SPACE;
			 *(line2 + Audio_Offset + 5) = chA;
			 *(line2 + Audio_Offset + 6) = chN;
 			 *(line2 + Audio_Offset + 7) = chL;
	
			 		  	  
//			  if ((mode != MODE3) && (mode != MODE4))
//			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
			  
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
			  //break;
					  
		//case AES75:
		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
			  //if (mode5_setup == SET1)
			  //	 	*(line2 + Audio_Offset + 0) = NO1;
			  //else if (mode5_setup == SET2)
			  //	 	*(line2 + Audio_Offset + 0) = NO2;
			  //else if (mode5_setup == SET3)
			  //	 	*(line2 + Audio_Offset + 0) = NO3;
			  	 
			  //*(line2 + Audio_Offset + 1) = NO7;
			  //*(line2 + Audio_Offset + 2) = NO5;
			  //*(line2 + Audio_Offset + 3) = OMEGA;
			  //*(line2 + Audio_Offset + 3) = SPACE;
			  
			  *(line2 + Audio_Offset + 0) = chS;
			  *(line2 + Audio_Offset + 1) = chE;
			  *(line2 + Audio_Offset + 2) = chT;
 			  if (mode5_setup == SET1)
	   		  	 *(line2 + Audio_Offset + 3) = NO1;
			  if (mode5_setup == SET2)
	   		  	 *(line2 + Audio_Offset + 3) = NO2;
			  if (mode5_setup == SET3)
	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	
			  *(line2 + Audio_Offset + 4) = SPACE;
			  *(line2 + Audio_Offset + 5) = NO7;
			  *(line2 + Audio_Offset + 6) = NO5;
 			  *(line2 + Audio_Offset + 7) = OMEGA;
	
			  
			  //if (mode5_setup == SET1){
			  //	 *(line2 + Audio_Offset + 0) = NO7;
			  //	 *(line2 + Audio_Offset + 1) = NO5;
			  //	 *(line2 + Audio_Offset + 2) = OMEGA;
			  //	 *(line2 + Audio_Offset + 3) = SPACE;
			  //	 *(line2 + Audio_Offset + 4) = chL;
			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
			  //	 *(line2 + Audio_Offset + 6) = chR;
			  //	 *(line2 + Audio_Offset + 7) = SPACE;
			  //	 }
			  
			   
			  //else{
			  //	 *(line2 + Audio_Offset + 4) = chL;
			  //	 *(line2 + Audio_Offset + 5) = cho;
			  //	 *(line2 + Audio_Offset + 6) = chR;
			  //	 *(line2 + Audio_Offset + 7) = cho;
			//	 }
			  
//			  if ((mode != MODE3) && (mode != MODE4))
//			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
			  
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
			  
			  //break;
			  }
			  
		//case AES110:
		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
		 	  //if (mode5_setup == SET1)
			//	 	*(line2 + Audio_Offset + 0) = NO1;
			 // 	 else if (mode5_setup == SET2)
			//	 	*(line2 + Audio_Offset + 0) = NO2;
			 // 	 else if (mode5_setup == SET3)
			//	 	*(line2 + Audio_Offset + 0) = NO3;
			  
			  //*(line2 + Audio_Offset + 1) = NO1;
			  //*(line2 + Audio_Offset + 2) = NO1;
			  //*(line2 + Audio_Offset + 3) = NO0;
			  //*(line2 + Audio_Offset + 3) = OMEGA;
			  
			  *(line2 + Audio_Offset + 0) = chS;
			  *(line2 + Audio_Offset + 1) = chE;
			  *(line2 + Audio_Offset + 2) = chT;
 			  if (mode5_setup == SET1)
	   		  	 *(line2 + Audio_Offset + 3) = NO1;
			  if (mode5_setup == SET2)
	   		  	 *(line2 + Audio_Offset + 3) = NO2;
			  if (mode5_setup == SET3)
	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	
			  *(line2 + Audio_Offset + 4) = SPACE;
			  *(line2 + Audio_Offset + 5) = NO1;
			  *(line2 + Audio_Offset + 6) = NO1;
 			  *(line2 + Audio_Offset + 7) = NO0;
	
			  
			  //if (mode5_setup == SET1){
			  //	 *(line2 + Audio_Offset + 4) = SPACE;
			  //	 *(line2 + Audio_Offset + 5) = chL;
			  //	 *(line2 + Audio_Offset + 6) = F_SLASH;
			  //	 *(line2 + Audio_Offset + 7) = chR;
			  //	 }
			  			   
			  //else{
			  //	 *(line2 + Audio_Offset + 4) = chL;
			  //	 *(line2 + Audio_Offset + 5) = cho;
			  //	 *(line2 + Audio_Offset + 6) = chR;
			  //	 *(line2 + Audio_Offset + 7) = cho;
			//	 }
			  
			  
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
			  
			  //break;
			  }
		
		//case SDI12:
		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
			  if (HD_SD == SD){
			  	 *(line2 + Audio_Offset + 0) = chS;
			  	 *(line2 + Audio_Offset + 1) = chE;
			  	 *(line2 + Audio_Offset + 2) = chT;
			  	 if (mode5_setup == SET1)
				 	*(line2 + Audio_Offset + 3) = NO1;
			  	 else if (mode5_setup == SET2)
				 	*(line2 + Audio_Offset + 3) = NO2;
			  	 else if (mode5_setup == SET3)
				 	*(line2 + Audio_Offset + 3) = NO3;
				 *(line2 + Audio_Offset + 4) = SPACE;
			  	 *(line2 + Audio_Offset + 5) = chS;
			  	 *(line2 + Audio_Offset + 6) = NO1;
			  	 *(line2 + Audio_Offset + 7) = NO2;
			  	 }
			  else if (HD_SD == HD){
			     *(line2 + Audio_Offset + 0) = chS;
			  	 *(line2 + Audio_Offset + 1) = chE;
			  	 *(line2 + Audio_Offset + 2) = chT;
			  	 if (mode5_setup == SET1)
				 	*(line2 + Audio_Offset + 3) = NO1;
			  	 else if (mode5_setup == SET2)
				 	*(line2 + Audio_Offset + 3) = NO2;
			  	 else if (mode5_setup == SET3)
				 	*(line2 + Audio_Offset + 3) = NO3;
			  	 
				 *(line2 + Audio_Offset + 4) = SPACE;
			  	 *(line2 + Audio_Offset + 5) = chH;
			  	 *(line2 + Audio_Offset + 6) = NO1;
			  	 *(line2 + Audio_Offset + 7) = NO2;
				 }
			  
//			  if ((mode != MODE3) && (mode != MODE4)){
//			  	 input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
//				 }
			  
			  //if (mode == MODE2){
			  //if (mode5_setup == SET1){
			  	 s_input_number = input_number;
				 //if (input_number == NO3)
				 //	s_input_number = NO1;
				 //if (input_number == NO4)
				 //	s_input_number = NO2;
				//}
				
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
			      
			  //break;
			  }
			  
		//default:	//SDI34
		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
			  if (HD_SD == SD){
			  	 *(line2 + Audio_Offset + 0) = chS;
			  	 *(line2 + Audio_Offset + 1) = chE;
			  	 *(line2 + Audio_Offset + 2) = chT;
			  	 if (mode5_setup == SET1)
				 	*(line2 + Audio_Offset + 3) = NO1;
			  	 else if (mode5_setup == SET2)
				 	*(line2 + Audio_Offset + 3) = NO2;
			  	 else if (mode5_setup == SET3)
				 	*(line2 + Audio_Offset + 3) = NO3;
			  	 
			  	 *(line2 + Audio_Offset + 4) = SPACE;
				 *(line2 + Audio_Offset + 5) = chS;
			  	 *(line2 + Audio_Offset + 6) = NO3;
			  	 *(line2 + Audio_Offset + 7) = NO4;
				 }
			  else if (HD_SD == HD){
			  	 *(line2 + Audio_Offset + 0) = chS;
			  	 *(line2 + Audio_Offset + 1) = chE;
			  	 *(line2 + Audio_Offset + 2) = chT;
			  	 if (mode5_setup == SET1)
				 	*(line2 + Audio_Offset + 3) = NO1;
			  	 else if (mode5_setup == SET2)
				 	*(line2 + Audio_Offset + 3) = NO2;
			  	 else if (mode5_setup == SET3)
				 	*(line2 + Audio_Offset + 3) = NO3;
			  	 
			  	 *(line2 + Audio_Offset + 4) = SPACE;
				 *(line2 + Audio_Offset + 5) = chH;
			  	 *(line2 + Audio_Offset + 6) = NO3;
			  	 *(line2 + Audio_Offset + 7) = NO4;
				 }
			  
//			  if ((mode != MODE3) && (mode != MODE4)){
//			  	 input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
//				 }
 			  
			  //if (mode == MODE2){
			  //if (mode5_setup == SET1){
			  	 s_input_number = input_number;
			//	 if (input_number == NO3)
			//	 	s_input_number = NO1;
			//	 if (input_number == NO4)
			//	 	s_input_number = NO2;
			//	}
				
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
		//}
}
/**************************************************************/
unsigned char SAVE_MODE5_SOURCE(unsigned char data)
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
/**************************************************************/
unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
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