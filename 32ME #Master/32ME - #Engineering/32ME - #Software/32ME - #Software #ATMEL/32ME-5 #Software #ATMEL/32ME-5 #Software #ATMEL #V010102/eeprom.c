#include "common.h"
#include "eeprom.h"
//void EEPROM_initialization(void);
//void SAVE_DATA(unsigned char address1, unsigned char data1);
unsigned char READ_BOARD_ISSUE(unsigned char address);

/***************************************************************/
/*	This is the section for the EEPROM subroutines			   */
/***************************************************************/
void EEPROM_initialization(void)
{
 // Reset the EEPROM control and data registers
 EEDR = 0;
 EECR = 0;
}
/*************************************************************/
void SAVE_DATA(unsigned char address1, unsigned char data1)
{
 while (EEPROMwrite(address1, data1))
	WDR();
}
/*************************************************************/
unsigned char READ_BOARD_ISSUE(unsigned char address)
{
 unsigned char result = 0;
 
 if (EEPROMread(0x01) == 0xAA){
 	result = EEPROMread(address);		// check if valid data has been stored in EEPROM
    }
 
 return result;
}

/*************************************************************/
void SAVE_MODE_IN_EEPROM(void)
{
 CLI();
 
 // Store key information, if startup does not read 0xAA at address 230 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
		WDR();
	
	/*WDR();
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
	*/
 SEI();
 
}
/*************************************************************/
void RECALL_MODE_FROM_EEPROM(void)
{
 unsigned char data;
 
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	/*WDR();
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
	*/}
}
/*************************************************************/
unsigned char RECALL2(unsigned char address)
{
 	unsigned char data;
	
	data = EEPROMread(address);
	
	
	// clear watchdog timer, just in case
	WDR();

 	return data;
}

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
/*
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
 
}*/