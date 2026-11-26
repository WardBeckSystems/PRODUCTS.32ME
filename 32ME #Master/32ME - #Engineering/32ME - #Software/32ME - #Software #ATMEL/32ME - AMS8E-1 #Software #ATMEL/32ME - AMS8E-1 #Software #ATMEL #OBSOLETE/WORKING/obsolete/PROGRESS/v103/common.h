#ifndef __COMMON_H
#define __COMMON_H

#include <iom128v.h>
#include <macros.h>
#include <eeprom.h>		//The EEPROM read and write functions
#include "dolby.h"

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/

/* How many different windows minus 1 */

#define NO_OF_WINDOWS		 11
#define RECEIVE_BUFFER		 136
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE6				 6

#define ALTERA_BUFFER		 80
#define UART_RECEIVE_BUFFER	 255
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1
#define UART_RECEIVE_BUFFER1 9
#define UART_RECEIVE_BUFFER1_SIZE UART_RECEIVE_BUFFER1+1
#define UART_TRANSMIT_BUFFER 32
#define RX_BUFFER 			 25
#define RX_BUFFER_SIZE		 RX_BUFFER+1

//#define SPI_BUFFER_CONSTANT	 12
#define SPI_BUFFER_CONSTANT	 3
//#define LOOP_CONSTANT		 1200
//#define LOOP_CONSTANT		 800
#define LOOP_CONSTANT		 400
#define ERROR_COUNTER		 200

/* Constants */

#define BIT_COUNTER  	8
//#define LOCK_COUNTER 	200
#define LOCK_COUNTER 	25
#define YES				1
#define NO 				0
#define LEFT			0
#define RIGHT			1
#define ADD				1
#define DELETE			0

//#define Transmit_Counter	  550
//#define Transmit_Counter	  400
//#define Transmit_Counter	  50
//#define Transmit_Counter	  25
//#define Transmit_Counter	  15
//#define Transmit_Counter	  8
#define Transmit_Counter	  2
#define VOLUME_START_UP		  30
#define VOL_HUND_MAX		  1
#define VOL_TENS_MAX		  10
#define VOL_ONES_MAX		  10
#define CHANNELS			  8

#define FIXED_OUTPUT_GAIN	  61
#define FIXED_DIM_GAIN		  51
#define UNITY_DIM_GAIN		  61

#define OFF					  0
#define ON					  1
#define SPEAKER				  1	
#define LEFT_RIGHT_OUTPUT	  0

#define IN4					  0
#define MON					  1

#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-7
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-8

/* Altera Constants */

#define ALIGNED_DATA0			   chV
#define ALIGNED_DATA1			   NO2
#define ALIGNED_DATA2			   NO0
#define ALIGNED_DATA3			   NO1

#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define RESET_MASK				   0xF0

#define ALTERA_FSYNCH_LOW   PORTC &= ~0x80	 	  
#define ALTERA_FSYNCH_HIGH  PORTC |= 0x80		 
#define ALTERA_CLOCK_LOW    PORTC &= ~0x40	 	  
#define ALTERA_CLOCK_HIGH   PORTC |= 0x40		 
#define ALTERA_WRITE_LOW	PORTC &= ~0x20
#define ALTERA_WRITE_HIGH   PORTC |= 0x20
#define DATA_READ			PINC & 0x10
#define GROUP_SELECT_CNTRL_DATA_MASK 0x08

/* the mask for audio inputs */

#define PCM_MASK				   0x40
#define IEC61937_MASK			   0x20
#define CS8416_AUDIO_TYPE_MASK	   0xF0
#define INPUT1_MASK				   0x01
#define INPUT2_MASK				   0x02
#define INPUT3_MASK				   0x04
#define INPUT4_MASK				   0x08
#define INPUT_MASK_MODE2		   0x0F

/* the mask for the the metadata */

#define BITSTREAM_FORMAT_MASK 	   		 0x70
#define DOLBY_FRAME_RATE_MASK			 0x07
#define PROGRAM_CONFIGURATION_MASK		 0x3F 
#define DOLBY_DATA_RATE_MASK			 0x1F
#define PROGRAM_DD_CONFIGURATION_MASK	 0xE0
#define PROGRAM_LFE_MASK			 	 0x80
#define DIALOGUE_NORMALIZATION_MASK		 0x1F
#define MIX_LEVEL_MASK					 0x3E
#define BITSTREAM_MODE_MASK				 0x70
#define ROOM_TYPE_MASK					 0xC0
#define DC_FILTER_MASK					 0x10
#define LOWPASS_FILTER_MASK				 0x08
#define LFE_LOWPASS_FILTER_MASK			 0x04
#define SURROUND_3db_ATTENUATION_MASK	 0x02
#define SURROUND_90_PHASE_MASK			 0x01
#define ORIGINAL_BITSTREAM_MASK			 0x40
#define COPYRIGHT_MASK					 0x20
#define DESCRIPTION_MASK				 0x7F
#define EXTRA_BITSTREAM1_MASK			 0x80
#define CENTER_MIXLEVEL_MASK			 0x0C
#define SURROUND_MIXLEVEL_MASK			 0x03
#define AUDIO_PRODUCTION_MASK			 0x01
#define RF_OVERMODULATION_MASK			 0x80
#define LT_RT_SURROUND_MIX_MASK			 0x38
#define LT_RT_CENTER_MIX_MASK			 0x07
#define STEREO_DOWNMIX_MASK				 0xC0
#define LO_RO_CENTER_MIX_MASK			 0x07
#define LO_RO_SURROUND_MIX_MASK			 0x38
#define EXTRA_BITSTREAM2_MASK			 0x80
#define DOLBY_SURROUND_EX_MASK			 0x60
#define DOLBY_HEADPHONE_MASK			 0x18
#define AD_CONVERTER_MASK				 0x04
#define DYNAMIC_RANGE_GAIN_EXIST_MASK	 0x02
#define COMPRESSION_GAIN_EXIST_MASK		 0x01
#define DYNAMIC_RANGE_GAIN_MASK			 0xFF
#define COMPRESSION_GAIN_MASK			 0xFF
#define DC_HIGHPASS_FILTER_MASK			 0x10
#define BANDWIDTH_LOWPASS_FILTER_MASK	 0x08
#define SURROUND_3DB_ATTN_MASK			 0x02
#define SURROUND_90_PHASE_SHIFT_MASK	 0x01
#define BEGIN_GAIN_MASK1				 0xFF
#define BEGIN_GAIN_MASK2				 0x03
#define END_GAIN_MASK1					 0xFF
#define END_GAIN_MASK2					 0x03
#define SURROUND_MODE_MASK				 0x40
#define SAMPLERATE_MASK					 0xC0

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

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

#define VOLUME_BAR					0x7F
#define VOLUME_BAR1					0x81
#define VOLUME_BAR2					0x82
#define VOLUME_BAR3					0x83
#define VOLUME_BAR4					0x84
#define VOLUME_BAR5					0x85

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
#define INTERNAL					0

#define ANALOG_CALIBRATION			7

#define FIXED						1
#define VARIABLE					0

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3
#define LOCKED						1

#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255

#define CONFIGURATION				0
#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

#define RMCK5						0x04
#define RMCK6						0x05

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define NOT_AVAILABLE				255

#define ALL_ON						0
#define CH12						1
#define CH34						2
#define CH56						3
#define CH78						1  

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


extern void wait_ms(int time);

#endif
