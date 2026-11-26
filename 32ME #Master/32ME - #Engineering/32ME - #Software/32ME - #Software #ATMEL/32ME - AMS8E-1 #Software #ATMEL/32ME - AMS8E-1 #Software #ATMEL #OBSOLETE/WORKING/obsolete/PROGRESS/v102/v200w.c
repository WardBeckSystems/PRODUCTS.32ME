//Ams8E-1 C1.01 for Issue 2 PCB (2 Group Demux Working)
//April 20, 2006
//128K of Program Flash
//4k of EEPROM and SRAM

#include "common.h"
#include "UARTAt128.h"
#include "SPIAt128.h"
#include "AMS8E1Iss3.h"
#include "cs8416.h"

/*******************************************************************/
/*	These are declarations 		 								   */		   	   				   
/*******************************************************************/

/* variable declarations */
//Ali-Add Start
unsigned char pairSelect = 0;
unsigned char pairSelectP = 0;
unsigned int thirtyTwoGroupSelect = 0;
unsigned char test = 0;
unsigned char ptest = 0;
//Ali-Add End

unsigned char Aformat, Astatus, Astatus_mode2=0, pAstatus_mode2 =0,Adata, lock_status=0, multi_mode_no_lock = NO;
unsigned int lock_counter=0;
unsigned int ref_lock_counter = 0;
unsigned char ref_lock_status = 0;
unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo, pDformat;
unsigned char input = NO1, input_type = AES75, volume;
unsigned char pinput_type = AES75, multi_reset = NO;

/* plo removed for modularization
unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
unsigned char uart_received0 = 0;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
unsigned char uart_tx_data0, uart_rx_data0;
unsigned char tx_send_data0 = 0, rx_index0 = UART_TRANSMIT_BUFFER, rx_index_temp0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE], uart_byte0 = 0, uart_byte0_next = 0;

unsigned char uart_received1 = 0;
unsigned char uart_rx_buffer1[UART_RECEIVE_BUFFER1_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index1 = UART_RECEIVE_BUFFER1, uart_tx_index1 = 0;
unsigned char uart_tx_data1 = 0, uart_rx_data1;
unsigned char tx_send_data1 = 0, rx_index1 = UART_TRANSMIT_BUFFER, rx_index_temp1 = 0;
unsigned char uart_sort_data1 = 0, uart_new_data_sorted1 = 0;
unsigned char uart_received_POUND1 = NO, uart_received_DOLLAR1 = NO;
unsigned char translate_index1 = 0;
unsigned char rx_buffer1[RX_BUFFER_SIZE], uart_byte1 = 0, uart_byte1_next = 0;
*/// plo removed for modularization 

unsigned char mode1 = 0, mode2 = 0, pmode = 0, mode_count = 0, ProgramNumber = NO1;
unsigned char reference = INTERNAL;
unsigned char speaker_mute = NO, volume_level = VOLUME_START_UP;
unsigned char audio_monitor = 0;
unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
unsigned char output1, output2, output3, output4;

unsigned char preset_index = NO_PRESET, current_preset = NO_PRESET, save_preset = NO_PRESET, preset_selector = LEFT_AND_RIGHT_OFF;
unsigned char save_data = NO, setup_mode = NO, setup_temp_mode = MODE1;
unsigned char PLEenable = YES, PLE = YES, pPLEenable = YES;
unsigned char monitor = ON, mode = MODE1, output = VARIABLE;
unsigned char monitorON = 0x10;
unsigned char voiceover = NO, VoiceoverEnable = 0, swap = 0;
unsigned char DimEnable = UNITY_DIM_GAIN, dim = FIXED_OUTPUT_GAIN;
unsigned char bypass4 = 0, bypass3 = 0, bypass2 = 0, bypass1 = 0x10;

unsigned char DialNormEnabled = YES, MixLevelEnabled = YES;
unsigned char DataRateEnabled = YES, FrameRateEnabled = YES;

unsigned char frame_rate, data_rate;

unsigned char room_type;
unsigned char ext_volume_level = VOLUME_START_UP;

unsigned char output4_settings = IN4;
unsigned char multi_mode = NO1, stereo_mode_monitoring = NO;

/* Altera variables */

unsigned char error0 = 1, mode2volume = 0;
unsigned char ALTERA_BUFFER_out[ALTERA_BUFFER], ALTERA_BUFFER_in[ALTERA_BUFFER];
unsigned char altera_aes4_input = 0x03;
unsigned char altera_aes3_input_MSB = 0x00;
unsigned char altera_aes3_input_LSB = 0x02;
unsigned char altera_aes2_input = 0x01;
unsigned char altera_aes1_input = 0x00;
unsigned char altera_audio_input = 0x00;
unsigned char altera_reference_input = RMCK6;
unsigned char demuxselect = 0, demux12select = 0;
unsigned char monitor_output = LEFT_RIGHT_OUTPUT, monitor_select = 0;
unsigned char monitor_individual_channels = NO;

// SPI and Metadata Declarations

unsigned char SPI_data_buffer[RECEIVE_BUFFER];

unsigned char RAW_bitstream_format1 = 1, RAW_bitstream_format = 1; // start in PCM mode originally, if there is no metadata
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
unsigned char RAW_dolby_samplerate, dolby_samplerate;

unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
unsigned char RAW_DD_dialogue_normalization2;
unsigned char RAW_DD_dialogue_normalization3;
unsigned char RAW_DD_dialogue_normalization4;
unsigned char RAW_DD_dialogue_normalization5;
unsigned char RAW_DD_dialogue_normalization6;
unsigned char RAW_DD_dialogue_normalization7;
unsigned char RAW_DD_dialogue_normalization8;

unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
unsigned char RAW_DD_mix_level2, RAW_DD_mix_level3;
unsigned char RAW_DD_mix_level4, RAW_DD_mix_level5;
unsigned char RAW_DD_mix_level6, RAW_DD_mix_level7;
unsigned char RAW_DD_mix_level8;

unsigned char RAW_DD_room_type, RAW_DD_room_type1;
unsigned char RAW_DD_room_type2, RAW_DD_room_type3;
unsigned char RAW_DD_room_type4, RAW_DD_room_type5;
unsigned char RAW_DD_room_type6, RAW_DD_room_type7;
unsigned char RAW_DD_room_type8;

unsigned char RAW_dolby_bitstream_mode8, RAW_dolby_bitstream_mode1;
unsigned char RAW_dolby_bitstream_mode2, RAW_dolby_bitstream_mode3;
unsigned char RAW_dolby_bitstream_mode4, RAW_dolby_bitstream_mode5;
unsigned char RAW_dolby_bitstream_mode6, RAW_dolby_bitstream_mode7;
unsigned char dolby_bitstream_mode;

unsigned char RAW_extra_bitstream_mode2_8, RAW_extra_bitstream_mode2_1;
unsigned char RAW_extra_bitstream_mode2_2, RAW_extra_bitstream_mode2_3;
unsigned char RAW_extra_bitstream_mode2_4, RAW_extra_bitstream_mode2_5;
unsigned char RAW_extra_bitstream_mode2_6, RAW_extra_bitstream_mode2_7;

unsigned char RAW_extra_bitstream_mode1_8, RAW_extra_bitstream_mode1_1;
unsigned char RAW_extra_bitstream_mode1_2, RAW_extra_bitstream_mode1_3;
unsigned char RAW_extra_bitstream_mode1_4, RAW_extra_bitstream_mode1_5;
unsigned char RAW_extra_bitstream_mode1_6, RAW_extra_bitstream_mode1_7;

unsigned char center_mixlevel, RAW_center_mixlevel1;
unsigned char RAW_center_mixlevel2, RAW_center_mixlevel3;
unsigned char RAW_center_mixlevel4, RAW_center_mixlevel5;
unsigned char RAW_center_mixlevel6, RAW_center_mixlevel7;
unsigned char RAW_center_mixlevel8;

unsigned char surround_mixlevel, RAW_surround_mixlevel1;
unsigned char RAW_surround_mixlevel2, RAW_surround_mixlevel3;
unsigned char RAW_surround_mixlevel4, RAW_surround_mixlevel5;
unsigned char RAW_surround_mixlevel6, RAW_surround_mixlevel7;
unsigned char RAW_surround_mixlevel8;

unsigned char dolby_surround_ex, RAW_dolby_surround_ex1;
unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
unsigned char RAW_dolby_surround_ex8;

unsigned char dolby_headphone, RAW_dolby_headphone1;
unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
unsigned char RAW_dolby_headphone8;

unsigned char ad_converter, RAW_ad_converter1;
unsigned char RAW_ad_converter2, RAW_ad_converter3;
unsigned char RAW_ad_converter4, RAW_ad_converter5;
unsigned char RAW_ad_converter6, RAW_ad_converter7;
unsigned char RAW_ad_converter8;

unsigned char RAW_DD_description1, RAW_DD_description2;
unsigned char RAW_DD_description3, RAW_DD_description4;
unsigned char RAW_DD_description5, RAW_DD_description6;
unsigned char RAW_DD_description7, RAW_DD_description8;

unsigned char RAW_audio_production_info1, RAW_audio_production_info2;
unsigned char RAW_audio_production_info3, RAW_audio_production_info4;
unsigned char RAW_audio_production_info5, RAW_audio_production_info6;
unsigned char RAW_audio_production_info7, RAW_audio_production_info8;

unsigned char rf_overmodulation, RAW_rf_overmodulation1;
unsigned char RAW_rf_overmodulation2, RAW_rf_overmodulation3;
unsigned char RAW_rf_overmodulation4, RAW_rf_overmodulation5;
unsigned char RAW_rf_overmodulation6, RAW_rf_overmodulation7;
unsigned char RAW_rf_overmodulation8;

unsigned char DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
unsigned char RAW_DD_lt_rt_surround_mix8;

unsigned char DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
unsigned char RAW_DD_lt_rt_center_mix8;

unsigned char DD_stereo_downmix, RAW_DD_stereo_downmix1;
unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
unsigned char RAW_DD_stereo_downmix8;

unsigned char DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
unsigned char RAW_DD_lo_ro_center_mix8;

unsigned char DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
unsigned char RAW_DD_lo_ro_surround_mix8;

unsigned char dynamic_range_gain, RAW_dynamic_range_gain1;
unsigned char RAW_dynamic_range_gain2, RAW_dynamic_range_gain3;
unsigned char RAW_dynamic_range_gain4, RAW_dynamic_range_gain5;
unsigned char RAW_dynamic_range_gain6, RAW_dynamic_range_gain7;
unsigned char RAW_dynamic_range_gain8;

unsigned char RAW_dynamic_range_gain_exist, RAW_dynamic_range_gain_exist1;
unsigned char RAW_dynamic_range_gain_exist2, RAW_dynamic_range_gain_exist3;
unsigned char RAW_dynamic_range_gain_exist4, RAW_dynamic_range_gain_exist5;
unsigned char RAW_dynamic_range_gain_exist6, RAW_dynamic_range_gain_exist7;
unsigned char RAW_dynamic_range_gain_exist8;

unsigned char compression_gain, RAW_compression_gain1;
unsigned char RAW_compression_gain2, RAW_compression_gain3;
unsigned char RAW_compression_gain4, RAW_compression_gain5;
unsigned char RAW_compression_gain6, RAW_compression_gain7;
unsigned char RAW_compression_gain8;

unsigned char RAW_compression_gain_exist8, RAW_compression_gain_exist1;
unsigned char RAW_compression_gain_exist2, RAW_compression_gain_exist3;
unsigned char RAW_compression_gain_exist4, RAW_compression_gain_exist5;
unsigned char RAW_compression_gain_exist6, RAW_compression_gain_exist7;

unsigned char original_bitstream, RAW_original_bitstream1;
unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
unsigned char RAW_original_bitstream8;

unsigned char copyright, RAW_copyright1;
unsigned char RAW_copyright2, RAW_copyright3;
unsigned char RAW_copyright4, RAW_copyright5;
unsigned char RAW_copyright6, RAW_copyright7;
unsigned char RAW_copyright8;

unsigned char DC_highpass_filter, RAW_DC_highpass_filter1;
unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
unsigned char RAW_DC_highpass_filter8;

unsigned char bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
unsigned char RAW_bandwidth_lowpass_filter8;

unsigned char LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
unsigned char RAW_LFE_lowpass_filter8;

unsigned char surround_3db_attn, RAW_surround_3db_attn1;
unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
unsigned char RAW_surround_3db_attn8;

unsigned char surround_90_phase_shift, RAW_surround_90_phase_shift1;
unsigned char RAW_surround_90_phase_shift2, RAW_surround_90_phase_shift3;
unsigned char RAW_surround_90_phase_shift4, RAW_surround_90_phase_shift5;
unsigned char RAW_surround_90_phase_shift6, RAW_surround_90_phase_shift7;
unsigned char RAW_surround_90_phase_shift8;

unsigned char RAW_begin_gain8_1, RAW_begin_gain1_1;
unsigned char RAW_begin_gain2_1, RAW_begin_gain3_1;
unsigned char RAW_begin_gain4_1, RAW_begin_gain5_1;
unsigned char RAW_begin_gain6_1, RAW_begin_gain7_1;
unsigned int begin_gain;

unsigned char RAW_begin_gain8_2, RAW_begin_gain1_2;
unsigned char RAW_begin_gain2_2, RAW_begin_gain3_2;
unsigned char RAW_begin_gain4_2, RAW_begin_gain5_2;
unsigned char RAW_begin_gain6_2, RAW_begin_gain7_2;

unsigned char RAW_end_gain8_1, RAW_end_gain1_1;
unsigned char RAW_end_gain2_1, RAW_end_gain3_1;
unsigned char RAW_end_gain4_1, RAW_end_gain5_1;
unsigned char RAW_end_gain6_1, RAW_end_gain7_1;
unsigned int end_gain;

unsigned char RAW_end_gain8_2, RAW_end_gain1_2;
unsigned char RAW_end_gain2_2, RAW_end_gain3_2;
unsigned char RAW_end_gain4_2, RAW_end_gain5_2;
unsigned char RAW_end_gain6_2, RAW_end_gain7_2;

unsigned char dolby_surround_mode, RAW_dolby_surround_mode1;
unsigned char RAW_dolby_surround_mode2, RAW_dolby_surround_mode3;
unsigned char RAW_dolby_surround_mode4, RAW_dolby_surround_mode5;
unsigned char RAW_dolby_surround_mode6, RAW_dolby_surround_mode7;
unsigned char RAW_dolby_surround_mode8;

unsigned char mixlevel;
unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
unsigned char buffer_count = 0;
unsigned int loop_counter = 0;
unsigned char extended_bitstream_request;

// Application Specific Declarations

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


unsigned char pinput;
unsigned char bit_depth = NOT_AVAILABLE;
unsigned char dolby_reset = NO;
unsigned char bootloader = NO;
unsigned char mode_select;
unsigned char solo_selection;
unsigned char mode4_flag = NO;
unsigned char mode4_non_input4_select = 0;
unsigned char preset_gain_receive = NO;
unsigned char error_checker = 0;

unsigned char speaker_enabled = YES;
unsigned char mute_speaker_flag = 0;
unsigned char calibration_data = 1;
unsigned char calibration = 61;
unsigned char dialnorm_enabled = YES;
unsigned char dialnorm_settings = 0xFF;

unsigned char analog_available = NO;
unsigned char mode6_aes_or_analog_input_flag = NO;
unsigned char analog_sdi_4, analog_sdi_3_MSB, analog_sdi_3_LSB, analog_sdi_2, analog_sdi_1;
unsigned char multi_mode_active = NO;

/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*	going to be used in the AMS8				   				   */
/*******************************************************************/

//void port_init(void);
//void initialization(void);
//void watchdog_init(void);
//void init_CS8416(void);
void init_DOLBY_CAT552(void);
void wait_ms(int time);
void wait_us(int time);
//void uart0_init(void);
void spi_init(void);
void CALIBRATION_SETUP(void);

/* CS8416 function declarations */

//void CS8416_write_ALL(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//void CS8416_write1(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//void CS8416_write2(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//void CS8416_write3(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//void CS8416_write4(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//void CS8416_write5(unsigned char address, unsigned char data);  //this routine writes data to the audio receiver
//unsigned char CS8416_read1(unsigned char address); // this routine reads data from the audio receiver
//unsigned char CS8416_read2(unsigned char address); // this routine reads data from the audio receiver
//unsigned char CS8416_read3(unsigned char address); // this routine reads data from the audio receiver
//unsigned char CS8416_read4(unsigned char address); // this routine reads data from the audio receiver
//unsigned char CS8416_read5(unsigned char address); // this routine reads data from the audio receiver
//void CS8416_write_data(unsigned char data_out);		  // this routine is within CS8416_write-does actual bit manipulation
//unsigned char CS8416_read_data(void);					  // this routine is within CS8416_read-does actual bit manipulation
//void RESET_CS8416(void);		  				  // this routine resets the CS8416 when it reacquires lock
//void RESET_CS8416_REF(void);
//unsigned char CS8416_READ_LOCK_ALL(void);			  // this routine processes all the CS8416 reads
//unsigned char CS8416_READ_AUDIO_ALL(void);			  // this routine processes all the CS8416 reads
void TRANSLATE_AUDIO_INPUT_TYPE(void);


/* Dolby Cat No. 552 declarations */

unsigned char DOLBY_CAT552_read(void);			  // this routine reads the status from the DOLBY card
unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error
void DOLBY_RESET(void);

// SHARC Functions 

void init_SHARC(void);			   					// this routine takes the SHARC out of reset
void RESET_SHARC(void);								// this routine resets the SHARC for x ms.

// these are the subroutines pertaining to the ALTERA

void altera_init(void);
void ALTERA_IN_RESET(void);
void ALTERA_IN_NORMAL_OPERATION(void);
void CD_NOT_DETECTED_ALTERA_IN_RESET(void);
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void);
void CONFIGURE_ALTERA(void);
void ALTERA_read_write(void);
void LOAD_ALTERA(void);
unsigned char ALTERA_read_write_data(unsigned char data_out);
void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4);
unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask);
void RESET_VECTOR_init(void);
void ALTERA_SORT(void);
void alteraWriteParallelControlData(unsigned int data);

// these are the subroutines pertaining to Metadata translation

void SPI_translation(void);
void Metadata_translation(void);
void Dolby_Frame_Rate_Conversion(void);
void Dolby_Bitstream_Format_Conversion(void);
void BLANK_DISPLAY(void);
void Dolby_Program_Configuration_Conversion(void);
void Dolby_Digital_Data_Rate_Conversion(void);
void Dolby_Digital_Program_Configuration_Conversion(void);

void Dolby_Dialogue_Normalization_Conversion1(void);
void Dolby_Dialogue_Normalization_Conversion2(void);
void Dolby_Dialogue_Normalization_Conversion3(void);
void Dolby_Dialogue_Normalization_Conversion4(void);
void Dolby_Dialogue_Normalization_Conversion5(void);
void Dolby_Dialogue_Normalization_Conversion6(void);
void Dolby_Dialogue_Normalization_Conversion7(void);
void Dolby_Dialogue_Normalization_Conversion8(void);

unsigned char Dolby_MixLevel_Conversion(unsigned char data);
unsigned char Dolby_RoomType_Conversion(unsigned char data);
unsigned char Dolby_SampleRate_Conversion(unsigned char data);

unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data);
unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data);
unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data);
unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data);
unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data);

unsigned char Dolby_Surround_Ex_Conversion(unsigned char data);
unsigned char Dolby_Headphone_Conversion(unsigned char data);
unsigned char AD_Converter_Conversion(unsigned char data);
unsigned char Original_Bitstream_Conversion(unsigned char data);
unsigned char Copyright_Conversion(unsigned char data);
unsigned char DC_Highpass_Filter_Conversion(unsigned char data);
unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data);
unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data);
unsigned char Surround_3db_Attn_Conversion(unsigned char data);
unsigned char Surround_Phase_Shift_Conversion(unsigned char data);
unsigned char Dynamic_Range_Gain_Conversion(unsigned char data);
unsigned char Compression_Gain_Conversion(unsigned char data);
unsigned char Center_Mixlevel_Conversion(unsigned char data);
unsigned char Surround_Mixlevel_Conversion(unsigned char data);
unsigned char Dolby_Bitstream_Conversion(unsigned char data);
unsigned char Dolby_Surround_Conversion(unsigned char data);
unsigned char RF_Overmodulation_Conversion(unsigned char data);
unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2);
unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2);

// these are the subroutines pertaining to the UART
/*
void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_buffer);
unsigned char UART0_receive(void);
void UART0_flush(void);
void UART0_receive_buffer(unsigned char data);
void UART0_RX_RESET(void);
void UART0_disable(void);
void UART0_enable(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
unsigned char UART1_receive(void);
void UART1_translate(void);
void UART1_transmit(unsigned char data);*/

unsigned char INVERT_DATA(unsigned char data);
unsigned char ISOLATE_INPUT_STATUS(unsigned char data);
unsigned char ISOLATE_INPUT_STATUS_MODE2(unsigned char data);

void SAVE_MIX_IN_EEPROM(void);
void RECALL_MIX_FROM_EEPROM(void);
unsigned char RECALL(unsigned char offset);
void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4);

void DATA_initialization(void);
void SAVE_MODE_IN_EEPROM(void);
void RECALL_MODE_FROM_EEPROM(void);
void SAVE_DATA(unsigned char address1, unsigned char data1);

/*void SPI_control(void);
void SPI_disable(void);
void SPI_enable(void);
void SPI_disable1(void);
void SPI_enable1(void);*/

void ANALOG_CHECK(void);

//#pragma text:bootloader
//extern void loader(void);
//#pragma text:text

/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
void wait_ms(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<100;i++)
			  	  WDR();		  // this loop equals one ms
	 		  
			  --time;
			  }
			  
}	 
/*************************************************************/
void wait_us(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<=1;i++)
			  	  WDR();		  // this loop equals one us
	 		  
			  --time;
			  }
			  
}	 		
/**************************************************************/
//call this routine to initialise all peripherals
/*void initialization(void)
{
 //stop errant interrupts until set up

 CLI(); 	   			  //disable all interrupts
 XDIV  = 0x00; 			  //xtal divider
 XMCRA = 0x00; 			  //external memory
 port_init();
 spi_init();
 watchdog_init();
 uart0_init();
 uart1_init();
 
 MCUCR = 0x00;
 MCUCSR = 0x00;	 		  //JTAG enabled
 EICRA = 0x00; 	 		  //extended ext ints
 EICRB = 0x00; 			  //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x00; 			  //timer interrupt sources
 ETIMSK = 0x00; 		  //extended timer interrupt sources
 SEI();   				  //re-enable interrupts

 //all peripherals are now initialised
}*/
/*********************************************************************/
// in the data direction registers 1 = output, 0 = input

/*void port_init(void)
{
 PORTA = 0xFF;
 DDRA  = 0xF0;
 
//Ali-Rem PORTB = 0xF4;
//Ali-Rem DDRB  = 0xFB;
 PORTB = 0xE4; //Ali-Add
 DDRB  = 0xE3; //Ali-Add
 
 PORTC = 0xBF; //m103 output only
 DDRC  = 0xEF;
 
 PORTD = 0xFF;
 DDRD  = 0xBF;
 
 PORTE = 0xAF;
 DDRE  = 0x47;
 
 PORTF = 0xFF;
 //DDRF  = 0xFC;
 DDRF  = 0xF4;
 
 PORTG = 0x1B;
 DDRG  = 0xFD;
 
}*/
/******************************************************************/
//Watchdog initialisation
// prescale: 16K cycles
/*void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x08; //WATCHDOG ENABLED - dont forget to issue WDRs
}*/
/*******************************************************************/
//SPI initialisation
// clock rate: 1228799hz
/*void spi_init(void)
{
 SPCR = 0xCC; //setup SPI
 SPSR = 0x00; //setup SPI
}*/
/*****************************************************************/
/*void SPI_control(void)
{
 if (buffer_count >= SPI_BUFFER_CONSTANT){
 	SPI_disable1();
	}
 else if (loop_counter == LOOP_CONSTANT){
	SPI_enable1();
	}
 else
  	loop_counter++;
	
}*/

	
/*void SPI_disable1(void)
{
 SPCR &= ~0x80;		  // disable the SPI interrupt
 buffer_full = NO;
 loop_counter = 0;
 buffer_count = 0;
}*/

/*void SPI_enable1(void)
{
 SPCR |= 0x80;		 // enable the SPI interrupt
 buffer_full = NO;
 loop_counter = 0;
}*/

	
/*void SPI_disable(void)
{
 SPCR &= ~0x80;		  // disable the SPI interrupt
 buffer_full = NO;
 //loop_counter = 0;
 //buffer_count = 0;
}*/
/*
void SPI_enable(void)
{
 SPCR |= 0x80;		 // enable the SPI interrupt
 buffer_full = NO;
 //loop_counter = 0;
}*/
/*****************************************************************/
/*#pragma interrupt_handler spi_stc_isr:18
void spi_stc_isr(void)
{
 
 //byte in SPDR has been sent/received

 if (frame_sync == NO){
 	frame_sync2 = frame_sync1;		  		//move the previous byte to the MSByte
	frame_sync1 = SPDR;						//move the new byte to the LSByte
	
	if (frame_sync2 == 0x02 && frame_sync1 == 0xCF){
	   frame_sync = YES;	   			   //if frame sync has been received, put the rest of data in the array
	   receive_in = 0;					   //reset index
	   }
	 }   
 
 else if (frame_sync == YES){
 	if (receive_in < 134){
	   SPI_data_buffer[receive_in] = SPDR;		//if frame sync has been received load buffer
	   receive_in++;				  			//increment index
	   }
	else{
	   SPI_data_buffer[135] = SPDR;				//if frame sync has been received load buffer
	   frame_sync = NO;		  					//look for next frame sync
	   buffer_full = YES;						//buffer is full, allow for translation
	   }
	}

}*/
/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

/*void uart0_init(void)
{
 UCSR0B = 0x00; 	 //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; 	 //set baud rate lo
 UBRR0H = 0x00; 	 //set baud rate hi
 UCSR0B = 0x98;

 PORTF |= 0x08; 	 //set U10 to be TX
 PORTF &= ~0x04; 	 //set U8 to be RX
 
}*/

/*#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
  uart_rx_data0 = UDR0;
 
  uart_new_data_sorted0++;
  if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }
	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }
}*/

/*void UART0_disable(void)
{
  UCSR0B &= ~0x80;
}*/

/*void UART0_enable(void)
{
  UCSR0B |= 0x80;
}*/
/***************************************************************/
//UART1 initialisation
// desired baud rate:38400
// actual baud rate:38400 (0.0%)
// char size: 8 bit
// parity: Disabled
/*void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x07; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x98;
 
 PORTD |= 0x20; 	 //set U10 to be TX
 PORTD &= ~0x10; 	 //set U8 to be RX
 
}*/

/*#pragma interrupt_handler uart1_rx_isr:31
void uart1_rx_isr(void)
{
  uart_rx_data1 = UDR1;
//  if (uart_rx_data1 == chP)
//  	 bootloader = YES;
}*/

/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
/*************************************************************/
/*void UART1_translate(void)
{
 if (bootloader == YES){
 	SPI_disable();
	UART0_disable();
	//asm("jmp 0x1F800");
	
	while (uart_tx_data1 == 0){
		WDR();
		UART1_transmit(0x0D);
		}
	
	//asm("jmp loader");
	//asm("jmp 0x1f000");
	
	}
}*/
/****************************************************************/
/*void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	uart_tx_data1++;
	}
}*/
/***************************************************************/
/*void UART0_setup(void)
{
 NOP();
}*/
/***************************************************************/
/*void UART0_transmit_counter(void)
{
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   if (uart_tx_data0 == 0){
	   	  UART0_transmit(POUND);
		  }
	   else if (uart_tx_data0 == 1){
		  UART0_transmit(chA);
		  }
	   else if (uart_tx_data0 == 2){
		  UART0_transmit(Dformat);
		  }
	   else if (uart_tx_data0 == 3){
	   	  UART0_transmit(chB);
		  }
	   else if (uart_tx_data0 == 4){
	   	  UART0_transmit(configuration);
		  }
	   else if (uart_tx_data0 == 5){
	   	  UART0_transmit(chC);	  
		  }
	   else if (uart_tx_data0 == 6){
	   	  UART0_transmit(ProgramNumber);
		  }
	   else if (uart_tx_data0 == 7){
	   	  UART0_transmit(dialnorm);
		  }
	   else if (uart_tx_data0 == 8){
	   	  UART0_transmit(chD);
		  }
	   else if (uart_tx_data0 == 9){
	   	  UART0_transmit(mixlevel);
		  }
	   else if (uart_tx_data0 == 10){
	   	  UART0_transmit(chR);
		  }
	   else if (uart_tx_data0 == 11){
	   	  UART0_transmit(frame_rate);
		  }
	   else if (uart_tx_data0 == 12){
	   	  UART0_transmit(chT);
		  }
	   else if (uart_tx_data0 == 13){
	   	  UART0_transmit(data_rate);
		  }
	   else if (uart_tx_data0 == 14){
	   	  UART0_transmit(chX);
	   	  }
	   else if (uart_tx_data0 == 15){
	   	  UART0_transmit(extended_bitstream_request);
		  }
	   else if (uart_tx_data0 == 16){
	   	  if (extended_bitstream_request == chA)
		  	 UART0_transmit(dolby_bitstream_mode);
		  else if (extended_bitstream_request == chB)
		  	 UART0_transmit(dolby_surround_mode);
		  else if (extended_bitstream_request == chC)
		  	 UART0_transmit(center_mixlevel);
		  else if (extended_bitstream_request == chD)
		  	 UART0_transmit(surround_mixlevel);
		  else if (extended_bitstream_request == chE)
		  	 UART0_transmit(rf_overmodulation);
		  //else if (extended_bitstream_request == chF)
		  //	 UART0_transmit(begin_gain);
		  //else if (extended_bitstream_request == chG)
		  //	 UART0_transmit(end_gain);
		  else if (extended_bitstream_request == chH)
		  	 UART0_transmit(room_type);
		  else if (extended_bitstream_request == chI)
		  	 UART0_transmit(dolby_samplerate);
		  else if (extended_bitstream_request == chJ)
		  	 UART0_transmit(bit_depth);
		  
		  else if (extended_bitstream_request == chK)
		  	 UART0_transmit(DD_lt_rt_surround_mix);
		  else if (extended_bitstream_request == chL)
		  	 UART0_transmit(DD_lt_rt_center_mix);
		  else if (extended_bitstream_request == chM)
		  	 UART0_transmit(DD_stereo_downmix);
		  else if (extended_bitstream_request == chN)
		  	 UART0_transmit(DD_lo_ro_center_mix);
		  else if (extended_bitstream_request == chO)
		  	 UART0_transmit(DD_lo_ro_surround_mix);
		  
		  else if (extended_bitstream_request == chP)
		  	 UART0_transmit(dolby_surround_ex);
		  else if (extended_bitstream_request == chQ)
		  	 UART0_transmit(dolby_headphone);
		  else if (extended_bitstream_request == chR)
		  	 UART0_transmit(ad_converter);
		  else if (extended_bitstream_request == chS)
		  	 UART0_transmit(dynamic_range_gain);
		  else if (extended_bitstream_request == chT)
		  	 UART0_transmit(compression_gain);
		  else if (extended_bitstream_request == chU)
		  	 UART0_transmit(original_bitstream);
		  else if (extended_bitstream_request == chV)
		  	 UART0_transmit(copyright);
		  else if (extended_bitstream_request == chW)
		  	 UART0_transmit(DC_highpass_filter);
		  else if (extended_bitstream_request == chX)
		  	 UART0_transmit(bandwidth_lowpass_filter);
		  else if (extended_bitstream_request == chY)
		  	 UART0_transmit(LFE_lowpass_filter);
		  else if (extended_bitstream_request == chZ)
		  	 UART0_transmit(surround_3db_attn);
		  else if (extended_bitstream_request == chF)
		  	 UART0_transmit(surround_90_phase_shift);
	   	 
		  else if (uart_tx_data0 == 17){
		  	 UART0_transmit(chK);
			 }
		  else if (uart_tx_data0 == 18){
		  	 UART0_transmit(analog_available);
			 }
		  else
		  	 UART0_transmit(NOT_AVAILABLE);
		  }
	   else if (uart_tx_data0 == 17){
	   	  UART0_transmit(chM);
		  }
	   else if (uart_tx_data0 == 18){
	      //UART0_transmit(mode_select);
		  UART0_transmit(mode);
		  }
	   else if (uart_tx_data0 == 19){
	   	  UART0_transmit(DOLLAR);
		  }
	   //else if (uart_tx_data0 == 9){
	   else
	   	  uart_tx_data0 = 0;
		  //}
	   }
}*/
/****************************************************************/
/*unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	// wait for data to be recieved 
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		//get and return received data from buffer 
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else{
			dummy = UDR0;
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}*/
/****************************************************************/
/*void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
}	*/	
/****************************************************************/
/*void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	}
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
/*
void UART0_translate(unsigned char *data_buffer)
{
   unsigned char index2=0;
   unsigned char i = 0;
   unsigned char data_temp;
    
   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
   {
      uart_new_data_sorted0--;
	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	  {
	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		 uart_received_POUND0 = YES;
		 rx_index_temp0 = 0;
		 //rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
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
			// plo added debuggin
			if (rx_index_temp0 == 1)
			{
			   NOP();
			}
			// plo end of added debugging
			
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
      // if dollar and pound has been received then begin to process data
  	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	  {
	     //************************************************************
	     // check if A command reception
  		 if ((rx_buffer[0] == chA) && (rx_buffer[1] == chB) && (rx_buffer[2] == chC) && (rx_buffer[4] == chE) && (rx_buffer[7] == chF) && (rx_buffer[11] == chG) && (rx_buffer[14] == chP) && (rx_buffer[16] == chM) && (rx_buffer[18] == chX) && (rx_index_temp0 == 20))
		 {
		    ProgramNumber = rx_buffer[3];
		    input_type = rx_buffer[5];
		    if (input_type != pinput_type)
			{
			   SAVE_DATA(SOURCE_ADDRESS, input_type);
			   WDR();
			   pinput_type = input_type;
			   dolby_reset = YES;
			   dolby_error_check_complete = NO;
			   multi_reset = YES;
			}
  	        if (input != rx_buffer[6])
			{
			   dolby_reset = YES;
			   dolby_error_check_complete = NO;
			}
			input = rx_buffer[6];
/* Ali-Rem Start        
			if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
			   monitor = YES;
			}
//Ali-Rem End 
//Ali-Add Start
			if ((rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[9]*10 + rx_buffer[10];
			   //pairSelect = rx_buffer[8];
			   monitor = YES;
			}
//Ali-Add End
/*Ali-Rem Start
 			else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			{
			   monitor = NO;
			   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//ali-Rem End 
//Ali-Add Start		
 			else if ((rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			{
			   monitor = NO;
			   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//Ali-Add End
		 	audio_monitor = rx_buffer[12];
			 
			preset_index = NO_PRESET;
			if (mode == MODE2)
			{
			   if (preset_index != current_preset)
			      save_data = YES;
			   else
				  save_data = NO;
			 
			   save_preset = current_preset;	   // save current previous preset parameters
			   current_preset = preset_index;
			}
		
			preset_selector = rx_buffer[13];
			multi_mode = rx_buffer[15] & 0x0F;
			multi_mode_active = (rx_buffer[15] & BIT7) >> 7;
			mode = rx_buffer[17];
		    uart_sort_data0 = NO;
			extended_bitstream_request = rx_buffer[19];
			preset_gain_receive = NO;
	 		 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
			 
			if (setup_mode == YES)
			{
			   //mode = setup_temp_mode;		  //change mode to mode from User
			   SAVE_MODE_IN_EEPROM();
			   setup_mode = NO;
			}
		 }

	     
	     // check if F command reception
  	     else if ((rx_buffer[0] == chF) && (rx_buffer[4] == chE) && (rx_index_temp0 == 7))
		 {
//Ali-Rem Start
//		    if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX))
//			{
//			   volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
//			   monitor = YES;
//			}
//			else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
//			{
//			   monitor = NO;
 // 	    	   //if (output == VARIABLE)
//			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
//			      volume_level = 0;
//			}
//Ali-Rem End 
//Ali-Add Start				  
		    if ((rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[2]*10 + rx_buffer[3];
			   pairSelect = rx_buffer[1] & 0x7F; // pair select - mask bit 7 which is the 1st 32 / 2nd 32 channel group select bit 
			   thirtyTwoGroupSelect = rx_buffer[1] & 0x80; // 1st 32 or 2nd 32 channel selector  status is bit 7
			   monitor = YES;
			}
			else if ((rx_buffer[2] == chF) && (rx_buffer[3] == chF))
			{
			   monitor = NO;
  	    	   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//Ali-Add End
			input_type = rx_buffer[5];
			if (input_type != pinput_type)
			{
			   SAVE_DATA(SOURCE_ADDRESS, input_type);
			   WDR();
			   pinput_type = input_type;
			   dolby_reset = YES;
			   multi_reset = YES;
			}
			if (input != rx_buffer[6])
			   dolby_reset = YES;
			input = rx_buffer[6];
        
			uart_sort_data0 = NO;
			index2 = 0;
			 
			SPI_disable();	   // if volume change disable metadata reads
			 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
		 		 
		
	     // check for L M O S command reception
         else if ((rx_buffer[0] == chL) && (rx_buffer[4] == chM) && (rx_buffer[6] == chO) && (rx_buffer[8] == chI) && (rx_buffer[10] == chS) && (rx_buffer[12] == chN) && (rx_buffer[14] == chY) && (rx_buffer[17] == chQ) && (rx_buffer[19] == chZ) && (rx_index_temp0 == 22))
		 {
		    setup_mode = YES;
			dim = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
			//setup_temp_mode = rx_buffer[5];
			output = rx_buffer[7];
			reference = rx_buffer[9] - 0x30;
			speaker_enabled = rx_buffer[11];
			monitor_output = rx_buffer[13];
			if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
			   calibration = (rx_buffer[15]*10) + rx_buffer[16];
			if (rx_buffer[18] != dialnorm_enabled)
			   dolby_reset = YES;
			dialnorm_enabled = rx_buffer[18];
			output4_settings = rx_buffer[20];
			stereo_mode_monitoring = rx_buffer[21];
			uart_sort_data0 = NO;
			index2 = 0;
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
	
	     else
		 {
		    uart_received_POUND0 = NO;
		 	uart_received_DOLLAR0 = NO;
		 	uart_sort_data0 = NO;
		 }
	  }
	  else if (uart_received_POUND0 != YES)
	  {
	     uart_received_POUND0 = NO;
	   	 uart_received_DOLLAR0 = NO;
	   	 uart_sort_data0 = NO;
	  }
   }
}*/
/*****************************************************************
unsigned char DOLBY_error(unsigned char data)
{
 unsigned char i;
 
 if ((data & 0x80) == 0)
 	i = 0; 	 	   // Module Error
 else
 	i = 1;		   // Normal Operation

 return i;
}  
/******************************************************************
void DOLBY_RESET(void)
{
 if (dolby_reset){
 	dolby_reset = NO;
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(5);
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	}
}
/******************************************************************/
void init_SHARC(void)
{
 PORTE |= 0x40;		 // take the SHARC out of reset
}

/*****************************************************************/
void RESET_SHARC(void)
{
 PORTE &= ~0x40;	  // reset the SHARC
 wait_ms(10);
 PORTE |= 0x40;		  // take the SHARC out of reset
}
/*****************************************************************/
// call this routine to initialise the audio receiver
/*void init_CS8416(void)
{
 PORTG |= 0x04;		  // take CS8416 out of reset
 
 CS8416_write_ALL(0x00,0x00); // send to address 0
 CS8416_write_ALL(0x01,0x14); // send to address 1
 CS8416_write_ALL(0x04,0x80); // send to address 4
 CS8416_write_ALL(0x05,0x85); // send to address 5
 CS8416_write_ALL(0x06,0x10); // send to address 6
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write_ALL(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0xF0;	 	  // CS low 
 PORTD &= ~0x80;	 	  // CS low 
 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);

 PORTA |= 0xF0;		 	// CS high
 PORTD |= 0x80;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write1(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x10;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write2(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x20;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write3(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x40;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write4(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTA |= 0x80;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write to the audio reciever
/*void CS8416_write5(unsigned char address, unsigned char data)
{
 unsigned char header;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 CS8416_write_data(data);
 PORTD |= 0x80;		 	// CS high
}*/
/*****************************************************************/
// call this routine to write data  
/*void CS8416_write_data(unsigned char data_out)
{
 unsigned char i;
 
 PORTD &= ~0x02;		  // have clock low
 for (i=0;i<BIT_COUNTER;i++)
 {
  if ((data_out & 0x80) == 0) 
  	 PORTD &= ~0x01;	  	   // send 0 for data
  else
  	 PORTD |= 0x01;	   		   // send 1 for data
  
  data_out = data_out << 1;	 // left shift 1 place

  PORTD |= 0x02;  	  	 	 // clock high
  PORTD &= ~0x02; 		 	// clock low
 }
}*/
/******************************************************************/
 // call this routine to read the audio reciever
/*unsigned char CS8416_read1(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x10;		 	// CS high
 
 PORTA &= ~0x10;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x10;		 	// CS high
 
 return data;
}*/
/******************************************************************/
 // call this routine to read the audio reciever
/*unsigned char CS8416_read2(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x20;		 	// CS high
 
 PORTA &= ~0x20;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x20;		 	// CS high
 
 return data;
}*/
/******************************************************************/
 // call this routine to read the audio reciever
/*unsigned char CS8416_read3(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x40;		 	// CS high
 
 PORTA &= ~0x40;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x40;		 	// CS high
 
 return data;
}*/
/******************************************************************/
 // call this routine to read the audio reciever
/*unsigned char CS8416_read4(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTA |= 0x80;		 	// CS high
 
 PORTA &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTA |= 0x80;		 	// CS high
 
 return data;
}*/
/******************************************************************/
 // call this routine to read the audio reciever
/*unsigned char CS8416_read5(unsigned char address)
{
 unsigned char header;
 unsigned char data;
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x20;	 	  	// this 0010 000(0) for write
 CS8416_write_data(header);	
 CS8416_write_data(address);
 PORTD |= 0x80;		 	// CS high
 
 PORTD &= ~0x80;	 	  // CS low 
 header = 0x21;		 	// this 0010 000(1) for read
 CS8416_write_data(header);
 data = CS8416_read_data();
 PORTD |= 0x80;		 	// CS high
 
 return data;
}*/
/*****************************************************************/
// call this routine to write data  
/*unsigned char CS8416_read_data(void)
{
 unsigned char i,data_in;

 PORTD &= ~0x02;		  // have clock low
 data_in = 0;			  // reset the data register
 
 for (i=0;i<BIT_COUNTER;i++)
 {
 
  data_in = data_in << 1;	 // left shift 1 place

  if ((PIND & 0x40) == 0) 
  	 data_in &= ~0x01;	  // read 0 for data
  else
  	 data_in |= 0x01;	  // read 1 for data
  
  PORTD |= 0x02;  // clock high
  PORTD &= ~0x02; // clock low
 }
 return data_in;
}*/
/*****************************************************************/
/*void RESET_CS8416(void)
{
 if ((mode == MODE2) && (multi_mode_active == YES)){
  if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	pAstatus_mode2 = Astatus_mode2;   
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	pAstatus_mode2 = Astatus_mode2;   
	}
 
 else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)
	pAstatus_mode2 = 0;   
	multi_mode_no_lock = NO;
	
	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else{ 
  	if (pAstatus_mode2 != Astatus_mode2){
	   if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	   	  NOP();
	   else
	   	   multi_mode_no_lock = YES;
	   }
	else if (multi_reset == YES){
		 multi_mode_no_lock = YES;
		 multi_reset = NO;
		 }
	else if (multi_mode_no_lock == YES){
		 if (((Astatus_mode2 & 0x07) == 0x07) || ((Astatus_mode2 & 0x0E) == 0x0E))
	   	 	lock_counter++;	  		//restart counter
		 }	
	else{
		lock_status = LOCKED;	  	// system is locked
		lock_counter = 0;	  		//restart counter
		}
	pAstatus_mode2 = Astatus_mode2;   
	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	}	
  
  }
 else if (mode != MODE2){
  //multi_reset = NO;
  if ((Astatus == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
  else if ((Astatus == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
  else if ((Astatus != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

   else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
   }
 else{
  //multi_reset = NO;
  if ((Astatus_mode2 == 0) && lock_status != LOCKED){ 
    //system is not locked and was previously not locked
    lock_status = NO_LOCK;	  	  // system is not locked
	
	PLEenable = YES;
	
	if (lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   lock_counter++;			  // increment counter
	}
 
 else if ((Astatus_mode2 == 0) && lock_status == LOCKED){ 
    //system is not locked and was previously locked
    lock_status = NO_LOCK;	  	  // system is not locked
	}
 
 else if ((Astatus_mode2 != 0) && lock_status != LOCKED && lock_counter >= LOCK_COUNTER){ 
 	//system is locked and was previously not locked
    CS8416_write1(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write2(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write3(0x04,0x00); // stop operation of CS8416 RUN=0 
 	CS8416_write4(0x04,0x00); // stop operation of CS8416 RUN=0 
 	
	wait_ms(500);
	
	CS8416_write1(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write2(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write3(0x04,0x80); // normal operation of CS8416 RUN=1
 	CS8416_write4(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	lock_status = LOCKED;	  	 //system is locked
	lock_counter = 0;	  		 //restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else{ 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	lock_status = LOCKED;	  	// system is locked
	lock_counter = 0;	  		//restart counter
	}	
  }
}*/
/*****************************************************************/
/*void RESET_CS8416_REF(void)
{
 if (((Astatus & 0x10) != 0) && (ref_lock_status != LOCKED)){ 
    //system is not locked and was previously not locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
	if (ref_lock_counter <= (3*LOCK_COUNTER))  //increment counter, the value that is important is that it is greater than LOCK_COUNTER
	   ref_lock_counter++;			  // increment counter
	}
 
 else if (((Astatus & 0x10) != 0) && (ref_lock_status == LOCKED)){ 
    //system is not locked and was previously locked
    ref_lock_status = NO_LOCK;	  	  // system is not locked
 	}
 
 else if (((Astatus & 0x10) == 0) && (ref_lock_status != LOCKED) && (ref_lock_counter >= LOCK_COUNTER)){ 
 	//system is locked and was previously not locked
    //CS8416_write_ALL(0x04,0x00); // stop operation of CS8416 RUN=0 
 	//wait_ms(500);
	//CS8416_write_ALL(0x04,0x80); // normal operation of CS8416 RUN=1
 	
	PORTE &= ~0x04;		 		 // reset the DOLBY card (RST)
 	wait_us(500);
	ref_lock_status = LOCKED;	 // system is locked
	ref_lock_counter = 0;	  	 // restart counter
	PORTE |= 0x04;		 		 // take the DOLBY card out of reset (RST)

	//reset METADATA buffer
	frame_sync = NO;	 
	buffer_full = NO;	 
 	}

  else { 
  	//system is locked and was already locked
  	PORTE |= 0x10;		  		// take CS8416 out of reset
	ref_lock_status = LOCKED;	  	// system is locked
	ref_lock_counter = 0;	  		//restart counter
	}	
}*/
/*****************************************************************/
/*unsigned char CS8416_READ_LOCK_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x01;				// signal is locked
 else
 	status |= 0x01;					// signal is not locked

 i = CS8416_read2(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x02;				// signal is locked
 else
 	status |= 0x02;					// signal is not locked
	
 i = CS8416_read3(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x04;				// signal is locked
 else
 	status |= 0x04;					// signal is not locked
	
 i = CS8416_read4(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x08;				// signal is locked
 else
 	status |= 0x08;					// signal is not locked
	
 i = CS8416_read5(0x0C);	   		// read the lock bit
 if (i == 0)
 	status &= ~0x10;				// signal is locked
 else
 	status |= 0x10;					// signal is not locked
 
 return status;
}*/
/*****************************************************************/
/*unsigned char CS8416_READ_AUDIO_ALL(void)
{
 unsigned char status=0;
 unsigned char i=0;
 
 i = CS8416_read1(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x01;					// signal is not PCM audio
 else
 	status &= ~0x01;				// signal is PCM audio

 i = CS8416_read2(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x02;					// signal is not PCM audio
 else
 	status &= ~0x02;				// signal is PCM audio
	
 i = CS8416_read3(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
 	status |= 0x04;					// signal is not PCM audio
 else
 	status &= ~0x04;				// signal is PCM audio
	
 i = CS8416_read4(0x0B);	   		// read the pcm bit
 if ((i & PCM_MASK) == 0)
  	status |= 0x08;					// signal is not PCM audio
 else
 	status &= ~0x08;				// signal is PCM audio

// i = CS8416_read5(0x0B);	   		// read the pcm bit
// if ((i & IEC61937_MASK) != 0)
//  	status |= 0x10;					// signal is not PCM audio
// else
// 	status &= ~0x10;				// signal is PCM audio
//	
 return status;
}*/

/*****************************************************************/
void init_DOLBY_CAT552(void)
{
 /*
 PORTC |= 0x30;				 // Aux channel should always output Lt/Rt (MAP0/1)
 PORTC |= 0x08;				 // PCM metadata is enabled (PME)
 PORTC |= 0x07;				 // Aux Channel program select in Dolby E=1 (PRG0/1/2)
 
 PORTG |= 0x10;				 // Pulldown Mode in Dolby E is disabled (PDN)
 PORTG |= 0x08;				 // Serial Control Port is disabled (CPE)
 
 PORTG |= 0x03;
 
 PORTD |= 0x70;				 // Dolby listening mode (DD=Full, Dolby E=Dialnorm disable)(DLM0/1/2)
 
 PORTB |= 0x80;				 // AES channel select is channel 1 (ACS)
 PORTB |= 0x20;				 // Pro logic disabled (PLE)
 PORTB |= 0x40;				 // Pro logic select is Pro Logic 1 (PLS)
 PORTB |= 0x10;				 // No Program Play mode in Dolby E (PGP)
 
 PORTC |= 0x40;				 // take the DOLBY card out of reset (RST)
  */
}

/****************************************************************/
/*						This is for the ALTERA					*/
/****************************************************************/
void altera_init(void)
{
 PORTB |= 0x80;		  //ALTERA RESET
}
/*********************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
 PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
}
/********************************************************************
void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4)
{
 RESET_VECTOR = 0x0F;			   //assume no errors
 
 if (error1 == 0)				   //error has occurred if error1=0
 	RESET_VECTOR &= ~0x01;		   //altera0
 if (error2 == 0)				   //error has occurred if error2=0
 	RESET_VECTOR &= ~0x02;		   //altera1
 if (error3 == 0)				   //error has occurred if error3=0
 	RESET_VECTOR &= ~0x04;		   //altera2
 if (error4 == 0)				   //error has occurred if error4=0
 	RESET_VECTOR &= ~0x08;		   //altera3
}
/********************************************************************
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait_ms(100);
 wait_ms(100);
 ALTERA_IN_NORMAL_OPERATION();
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALIGNMENT_CHECK(void)
{
 unsigned char i = 1;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	i = 1;
	error_checker = 0;
	} 	 				 
 else if (error_checker != ERROR_COUNTER)
 	error_checker++;
 else
 	i = 0;					 // an error has occurred
	
 return i;
}
/*****************************************************************/
void LOAD_ALTERA(void)
{
 unsigned char index=0;
 unsigned char even=YES;
 
 while (index < ALTERA_BUFFER){
 	if (even == YES){
	   ALTERA_BUFFER_out[index] = 0x81;
	   even = NO;
	   index++;
	   }
	else{
	   ALTERA_BUFFER_out[index] = 0x7E;
	   even = YES;
	   index++;
	   }
	 }
}
/*****************************************************************/
void ALTERA_SORT(void)
{
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = 0;
 ALTERA_BUFFER_out[1] = 0;
 ALTERA_BUFFER_out[2] = 0;
 ALTERA_BUFFER_out[3] = mode_select;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = multi_mode_active;
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = multi_mode;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = 0;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = 0;
 ALTERA_BUFFER_out[15] = input;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = preset_selector;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = 0;
 ALTERA_BUFFER_out[21] = 0;
 ALTERA_BUFFER_out[22] = 0;
 ALTERA_BUFFER_out[23] = stereo_mode_monitoring;
 
 // 32 BITS (REG 7)	  		RESERVED
 ALTERA_BUFFER_out[24] = 0;
 ALTERA_BUFFER_out[25] = 0;
 ALTERA_BUFFER_out[26] = 0;
 ALTERA_BUFFER_out[27] = 0;
 
 // 32 BITS (REG 8)	  	  	RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  		RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
/*Ali-Rem Start
 // 32 BITS (REG 10)	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
//Ali-Rem End */
//Ali-Add Start 
 // 32 BITS (REG 10)	  	RESERVED
 
 /* plo added for testing
 if (pairSelectP != pairSelect)
 {
  	NOP();
 }
 pairSelectP = pairSelect;
 // end of plo added*/
 
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = pairSelect;
//Ali-Add End 
/*Ali-Rem Start
 // 32 BITS (REG 11)	  	OUTPUT MIX
 ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
 ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
 ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
 ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
//Ali-Rem End */
//Ali-Add Start
 // 32 BITS (REG 11)	  	OUTPUT MIX
 ALTERA_BUFFER_out[40] = volume_level;	// OUT 1 GAIN
 ALTERA_BUFFER_out[41] = volume_level;	// OUT 2 GAIN
 ALTERA_BUFFER_out[42] = volume_level;	// OUT 3 GAIN
 ALTERA_BUFFER_out[43] = volume_level;	// OUT 4 GAIN
//Ali-Add End 
 // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
 ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
 ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
 ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
 
 // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
 ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
 ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
 ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
 
 // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
 ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
 ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
 
 // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
 ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
 ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
 ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
 
 // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
 ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
 ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
 ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
  
 // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
 ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
 ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
 
 // 32 BITS (REG 18)   	 	RESERVED
 if (input_type == ANALOG)
 	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
 else
 	 ALTERA_BUFFER_out[68] = calibration_data; 
 ALTERA_BUFFER_out[69] = 0;	
 ALTERA_BUFFER_out[70] = 0; 
 ALTERA_BUFFER_out[71] = output4_settings; 
 
 // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
 // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
 // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
 // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
 ALTERA_BUFFER_out[72] = (output4_settings << 7) | ((mode_select & BIT0) << 6); // RESERVED
 ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
 ALTERA_BUFFER_out[74] = (analog_sdi_3_LSB << 7) | (analog_sdi_2 << 4) | (analog_sdi_1 << 1) | mode6_aes_or_analog_input_flag; 
 ALTERA_BUFFER_out[75] = dialnorm_settings | mute_speaker_flag | mode4_flag | mode4_non_input4_select | (solo_selection & (BIT1 | BIT0)); 
 
  // 32 BITS (REG 20)   	ROUTING CONTROL 1
 // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 monitoring on/off, bit 27 PLE enable, bits 26-24 Reference
 // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 only 1 input can be set)
 // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
 // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
 ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | monitorON | BIT3 | altera_reference_input;		
 ALTERA_BUFFER_out[77] = bypass4 | bypass3 | bypass2 | bypass1 | altera_audio_input;		
 ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
 ALTERA_BUFFER_out[79] = altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		

}
/*****************************************************************/
void ALTERA_TRANSLATE_UART0(void)
{
 // volume adjustments for monitoring MODE1
 mode_select = mode;
 if (multi_mode_active)
 	mode_select = MODE2;
	
 mode4_flag = NO;
 mode6_aes_or_analog_input_flag = NO;
 analog_sdi_4 = 3;
 analog_sdi_3_MSB = 1;
 analog_sdi_3_LSB = 0;
 analog_sdi_2 = 1;
 analog_sdi_1 = 0;
 
 if (monitor == OFF){
 	monitorON = 0;
	mode2volume = 0;
	}
 else{
 	monitorON = 0x10;
	mode2volume = volume_level;
	}
 
 
 if (mode == MODE2){
 	//mode2volume = volume_level;
	
	if (audio_monitor == 0){
 	  if (input == NO1){
	  	 volume1L = FIXED_OUTPUT_GAIN;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = FIXED_OUTPUT_GAIN;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	   else if (input == NO2){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = FIXED_OUTPUT_GAIN;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = FIXED_OUTPUT_GAIN;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	  else if (input == NO3){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = FIXED_OUTPUT_GAIN;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = FIXED_OUTPUT_GAIN;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	  else if (input == NO4){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = FIXED_OUTPUT_GAIN;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = FIXED_OUTPUT_GAIN;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	 }
	else if (audio_monitor == chA){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume1L = FIXED_OUTPUT_GAIN;
	   	 	volume1R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume2L = FIXED_OUTPUT_GAIN;
	   	 	volume2R = FIXED_OUTPUT_GAIN;
		 	}
	   }
	 else if (audio_monitor == chB){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume3L = FIXED_OUTPUT_GAIN;
	   	 	volume3R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume4L = FIXED_OUTPUT_GAIN;
	   	 	volume4R = FIXED_OUTPUT_GAIN;
		 	}
		}
	    
  	else if (audio_monitor == chC){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume5L = FIXED_OUTPUT_GAIN;
	   	 	volume5R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume6L = FIXED_OUTPUT_GAIN;
	   	 	volume6R = FIXED_OUTPUT_GAIN;
		 	}
		}
	else if (audio_monitor == chD){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume7L = FIXED_OUTPUT_GAIN;
	   	 	volume7R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume8L = FIXED_OUTPUT_GAIN;
	   	 	volume8R = FIXED_OUTPUT_GAIN;
		 	}
	    }
  }
   
 else{
   //mode2volume = volume_level;
   
   if (audio_monitor == 0){		 //LoRo
 	  
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	
	   monitor_individual_channels = NO;
	   if (preset_selector == LEFT){
	   	  //volume9L = volume_level;
	   	  //volume9R = volume_level;
		  volume9L = mode2volume;
		  volume9R = mode2volume;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  //volume10L = volume_level;
	   	  //volume10R = volume_level;
		  volume10L = mode2volume;
		  volume10R = mode2volume;
	   	  }
	   else{
	      //volume9L = volume_level;
	      //volume10R = volume_level;
		  volume9L = mode2volume;
		  volume10R = mode2volume;
	   	  }
	}
	
  else if (audio_monitor == chA){
  	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
										   
 	if (preset_selector == LEFT_AND_RIGHT){
	   volume1L = volume_level;
	   volume2R = volume_level;

	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	
	else if (preset_selector == LEFT_PLUS_RIGHT){
	      if (volume_level < 6){
	   	  	 volume1L = volume_level;
	   	  	 volume2L = volume_level;
		  	 }
	   	  else{
	   	  	 volume1L = volume_level - 6;
	   	  	 volume2L = volume_level - 6;
		  	 }
	      
		  if (volume_level < 6){
	   	  	 volume1R = volume_level;
	   	  	 volume2R = volume_level;
		  	 }
	   
	      else{
	   	  	 volume1R = volume_level - 6;
	   	  	 volume2R = volume_level - 6;
		  	 }
		  
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	     
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	
	else if (preset_selector == LEFT){
	   volume1L = volume_level;
	   	 volume1R = volume_level;
		 
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	   volume2L = volume_level;
	      volume2R = volume_level;
	   
	   volume1L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	 }
	
  else if (audio_monitor == chB){
 	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume3L = volume_level;
	     volume4R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	     if (volume_level < 6){
	   	  volume3L = volume_level;
	   	  volume4L = volume_level;
		  }
	   else{
	   	  volume3L = volume_level - 6;
	   	  volume4L = volume_level - 6;
		  }       
	   if (volume_level < 6){
	   	  volume3R = volume_level;
	   	  volume4R = volume_level;
		  }
	   else{
	   	  volume3R = volume_level - 6;
	   	  volume4R = volume_level - 6;
		  }
	   
	   volume1L = 0;
	   volume2L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	    volume3L = volume_level;
	     volume3R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	     volume4L = volume_level;
	      volume4R = volume_level;
	     
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	}
  else if (audio_monitor == chC){
 	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume5L = volume_level;
	      volume6R = volume_level;
	     
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	     if (volume_level < 6){
	   	    volume5L = volume_level;
	   	  	volume6L = volume_level;
		  	}
	     else{
	   	    volume5L = volume_level - 6;
	   	  	volume6L = volume_level - 6;
		  	}
	     if (volume_level < 6){
	   	    volume5R = volume_level;
	   	  	volume6R = volume_level;
		  	}
	     else{
	        volume5R = volume_level - 6;
	   	  	volume6R = volume_level - 6;
		    }
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	     volume5L = volume_level;
	     volume5R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	    volume6L = volume_level;
	     volume6R = volume_level;
	   
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
    }
  else if (audio_monitor == chD){
 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume7L = volume_level;
	     volume8R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	    if (volume_level < 6){
	   	  	 volume7L = volume_level;
	   	  	 volume8L = volume_level;
		  	 }
	      else{
	   	     volume7L = volume_level - 6;
	   	  	 volume8L = volume_level - 6;
		  	 }
	      if (volume_level < 6){
	   	     volume7R = volume_level;
	   	     volume8R = volume_level;
		  	 }
	      else{
	   	  	 volume7R = volume_level - 6;
	   	  	 volume8R = volume_level - 6;
		  	 }
		
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	       volume7L = volume_level;
	      volume7R = volume_level;
	     	  
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	     	 volume8L = volume_level;
	     volume8R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	 }
  }

 // calibration setup
 CALIBRATION_SETUP();
 
 // input selector for CAT552
 if (mode == MODE1){
 	if (input == NO1)				 
 	   altera_audio_input = 0x01;
 	else if (input == NO2)
  	   altera_audio_input = 0x02;
 	else if (input == NO3)
 	   altera_audio_input = 0x04;
 	else if (input == NO4)
 	   altera_audio_input = 0x08;
	}
 
 else if (mode == MODE2){
 	altera_audio_input = 0;
	RAW_bitstream_format = 255;
	}
 
  // SRC bypass mode
 if (mode == MODE2){
 	bypass4 = 0;
	bypass3 = 0;
	bypass2 = 0;
	bypass1 = 0;
	}
 
 else if (mode == MODE1){
 	bypass4 = 0x80;
	bypass3 = 0x40;
	bypass2 = 0x20;
	bypass1 = 0x10;
	}
 
 	
 // reference selector
 if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
    altera_reference_input = RMCK5;		// RMCK = 101
 else
 	altera_reference_input = RMCK6;		// RMCK = 110

// monitor output selector, either L/R output or Speaker output
 if (monitor_output == SPEAKER)
 	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
 else
 	monitor_select = 0;
 
 if (mode == MODE1)
 	monitor_select = 0;			// do not allow for the speaker outputs from aes1

 if (mode == MODE2)
 	monitor_select = 0;			// do not allow for the speaker outputs from aes1
 	
 // Pro Logic enabled
 // in build 2 check if previously in pro logic if not reset 552
 // when initially in prologic
 PLE = 0;
	if (pPLEenable == YES){
	   PORTE &= ~0x04;	  // reset the DOLBY card
	   wait_us(500);
	   PORTE |= 0x04;
	   }
	
    monitor_select = 0;			// do not allow for the speaker outputs from aes1
	
	pPLEenable = NO;
	
 // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
 //if (speaker == OFF)
 	//speakerON = 0;
 //else
 	//speakerON = 0x10;
 
/* if (monitor == OFF){
 	monitorON = 0;
	//mode2volume = 0;
 else{
 	monitorON = 0x10;
	//mode2volume = 0;
	}
*/
	
 // Speaker on or off
 if (speaker_enabled == NO)
 	mute_speaker_flag |= BIT4;
 else
    mute_speaker_flag &= ~BIT4;
	
 // Outputs variable or fixed
 if (output == FIXED){
 	output1 = FIXED_OUTPUT_GAIN;
	output2 = FIXED_OUTPUT_GAIN;
	output3 = FIXED_OUTPUT_GAIN;
	output4 = FIXED_OUTPUT_GAIN;
	}
 else if (output == VARIABLE){
 	   output1 = volume_level;
 	   output2 = volume_level;
 	   output3 = volume_level;
 	   output4 = volume_level;
	}
 
 // Voice Over enabled
 VoiceoverEnable = 0;
 swap = 0;
 DimEnable = UNITY_DIM_GAIN;
	  
 // dialnorm enabled
 if (dialnorm_enabled == YES)
 	//dialnorm_settings = (0xFF) & (BIT5);
	//dialnorm_settings = BIT5;
	dialnorm_settings = 0;
 else
 	 //dialnorm_settings = (0xFF) & (BIT7 | BIT6 | BIT5);
	 dialnorm_settings = 0xE0;
	 			
 // source type selector for AES inputs
 if (mode == MODE1){
 	CS8416_write4(0x01,0x14); // send to address 1
	if (monitor_individual_channels == YES){
	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	   output1 = 0;
 	   output2 = 0;
 	   output3 = 0;
 	   output4 = 0;
 	   }
	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
 	   altera_aes4_input = 0x0E;
	   altera_aes3_input_MSB = 0x01;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x28;
	   altera_aes1_input = 0x04;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
 	   altera_aes4_input = 0x06;
	   altera_aes3_input_MSB = 0x00;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x08;
	   altera_aes1_input = 0x00;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;		 
	   	  altera_aes2_input = 0x08;			 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x00;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   }
	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
 	   demuxselect = 0x20;
	   demux12select = 0x00;
	   //altera_audio_input = 0x01;
	   
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;		 
	   	  altera_aes2_input = 0x08;			 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x00;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   }
    else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;	   		 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   } 	
	}
  else if (mode == MODE2){
 	CS8416_write4(0x01,0x14); // send to address 1
	if ((input_type == AES75) || (input_type == SET1_AES75)){
 	   altera_aes4_input = 0x0E;
	   altera_aes3_input_MSB = 0x01;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x28;
	   altera_aes1_input = 0x04;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == AES110) || (input_type == SET1_AES110)){
 	   altera_aes4_input = 0x06;
	   altera_aes3_input_MSB = 0x00;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x08;
	   altera_aes1_input = 0x00;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   }
	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
 	   demuxselect = 0x20;
	   demux12select = 0x00;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   }
    else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   } 	
	}  
}
/*****************************************************************/
// This is a multi byte write routine to the ALTERA that also reads
// data at the same time from the ALTERA.

void ALTERA_read_write(void)
{
 unsigned char index = 0;
 
 ALTERA_FSYNCH_HIGH;
 
 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }
}
/*****************************************************************/
// Call this routine to write data to the ALTERA one bit at a time.
// The number of bit shifted in are limited by constant BIT_COUNTER.
// MSB is shifted out first.
// e.g. write_data(DIP_SWITCHES);
 
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
 unsigned char i, data_in = 0;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
 {
  if ((data_out & 0x80) == 0)
  	 ALTERA_WRITE_LOW;		   	  // send 0 for data
  else
  	 ALTERA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place
  
  ALTERA_CLOCK_HIGH;
  
  data_in = data_in << 1;	 	  // left shift 1 place
  
  if ((DATA_READ) != 0)
  	 data_in |= 0x01;  	 		  // received 1 for data
  else
  	 data_in &= ~0x01;			  // received 0 for data
  
  ALTERA_CLOCK_LOW;
  
  ALTERA_FSYNCH_LOW;
  
   }

 return data_in;
}

/****************************************************************/
/* Desc: Routine writes parallel control data to the Altera
/*
/*
/*
/****************************************************************/
void alteraWriteParallelControlData(unsigned int data)
{
 	 if (data == 0)
	 {
	  	PORTC &= 0xF7;
		test = 0; 
	 }
	 else
	 {
	 	 PORTC|= 0X08;
		 test = 1;
	 }
	 
	 // test for changes in state for 32 channel group select
	 if (test != ptest)
	 {
	  	NOP();
	 }
	 
	 ptest = test;
}



/******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
/****************************************************************/
/*  This is the section for the SPI								*/
/****************************************************************/
void SPI_translation(void)
{
 if (buffer_full == YES){
 	SPI_disable();
	
	RAW_bitstream_format = BITSTREAM_FORMAT_MASK & SPI_data_buffer[0];
	RAW_dolby_frame_rate = DOLBY_FRAME_RATE_MASK & SPI_data_buffer[0];
	RAW_program_configuration = PROGRAM_CONFIGURATION_MASK & SPI_data_buffer[3];
	RAW_dolby_digital_data_rate = DOLBY_DATA_RATE_MASK & SPI_data_buffer[29];
	RAW_DD_program_configuration = PROGRAM_DD_CONFIGURATION_MASK & SPI_data_buffer[13];
	RAW_LFE_configuration = PROGRAM_LFE_MASK & SPI_data_buffer[12];
	RAW_dolby_samplerate = SAMPLERATE_MASK & SPI_data_buffer[3];
	
	if (ProgramNumber == NO1){
	   RAW_DD_dialogue_normalization1 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[13];
	   RAW_dolby_bitstream_mode1 = BITSTREAM_MODE_MASK & SPI_data_buffer[12];
	   RAW_center_mixlevel1 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[12];
	   RAW_surround_mixlevel1 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[12];
	   RAW_rf_overmodulation1 = RF_OVERMODULATION_MASK & SPI_data_buffer[29];
	   RAW_dolby_surround_mode1 = SURROUND_MODE_MASK & SPI_data_buffer[29];
	   
	   RAW_begin_gain1_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[92];
	   RAW_begin_gain1_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[93];
	   
	   RAW_end_gain1_1 = END_GAIN_MASK1 & SPI_data_buffer[110];
	   RAW_end_gain1_2 = END_GAIN_MASK2 & SPI_data_buffer[111];
	   
	   RAW_audio_production_info1 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[28];
	   RAW_extra_bitstream_mode1_1 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[44];
	   RAW_extra_bitstream_mode2_1 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[60];
	   
	   RAW_original_bitstream1 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[61];
	   RAW_copyright1 = COPYRIGHT_MASK & SPI_data_buffer[61];
	   RAW_DC_highpass_filter1 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[61];
	   RAW_bandwidth_lowpass_filter1 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	   RAW_LFE_lowpass_filter1 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[61];
	   RAW_surround_3db_attn1 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[61];
	   RAW_surround_90_phase_shift1 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[61];
		  
	   if (RAW_extra_bitstream_mode1_1 != 0){
	   	  // bitstream #1 information
		  RAW_DD_lt_rt_surround_mix1 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[44];
	   	  RAW_DD_lt_rt_center_mix1 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[44];
	   	  RAW_DD_stereo_downmix1 = STEREO_DOWNMIX_MASK & SPI_data_buffer[45];
	   	  RAW_DD_lo_ro_center_mix1 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[45];
	   	  RAW_DD_lo_ro_surround_mix1 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[45];
	   	  }
	   if (RAW_extra_bitstream_mode2_1 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex1 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[60];
	   	  RAW_dolby_headphone1 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[60];
	   	  RAW_ad_converter1 = AD_CONVERTER_MASK & SPI_data_buffer[60];
	   	  RAW_dynamic_range_gain_exist1 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[60];
	   	  RAW_compression_gain_exist1 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[60];
	   	  RAW_dynamic_range_gain1 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[77];
	   	  RAW_compression_gain1 = COMPRESSION_GAIN_MASK & SPI_data_buffer[76];
	   	  }
	   if (RAW_audio_production_info1 != 0){
	   	  // audio production information
		  RAW_DD_mix_level1 = MIX_LEVEL_MASK & SPI_data_buffer[28];
	   	  RAW_DD_room_type1 = ROOM_TYPE_MASK & SPI_data_buffer[28];
		  }
	   }
	if (ProgramNumber == NO2){
	   RAW_DD_dialogue_normalization2 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[15];
	   RAW_dolby_bitstream_mode2 = BITSTREAM_MODE_MASK & SPI_data_buffer[14];
	   RAW_center_mixlevel2 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[14];
	   RAW_surround_mixlevel2 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[14];
	   RAW_rf_overmodulation2 = RF_OVERMODULATION_MASK & SPI_data_buffer[31];
	   RAW_dolby_surround_mode2 = SURROUND_MODE_MASK & SPI_data_buffer[31];
	   	   
	   RAW_begin_gain2_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[94];
	   RAW_begin_gain2_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[95];
	   
	   RAW_end_gain2_1 = END_GAIN_MASK1 & SPI_data_buffer[112];
	   RAW_end_gain2_2 = END_GAIN_MASK2 & SPI_data_buffer[113];
	   
	   RAW_audio_production_info2 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[30];
	   RAW_extra_bitstream_mode1_2 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[46];
	   RAW_extra_bitstream_mode2_2 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[62];
	   
	   RAW_original_bitstream2 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[63];
   	   RAW_copyright2 = COPYRIGHT_MASK & SPI_data_buffer[63];
	   RAW_DC_highpass_filter2 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[63];
	   RAW_bandwidth_lowpass_filter2 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	   RAW_LFE_lowpass_filter2 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[63];
	   RAW_surround_3db_attn2 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[63];
	   RAW_surround_90_phase_shift2 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[63];
	   
	   if (RAW_extra_bitstream_mode1_2 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix2 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[46];
	   	  RAW_DD_lt_rt_center_mix2 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[46];
	   	  RAW_DD_stereo_downmix2 = STEREO_DOWNMIX_MASK & SPI_data_buffer[47];
	   	  RAW_DD_lo_ro_center_mix2 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[47];
	   	  RAW_DD_lo_ro_surround_mix2 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[47];
	   	  }
	   if (RAW_extra_bitstream_mode2_2 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex2 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[62];
	   	  RAW_dolby_headphone2 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[62];
	   	  RAW_ad_converter2 = AD_CONVERTER_MASK & SPI_data_buffer[62];
	   	  RAW_dynamic_range_gain_exist2 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[62];
	   	  RAW_compression_gain_exist2 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[62];
	   	  RAW_dynamic_range_gain2 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[79];
	   	  RAW_compression_gain2 = COMPRESSION_GAIN_MASK & SPI_data_buffer[78];
	   	  }
	   if (RAW_audio_production_info2 != 0){
	   	  // audio production information
		  RAW_DD_mix_level2 = MIX_LEVEL_MASK & SPI_data_buffer[30];
	   	  RAW_DD_room_type2 = ROOM_TYPE_MASK & SPI_data_buffer[30];
	   	  }
	   }
	if (ProgramNumber == NO3){
	   RAW_DD_dialogue_normalization3 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[17];
	   RAW_dolby_bitstream_mode3 = BITSTREAM_MODE_MASK & SPI_data_buffer[16];
	   RAW_center_mixlevel3 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[16];
	   RAW_surround_mixlevel3 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[16];
	   RAW_rf_overmodulation3 = RF_OVERMODULATION_MASK & SPI_data_buffer[33];
	   RAW_dolby_surround_mode3 = SURROUND_MODE_MASK & SPI_data_buffer[33];
	   
	   RAW_begin_gain3_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[96];
	   RAW_begin_gain3_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[97];
	   
	   RAW_end_gain3_1 = END_GAIN_MASK1 & SPI_data_buffer[114];
	   RAW_end_gain3_2 = END_GAIN_MASK2 & SPI_data_buffer[115];
	   
	   RAW_audio_production_info3 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[32];
	   RAW_extra_bitstream_mode1_3 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[48];
	   RAW_extra_bitstream_mode2_3 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[64];
	   
	   RAW_original_bitstream3 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[65];
	   RAW_copyright3 = COPYRIGHT_MASK & SPI_data_buffer[65];
	   RAW_DC_highpass_filter3 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[65];
	   RAW_bandwidth_lowpass_filter3 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	   RAW_LFE_lowpass_filter3 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[65];
	   RAW_surround_3db_attn3 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[65];
	   RAW_surround_90_phase_shift3 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[65];
		  
	   
	   if (RAW_extra_bitstream_mode1_3 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix3 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[48];
	   	  RAW_DD_lt_rt_center_mix3 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[48];
	   	  RAW_DD_stereo_downmix3 = STEREO_DOWNMIX_MASK & SPI_data_buffer[49];
	   	  RAW_DD_lo_ro_center_mix3 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[49];
	   	  RAW_DD_lo_ro_surround_mix3 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[49];
	   	  }
	   if (RAW_extra_bitstream_mode2_3 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex3 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[64];
	   	  RAW_dolby_headphone3 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[64];
	   	  RAW_ad_converter3 = AD_CONVERTER_MASK & SPI_data_buffer[64];
	   	  RAW_dynamic_range_gain_exist3 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[64];
	   	  RAW_compression_gain_exist3 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[64];
	   	  RAW_dynamic_range_gain3 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[81];
	   	  RAW_compression_gain3 = COMPRESSION_GAIN_MASK & SPI_data_buffer[80];
	   	  }
	   if (RAW_audio_production_info3 != 0){
	   	  // audio production information
		  RAW_DD_mix_level3 = MIX_LEVEL_MASK & SPI_data_buffer[32];
	   	  RAW_DD_room_type3 = ROOM_TYPE_MASK & SPI_data_buffer[32];
	   	  }
	   }
	if (ProgramNumber == NO4){
	   RAW_DD_dialogue_normalization4 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[19];
	   RAW_dolby_bitstream_mode4 = BITSTREAM_MODE_MASK & SPI_data_buffer[18];
	   RAW_center_mixlevel4 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[18];
	   RAW_surround_mixlevel4 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[18];
	   RAW_rf_overmodulation4 = RF_OVERMODULATION_MASK & SPI_data_buffer[35];
	   RAW_dolby_surround_mode4 = SURROUND_MODE_MASK & SPI_data_buffer[35];
	    
	   RAW_begin_gain4_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[98];
	   RAW_begin_gain4_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[99];
	   
	   RAW_end_gain4_1 = END_GAIN_MASK1 & SPI_data_buffer[116];
	   RAW_end_gain4_2 = END_GAIN_MASK2 & SPI_data_buffer[117];
	   
	   RAW_extra_bitstream_mode1_4 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[50];
	   RAW_extra_bitstream_mode2_4 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[66];
	   RAW_audio_production_info4 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[34];
  
   	   RAW_original_bitstream4 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[67];
	   RAW_copyright4 = COPYRIGHT_MASK & SPI_data_buffer[67];
	   RAW_DC_highpass_filter4 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[67];
	   RAW_bandwidth_lowpass_filter4 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	   RAW_LFE_lowpass_filter4 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[67];
	   RAW_surround_3db_attn4 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[67];
	   RAW_surround_90_phase_shift4 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[67];
	   	  
	   if (RAW_extra_bitstream_mode1_4 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix4 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[50];
	   	  RAW_DD_lt_rt_center_mix4 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[50];
	   	  RAW_DD_stereo_downmix4 = STEREO_DOWNMIX_MASK & SPI_data_buffer[51];
	   	  RAW_DD_lo_ro_center_mix4 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[51];
	   	  RAW_DD_lo_ro_surround_mix4 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[51];
	   	  }
	   if (RAW_extra_bitstream_mode2_4 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex4 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[66];
	   	  RAW_dolby_headphone4 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[66];
	   	  RAW_ad_converter4 = AD_CONVERTER_MASK & SPI_data_buffer[66];
	   	  RAW_dynamic_range_gain_exist4 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[66];
	   	  RAW_compression_gain_exist4 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[66];
	   	  RAW_dynamic_range_gain4 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[83];
	   	  RAW_compression_gain4 = COMPRESSION_GAIN_MASK & SPI_data_buffer[82];
	   	  }
	   if (RAW_audio_production_info4 != 0){
	   	  // audio production information
		  RAW_DD_mix_level4 = MIX_LEVEL_MASK & SPI_data_buffer[34];
	   	  RAW_DD_room_type4 = ROOM_TYPE_MASK & SPI_data_buffer[34];
	   	  }
	   }
	if (ProgramNumber == NO5){
	   RAW_DD_dialogue_normalization5 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[21];
	   RAW_dolby_bitstream_mode5 = BITSTREAM_MODE_MASK & SPI_data_buffer[20];
	   RAW_center_mixlevel5 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[20];
	   RAW_surround_mixlevel5 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[20];
	   RAW_rf_overmodulation5 = RF_OVERMODULATION_MASK & SPI_data_buffer[37];
	   RAW_dolby_surround_mode5 = SURROUND_MODE_MASK & SPI_data_buffer[37];
	   
	   RAW_begin_gain5_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[100];
	   RAW_begin_gain5_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[101];
	   
	   RAW_end_gain5_1 = END_GAIN_MASK1 & SPI_data_buffer[118];
	   RAW_end_gain5_2 = END_GAIN_MASK2 & SPI_data_buffer[119];
	   
	   RAW_audio_production_info5 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[36];
	   RAW_extra_bitstream_mode1_5 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[52];
	   RAW_extra_bitstream_mode2_5 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[68];
	   
	   RAW_original_bitstream5 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[69];
	   RAW_copyright5 = COPYRIGHT_MASK & SPI_data_buffer[69];
	   RAW_DC_highpass_filter5 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[69];
	   RAW_bandwidth_lowpass_filter5 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	   RAW_LFE_lowpass_filter5 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[69];
	   RAW_surround_3db_attn5 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[69];
	   RAW_surround_90_phase_shift5 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[69];
	   
	   if (RAW_extra_bitstream_mode1_5 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix5 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[52];
	   	  RAW_DD_lt_rt_center_mix5 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[52];
	   	  RAW_DD_stereo_downmix5 = STEREO_DOWNMIX_MASK & SPI_data_buffer[53];
	   	  RAW_DD_lo_ro_center_mix5 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[53];
	   	  RAW_DD_lo_ro_surround_mix5 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[53];
	   	  }
	   if (RAW_extra_bitstream_mode2_5 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex5 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[68];
	   	  RAW_dolby_headphone5 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[68];
	   	  RAW_ad_converter5 = AD_CONVERTER_MASK & SPI_data_buffer[68];
	   	  RAW_dynamic_range_gain_exist5 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[68];
	   	  RAW_compression_gain_exist5 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[68];
	   	  RAW_dynamic_range_gain5 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[85];
	   	  RAW_compression_gain5 = COMPRESSION_GAIN_MASK & SPI_data_buffer[84];
	   	  }
	   if (RAW_audio_production_info5 != 0){
	   	  // audio production information
		  RAW_DD_mix_level5 = MIX_LEVEL_MASK & SPI_data_buffer[36];
	   	  RAW_DD_room_type5 = ROOM_TYPE_MASK & SPI_data_buffer[36];
	   	  }
	   }
	if (ProgramNumber == NO6){
	   RAW_DD_dialogue_normalization6 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[23];
	   RAW_dolby_bitstream_mode6 = BITSTREAM_MODE_MASK & SPI_data_buffer[22];
	   RAW_center_mixlevel6 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[22];
	   RAW_surround_mixlevel6 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[22];
	   RAW_rf_overmodulation6 = RF_OVERMODULATION_MASK & SPI_data_buffer[39];
	   RAW_dolby_surround_mode6 = SURROUND_MODE_MASK & SPI_data_buffer[39];
	   
	   RAW_begin_gain6_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[102];
	   RAW_begin_gain6_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[103];
	   
	   RAW_end_gain6_1 = END_GAIN_MASK1 & SPI_data_buffer[120];
	   RAW_end_gain6_2 = END_GAIN_MASK2 & SPI_data_buffer[121];
	   
	   RAW_audio_production_info6 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[38];
	   RAW_extra_bitstream_mode1_6 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[54];
	   RAW_extra_bitstream_mode2_6 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[70];
	   
	   RAW_original_bitstream6 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[71];
	   RAW_copyright6 = COPYRIGHT_MASK & SPI_data_buffer[71];
	   RAW_DC_highpass_filter6 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[71];
	   RAW_bandwidth_lowpass_filter6 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	   RAW_LFE_lowpass_filter6 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[71];
	   RAW_surround_3db_attn6 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[71];
	   RAW_surround_90_phase_shift6 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[71];
		
	   if (RAW_extra_bitstream_mode1_6 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix6 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[54];
	   	  RAW_DD_lt_rt_center_mix6 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[54];
	   	  RAW_DD_stereo_downmix6 = STEREO_DOWNMIX_MASK & SPI_data_buffer[55];
	   	  RAW_DD_lo_ro_center_mix6 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[55];
	   	  RAW_DD_lo_ro_surround_mix6 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[55];
	   	  }
	   if (RAW_extra_bitstream_mode2_6 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex6 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[70];
	   	  RAW_dolby_headphone6 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[70];
	   	  RAW_ad_converter6 = AD_CONVERTER_MASK & SPI_data_buffer[70];
	   	  RAW_dynamic_range_gain_exist6 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[70];
	   	  RAW_compression_gain_exist6 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[70];
	   	  RAW_dynamic_range_gain6 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[87];
	   	  RAW_compression_gain6 = COMPRESSION_GAIN_MASK & SPI_data_buffer[86];
	   	  }
	   if (RAW_audio_production_info6 != 0){
	   	  // audio production information
		  RAW_DD_mix_level6 = MIX_LEVEL_MASK & SPI_data_buffer[38];
	   	  RAW_DD_room_type6 = ROOM_TYPE_MASK & SPI_data_buffer[38];
	   	  }
	   }
	if (ProgramNumber == NO7){
	   RAW_DD_dialogue_normalization7 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[25];
	   RAW_dolby_bitstream_mode7 = BITSTREAM_MODE_MASK & SPI_data_buffer[24];
	   RAW_center_mixlevel7 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[24];
	   RAW_surround_mixlevel7 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[24];
	   RAW_rf_overmodulation7 = RF_OVERMODULATION_MASK & SPI_data_buffer[41];
	   RAW_dolby_surround_mode7 = SURROUND_MODE_MASK & SPI_data_buffer[41];
	   
	   RAW_begin_gain7_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[104];
	   RAW_begin_gain7_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[105];
	   
	   RAW_end_gain7_1 = END_GAIN_MASK1 & SPI_data_buffer[122];
	   RAW_end_gain7_2 = END_GAIN_MASK2 & SPI_data_buffer[123];
	   
	   RAW_audio_production_info7 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[40];
	   RAW_extra_bitstream_mode1_7 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[56];
	   RAW_extra_bitstream_mode2_7 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[72];
	   
	   RAW_original_bitstream7 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[73];
	   RAW_copyright7 = COPYRIGHT_MASK & SPI_data_buffer[73];
	   RAW_DC_highpass_filter7 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[73];
	   RAW_bandwidth_lowpass_filter7 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	   RAW_LFE_lowpass_filter7 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[73];
	   RAW_surround_3db_attn7 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[73];
	   RAW_surround_90_phase_shift7 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[73];
	   
	   if (RAW_extra_bitstream_mode1_7 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix7 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[56];
	   	  RAW_DD_lt_rt_center_mix7 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[56];
	   	  RAW_DD_stereo_downmix7 = STEREO_DOWNMIX_MASK & SPI_data_buffer[57];
	   	  RAW_DD_lo_ro_center_mix7 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[57];
	   	  RAW_DD_lo_ro_surround_mix7 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[57];
	   	  }
	  if (RAW_extra_bitstream_mode2_7 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex7 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[72];
	   	  RAW_dolby_headphone7 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[72];
	   	  RAW_ad_converter7 = AD_CONVERTER_MASK & SPI_data_buffer[72];
	   	  RAW_dynamic_range_gain_exist7 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[72];
	   	  RAW_compression_gain_exist7 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[72];
	   	  RAW_dynamic_range_gain7 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[89];
	   	  RAW_compression_gain7 = COMPRESSION_GAIN_MASK & SPI_data_buffer[88];
	   	  }
	    if (RAW_audio_production_info7 != 0){
	   	  // audio production information
		  RAW_DD_mix_level7 = MIX_LEVEL_MASK & SPI_data_buffer[40];
	   	  RAW_DD_room_type7 = ROOM_TYPE_MASK & SPI_data_buffer[40];
	   	  }
	   }
	if (ProgramNumber == NO8){
	   RAW_DD_dialogue_normalization8 = DIALOGUE_NORMALIZATION_MASK & SPI_data_buffer[27];
	   RAW_dolby_bitstream_mode8 = BITSTREAM_MODE_MASK & SPI_data_buffer[26];
	   RAW_center_mixlevel8 = CENTER_MIXLEVEL_MASK & SPI_data_buffer[26];
	   RAW_surround_mixlevel8 = SURROUND_MIXLEVEL_MASK & SPI_data_buffer[26];
	   RAW_rf_overmodulation8 = RF_OVERMODULATION_MASK & SPI_data_buffer[43];
	   RAW_dolby_surround_mode8 = SURROUND_MODE_MASK & SPI_data_buffer[43];
	   
	   RAW_begin_gain8_1 = BEGIN_GAIN_MASK1 & SPI_data_buffer[106];
	   RAW_begin_gain8_2 = BEGIN_GAIN_MASK2 & SPI_data_buffer[107];
	   
	   RAW_end_gain8_1 = END_GAIN_MASK1 & SPI_data_buffer[124];
	   RAW_end_gain8_2 = END_GAIN_MASK2 & SPI_data_buffer[125];
	   
	   RAW_audio_production_info8 = AUDIO_PRODUCTION_MASK & SPI_data_buffer[42];
	   RAW_extra_bitstream_mode1_8 = EXTRA_BITSTREAM1_MASK & SPI_data_buffer[58];
	   RAW_extra_bitstream_mode2_8 = EXTRA_BITSTREAM2_MASK & SPI_data_buffer[74];
	   
	   RAW_original_bitstream8 = ORIGINAL_BITSTREAM_MASK & SPI_data_buffer[75];
	   RAW_copyright8 = COPYRIGHT_MASK & SPI_data_buffer[75];
	   RAW_DC_highpass_filter8 = DC_HIGHPASS_FILTER_MASK & SPI_data_buffer[75];
	   RAW_bandwidth_lowpass_filter8 = BANDWIDTH_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	   RAW_LFE_lowpass_filter8 = LFE_LOWPASS_FILTER_MASK & SPI_data_buffer[75];
	   RAW_surround_3db_attn8 = SURROUND_3DB_ATTN_MASK & SPI_data_buffer[75];
	   RAW_surround_90_phase_shift8 = SURROUND_90_PHASE_SHIFT_MASK & SPI_data_buffer[75];
	   
	   if (RAW_extra_bitstream_mode1_8 != 0){
	   	  // bitstream information
		  RAW_DD_lt_rt_surround_mix8 = LT_RT_SURROUND_MIX_MASK & SPI_data_buffer[58];
	   	  RAW_DD_lt_rt_center_mix8 = LT_RT_CENTER_MIX_MASK & SPI_data_buffer[58];
	   	  RAW_DD_stereo_downmix8 = STEREO_DOWNMIX_MASK & SPI_data_buffer[59];
	   	  RAW_DD_lo_ro_center_mix8 = LO_RO_CENTER_MIX_MASK & SPI_data_buffer[59];
	   	  RAW_DD_lo_ro_surround_mix8 = LO_RO_SURROUND_MIX_MASK & SPI_data_buffer[59];
	   	  }
	   if (RAW_extra_bitstream_mode2_8 != 0){
	   	  // bitstream #2 information
		  RAW_dolby_surround_ex8 = DOLBY_SURROUND_EX_MASK & SPI_data_buffer[74];
	   	  RAW_dolby_headphone8 = DOLBY_HEADPHONE_MASK & SPI_data_buffer[74];
	   	  RAW_ad_converter8 = AD_CONVERTER_MASK & SPI_data_buffer[74];
	   	  RAW_dynamic_range_gain_exist8 = DYNAMIC_RANGE_GAIN_EXIST_MASK & SPI_data_buffer[74];
	   	  RAW_compression_gain_exist8 = COMPRESSION_GAIN_EXIST_MASK & SPI_data_buffer[74];
	   	  RAW_dynamic_range_gain8 = DYNAMIC_RANGE_GAIN_MASK & SPI_data_buffer[91];
	   	  RAW_compression_gain8 = COMPRESSION_GAIN_MASK & SPI_data_buffer[90];
	   	  }
	    if (RAW_audio_production_info8 != 0){
	   	  // audio production information
		  RAW_DD_mix_level8 = MIX_LEVEL_MASK & SPI_data_buffer[42];
	   	  RAW_DD_room_type8 = ROOM_TYPE_MASK & SPI_data_buffer[42];
	   	  }
	   }
	   
	RAW_DD_description1 = DESCRIPTION_MASK & SPI_data_buffer[4];
	RAW_DD_description2 = DESCRIPTION_MASK & SPI_data_buffer[5];
	RAW_DD_description3 = DESCRIPTION_MASK & SPI_data_buffer[6];
	RAW_DD_description4 = DESCRIPTION_MASK & SPI_data_buffer[7];
	RAW_DD_description5 = DESCRIPTION_MASK & SPI_data_buffer[8];
	RAW_DD_description6 = DESCRIPTION_MASK & SPI_data_buffer[9];
	RAW_DD_description7 = DESCRIPTION_MASK & SPI_data_buffer[10];
	RAW_DD_description8 = DESCRIPTION_MASK & SPI_data_buffer[11];

	
 	buffer_full = NO;
	buffer_count++;
	
	SPI_enable();
	}
}
/****************************************************************/
void Metadata_translation(void)
{
 Dolby_Bitstream_Format_Conversion();
 Dolby_Program_Configuration_Conversion();
 Dolby_Digital_Program_Configuration_Conversion();
 Dolby_Digital_Data_Rate_Conversion();
 Dolby_Frame_Rate_Conversion();
 dolby_samplerate = Dolby_SampleRate_Conversion(RAW_dolby_samplerate);
 bit_depth = RAW_bitstream_format;
 
 if (ProgramNumber == NO1){
 	Dolby_Dialogue_Normalization_Conversion1();
 	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel1);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel1);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode1);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode1);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation1);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain1_1, RAW_begin_gain1_2);
	end_gain = End_Gain_Conversion(RAW_end_gain1_1, RAW_end_gain1_2);
	
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream1);
	copyright = Copyright_Conversion(RAW_copyright1);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter1);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter1);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter1);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn1);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift1);
	   
	if (RAW_extra_bitstream_mode1_1 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix1);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix1);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix1);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix1);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix1);
		  }
	   else{
	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_1 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex1);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone1);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter1);
	   if (RAW_dynamic_range_gain_exist1 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain1);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
	   
	   if (RAW_compression_gain_exist1 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain1);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	   
	if (RAW_audio_production_info1 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level1);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type1);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }	
	}
 if (ProgramNumber == NO2){
 	Dolby_Dialogue_Normalization_Conversion2();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel2);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel2);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode2);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode2);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation2);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain2_1, RAW_begin_gain2_2);
	end_gain = End_Gain_Conversion(RAW_end_gain2_1, RAW_end_gain2_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream2);
	copyright = Copyright_Conversion(RAW_copyright2);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter2);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter2);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter2);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn2);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift2);
	 
	
	if (RAW_extra_bitstream_mode1_2 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix2);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix2);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix2);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix2);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix2);
		  }
	   else{
	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_2 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex2);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone2);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter2);
	   if (RAW_dynamic_range_gain_exist2 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain2);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist2 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain2);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	   
	if (RAW_audio_production_info2 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level2);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type2);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 if (ProgramNumber == NO3){
 	Dolby_Dialogue_Normalization_Conversion3();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel3);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel3);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode3);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode3);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation3);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain3_1, RAW_begin_gain3_2);
	end_gain = End_Gain_Conversion(RAW_end_gain3_1, RAW_end_gain3_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream3);
	copyright = Copyright_Conversion(RAW_copyright3);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter3);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter3);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter3);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn3);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift3);
	   
	if (RAW_extra_bitstream_mode1_3 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix3);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix3);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix3);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix3);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix3);
	   	  }
	   else{
	   	  DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }	
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_3 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex3);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone3);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter3);
	   if (RAW_dynamic_range_gain_exist3 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain3);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist3 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain3);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	if (RAW_audio_production_info3 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level3);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type3);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	
	}
 if (ProgramNumber == NO4){
 	Dolby_Dialogue_Normalization_Conversion4();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel4);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel4);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode4);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode4);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation4);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain4_1, RAW_begin_gain4_2);
	end_gain = End_Gain_Conversion(RAW_end_gain4_1, RAW_end_gain4_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream4);
	copyright = Copyright_Conversion(RAW_copyright4);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter4);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter4);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter4);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn4);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift4);
	   
	if (RAW_extra_bitstream_mode1_4 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix4);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix4);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix4);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix4);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix4);
		  }
	   else{
	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_4 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex4);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone4);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter4);
	   if (RAW_dynamic_range_gain_exist4 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain4);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist4 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain4);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	
	if (RAW_audio_production_info4 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level4);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type4);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 if (ProgramNumber == NO5){
 	Dolby_Dialogue_Normalization_Conversion5();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel5);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel5);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode5);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode5);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation5);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain5_1, RAW_begin_gain5_2);
	end_gain = End_Gain_Conversion(RAW_end_gain5_1, RAW_end_gain5_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream5);
	copyright = Copyright_Conversion(RAW_copyright5);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter5);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter5);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter5);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn5);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift5);
	   
	if (RAW_extra_bitstream_mode1_5 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix5);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix5);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix5);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix5);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix5);
	   	  }
	   else{
	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_5 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex5);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone5);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter5);
	   if (RAW_dynamic_range_gain_exist5 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain5);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist5 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain5);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	   
	if (RAW_audio_production_info5 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level5);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type5);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 if (ProgramNumber == NO6){
 	Dolby_Dialogue_Normalization_Conversion6();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel6);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel6);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode6);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode6);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation6);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain6_1, RAW_begin_gain6_2);
	end_gain = End_Gain_Conversion(RAW_end_gain6_1, RAW_end_gain6_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream6);
	copyright = Copyright_Conversion(RAW_copyright6);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter6);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter6);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter6);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn6);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift6);
	   
	if (RAW_extra_bitstream_mode1_6 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix6);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix6);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix6);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix6);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix6);
		  }
	   else{
	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_6 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex6);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone6);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter6);
	   if (RAW_dynamic_range_gain_exist6 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain6);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist6 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain6);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	if (RAW_audio_production_info6 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level6);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type6);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 if (ProgramNumber == NO7){
 	Dolby_Dialogue_Normalization_Conversion7();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel7);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel7);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode7);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode7);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation7);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain7_1, RAW_begin_gain7_2);
	end_gain = End_Gain_Conversion(RAW_end_gain7_1, RAW_end_gain7_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream7);
	copyright = Copyright_Conversion(RAW_copyright7);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter7);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter7);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter7);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn7);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift7);
	   
	if (RAW_extra_bitstream_mode1_7 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix7);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix7);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix7);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix7);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix7);
	   	  }
	   else{
	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_7 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex7);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone7);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter7);
	   if (RAW_dynamic_range_gain_exist7 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain7);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist7 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain7);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	   
	if (RAW_audio_production_info7 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level7);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type7);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 if (ProgramNumber == NO8){
 	Dolby_Dialogue_Normalization_Conversion8();
	center_mixlevel = Center_Mixlevel_Conversion(RAW_center_mixlevel8);
	surround_mixlevel = Surround_Mixlevel_Conversion(RAW_surround_mixlevel8);
	dolby_bitstream_mode = Dolby_Bitstream_Conversion(RAW_dolby_bitstream_mode8);
	dolby_surround_mode = Dolby_Surround_Conversion(RAW_dolby_surround_mode8);
	rf_overmodulation = RF_Overmodulation_Conversion(RAW_rf_overmodulation8);
	begin_gain = Begin_Gain_Conversion(RAW_begin_gain8_1, RAW_begin_gain8_2);
	end_gain = End_Gain_Conversion(RAW_end_gain8_1, RAW_end_gain8_2);
	original_bitstream = Original_Bitstream_Conversion(RAW_original_bitstream8);
	copyright = Copyright_Conversion(RAW_copyright8);
	DC_highpass_filter = DC_Highpass_Filter_Conversion(RAW_DC_highpass_filter8);
	bandwidth_lowpass_filter = Bandwidth_Lowpass_Filter_Conversion(RAW_bandwidth_lowpass_filter8);
	LFE_lowpass_filter = LFE_Lowpass_Filter_Conversion(RAW_LFE_lowpass_filter8);
	surround_3db_attn = Surround_3db_Attn_Conversion(RAW_surround_3db_attn8);
	surround_90_phase_shift = Surround_Phase_Shift_Conversion(RAW_surround_90_phase_shift8);
	   
	if (RAW_extra_bitstream_mode1_8 != 0){
	   DD_stereo_downmix = Dolby_Stereo_Downmix_Conversion(RAW_DD_stereo_downmix8);
	   if (DD_stereo_downmix != 0){
	   	  DD_lt_rt_surround_mix = Dolby_Lt_Rt_Surround_Conversion(RAW_DD_lt_rt_surround_mix8);
	   	  DD_lt_rt_center_mix = Dolby_Lt_Rt_Center_Conversion(RAW_DD_lt_rt_center_mix8);
	   	  DD_lo_ro_center_mix = Dolby_Lo_Ro_Center_Conversion(RAW_DD_lo_ro_center_mix8);
	   	  DD_lo_ro_surround_mix = Dolby_Lo_Ro_Surround_Conversion(RAW_DD_lo_ro_surround_mix8);
		  }
	   else{
	      DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   	  DD_lt_rt_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_center_mix = NOT_AVAILABLE;
	   	  DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   	  }
	   }
	else{
	   DD_lt_rt_surround_mix = NOT_AVAILABLE;
	   DD_lt_rt_center_mix = NOT_AVAILABLE;
	   DD_stereo_downmix = NOT_AVAILABLE;
	   DD_lo_ro_center_mix = NOT_AVAILABLE;
	   DD_lo_ro_surround_mix = NOT_AVAILABLE;
	   }
	   
	if (RAW_extra_bitstream_mode2_8 != 0){
	   dolby_surround_ex = Dolby_Surround_Ex_Conversion(RAW_dolby_surround_ex8);
	   dolby_headphone = Dolby_Headphone_Conversion(RAW_dolby_headphone8);
	   ad_converter = AD_Converter_Conversion(RAW_ad_converter8);
	   if (RAW_dynamic_range_gain_exist8 != 0)
	   	  dynamic_range_gain = Dynamic_Range_Gain_Conversion(RAW_dynamic_range_gain8);
	   else
	   	  dynamic_range_gain = NOT_AVAILABLE;
		  
	   if (RAW_compression_gain_exist8 != 0)
	   	  compression_gain = Compression_Gain_Conversion(RAW_compression_gain8);
	   else
	   	  compression_gain = NOT_AVAILABLE;
	   }
	else{
	   dolby_surround_ex = NOT_AVAILABLE;
	   dolby_headphone = NOT_AVAILABLE;
	   ad_converter = NOT_AVAILABLE;
	   dynamic_range_gain = NOT_AVAILABLE;
	   compression_gain = NOT_AVAILABLE;
	   }
	if (RAW_audio_production_info8 != 0){
	   mixlevel = Dolby_MixLevel_Conversion(RAW_DD_mix_level8);
	   room_type = Dolby_RoomType_Conversion(RAW_DD_room_type8);
	   }
	else{
	   mixlevel = NOT_AVAILABLE;
	   room_type = NOT_AVAILABLE;
	   }
	}
 
}
/****************************************************************/
// format =  1 (PCM), 2 (Dolby Digital), 3 (Dolby E)
/****************************************************************/
void Dolby_Bitstream_Format_Conversion(void)
{
 unsigned char data;
 
 if (mode == MODE1){
	if (lock_status == 0)
	   Dformat = 0;
	else{
	  switch(RAW_bitstream_format){
 	  	 case 0:					  //Dolby Digital 32 bit
	  	   Dformat = 2;			  
		   break;
	  	 case 0x10:					  //Dolby D 16-bit ch 1
	   	   Dformat = 2;			  
		   break;
	  	 case 0x20:					  //Dolby D 16-bit ch 2
	  	   Dformat = 2;			  
		   break;
	  	 case 0x30:					  //Dolby D 16-bit ch 1 & 2
	  	   Dformat = 2;			  
		   break;
	  	 case 0x40:					  //Dolby E 24-bit 
	  	   Dformat = 3;
		   break;
	  	 case 0x50:					  //Dolby E 20-bit 
	  	   Dformat = 3;
		   break;
	   	 case 0x60:					  //Dolby E 16-bit 
	  	   Dformat = 3;
		   break;
	  	 default:				  	  //PCM
	  	   Dformat = 1;
		   }
	 	}
	}
	
 else{
    if (multi_mode_active){
	   if (Astatus_mode2 == 0)
	   	  Dformat = 0;   //No Lock
	   else
	      Dformat = 1;   //PCM
	   }
	else{
	   if (Astatus == 0)
	   	  Dformat = 0;   //No Lock
	   else
	      Dformat = 1;   //PCM
	   }
	}
  
   
}
/****************************************************************/
void Dolby_Frame_Rate_Conversion(void)
{
 //if (update_dolby_frame_rate == YES){
 	if (Dformat == 3)	
	  frame_rate = RAW_dolby_frame_rate;
	else
	  frame_rate = 255;
	  
	  /*switch(RAW_dolby_frame_rate){
 	  	   case 0:					  //Non Dolby E
	  	   	break;
	  	   case 1:					  //NTSC film 23.98
	  	    break;
	  	   case 2:					  //film 24.00
	  	    break;
	  	   case 3:					  //PAL 25.00
	  	    break;
	  	   case 4:					  //NTSC 29.97
	  	    break;
	  	   default:				  	  //Other 30.00
	  	    NOP();
		    }
	}
   //update_dolby_frame_rate = NO;
   //}*/

}
/****************************************************************/
void Dolby_Program_Configuration_Conversion(void)
{
 //if (update_program_configuration == YES){
	if (Dformat == 3){
	   configuration = RAW_program_configuration;
	   //update_program_configuration = NO;
	   }
	//}
}
/****************************************************************/
void Dolby_Digital_Program_Configuration_Conversion(void)
{
 //if (update_DD_program_configuration == YES){
 	if (Dformat == 2){	// aslong as it is Dolby Digital
 		switch(RAW_DD_program_configuration){
 	  	   case 0x00:					  //1+1
	  	   		configuration = 0;
				break;
	  	   case 0x20:					  //1/0
	       		configuration = 1;
				break;
	  	   case 0x40:					  //2/0
	  	   		configuration = 2;
				break;
	  	   case 0x60:					  //3/0
	  	   		configuration = 3;
				if (RAW_LFE_configuration != 0)
  				   configuration = 12;
				break;
	  	   case 0x80:					  //2/1
	  	   		configuration = 4;
				if (RAW_LFE_configuration != 0)
  				   configuration = 11;
				break;
	  	   case 0xA0:					  //3/1
	  	   		configuration = 5;
				if (RAW_LFE_configuration != 0)
  				   configuration = 10;
				break;
	  	   case 0xC0:					  //2/2
	  	   		configuration = 6;
				if (RAW_LFE_configuration != 0)
  				   configuration = 9;
				break;
	  	   default:				  		  //3/2
	  	   		configuration = 7;
				if (RAW_LFE_configuration != 0)
				   configuration = 8;
				}
	   		//}
       //update_DD_program_configuration = NO;
	   //update_LFE_configuration = NO;
	   }
}
/****************************************************************/
void Dolby_Digital_Data_Rate_Conversion(void)
{
 if (Dformat == 2)
 	data_rate = RAW_dolby_digital_data_rate;
 else
 	data_rate = 255;
	
 /*if (audio_mode != 2){			//aslong as it is not Dolby E
 	switch(RAW_dolby_digital_data_rate){
 	  case 0:					  //32 kbps
	  	   break;
	  case 1:					  //40 kbps
	  	   break;
	  case 2:					  //48
	  	   break;
	  case 3:					  //56
	  	   break;
	  case 4:					  //64
	  	   break;
	  case 5:					  //80
	  	   break;
	  case 6:					  //96 kbps
	  	   break;
	  case 7:					  //112
	  	   break;
	  case 8:					  //128
	  	   break;
	  case 9:					  //160
	  	   break;
	  case 10:					  //192
	  	   break;
	  case 11:					  //224
	  	   break;
	  case 12:					  //256
	  	   break;
	  case 13:					  //320
	  	   break;
	  case 14:					  //384
	  	   break;
	  case 15:					  //448
	  	   break;
	  case 16:					  //512
	  	   break;
	  case 17:					  //576
	  	   break;
	   case 18:					  //640
	  	   break;
	  default:				  	  //NOT SPECIFIED
	  	   NOP();
		   }

	if (update_dolby_digital_data_rate == YES){
 	   update_dolby_digital_data_rate = NO;
	   //update_lcd = YES;
	   }*/

}
/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion1(void)
{
 	//if (update_dialogue_normalization1 == YES){
 	   dialnorm1 = RAW_DD_dialogue_normalization1;
	   dialnorm = dialnorm1;
	   //update_dialogue_normalization1 = NO;
	   //}

}
/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion2(void)
{
 	//if (update_dialogue_normalization2 == YES){
 	   dialnorm2 = RAW_DD_dialogue_normalization2;
	   dialnorm = dialnorm2;
	   //update_dialogue_normalization2 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion3(void)
{
 	//if (update_dialogue_normalization3 == YES){
 	   dialnorm3 = RAW_DD_dialogue_normalization3;
	   dialnorm = dialnorm3;
	   //update_dialogue_normalization3 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion4(void)
{
 	//if (update_dialogue_normalization4 == YES){
 	   dialnorm4 = RAW_DD_dialogue_normalization4;
	   dialnorm = dialnorm4;
	   //update_dialogue_normalization4 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion5(void)
{
 	//if (update_dialogue_normalization5 == YES){
 	   dialnorm5 = RAW_DD_dialogue_normalization5;
	   dialnorm = dialnorm5;
	   //update_dialogue_normalization5 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion6(void)
{
 	//if (update_dialogue_normalization6 == YES){
 	   dialnorm6 = RAW_DD_dialogue_normalization6;
	   dialnorm = dialnorm6;
	   //update_dialogue_normalization6 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion7(void)
{
 	//if (update_dialogue_normalization7 == YES){
 	   dialnorm7 = RAW_DD_dialogue_normalization7;
	   dialnorm = dialnorm7;
	   //update_dialogue_normalization7 = NO;
	   //}

}/****************************************************************/
void Dolby_Dialogue_Normalization_Conversion8(void)
{
 	//if (update_dialogue_normalization8 == YES){
 	   dialnorm8 = RAW_DD_dialogue_normalization8;
	   dialnorm = dialnorm8;
	   //update_dialogue_normalization8 = NO;
	   //}

}
/****************************************************************/
unsigned char Dolby_MixLevel_Conversion(unsigned char data)
{
	unsigned char data1;
	
	data = data >> 1;
	data1 = data + 80;
	 
    return data1;
}
/****************************************************************/
unsigned char Dolby_RoomType_Conversion(unsigned char data)
{
	unsigned char data1;
	
	data = data >> 6;
	data1 = data;
	 
    return data1;
}
/****************************************************************/
unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 3;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data1 >> 6;
 data = data1;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_SampleRate_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 6;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 3;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Surround_Ex_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 5;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Headphone_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 3;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char AD_Converter_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 2;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Original_Bitstream_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 6;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Copyright_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 5;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char DC_Highpass_Filter_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 4;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 3;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 2;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Surround_3db_Attn_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 1;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Surround_Phase_Shift_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dynamic_Range_Gain_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Compression_Gain_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Center_Mixlevel_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 2;
 data1 = data;
  
 return data1;
}
/****************************************************************/
unsigned char Surround_Mixlevel_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Bitstream_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 4;
 data1 = data;
 
 return data1;
}
/****************************************************************/
unsigned char Dolby_Surround_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 6;
 data1 = data;
 
 return data;
}
/****************************************************************/
unsigned char RF_Overmodulation_Conversion(unsigned char data)
{
 unsigned char data1=0;
 
 data = data >> 7;
 data1 = data;
 
 return data;
}
/****************************************************************/
unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2)
{
 unsigned int data3=0;
 
 data3 = data1;
 data3 = data3 << 8;
 data3 = data3 | data2;
 
 return data3;
}
/*****************************************************************/
unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2)
{
 unsigned int data3=0;
 
 data3 = data1;
 data3 = data3 << 8;
 data3 = data3 | data2;
 
 return data3;
}
/************* END OF THE DOLBY METADATA ROUTINES ****************/
/*****************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/**************************************************************/
void TRANSLATE_AUDIO_INPUT_TYPE(void)
{
 unsigned char i;
 
 i = INVERT_DATA(Astatus);					// invert status register
 i = i & Adata;								// 1 = DATA, 0 = PCM
 PORTC = PORTC & ((CS8416_AUDIO_TYPE_MASK | i) | GROUP_SELECT_CNTRL_DATA_MASK);
 
 
 //PORTC = PORTC | i;
}
/*****************************************************************/
unsigned char ISOLATE_INPUT_STATUS(unsigned char data)
{
 data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
  
 //if (mode == MODE2){
 //	data = data & INPUT_MASK_MODE2;
//	}
// else if ((mode == MODE6) && ((input_type == SDI12) || (input_type == SDI34))){
//    //data = data & (INPUT1_MASK || INPUT2_MASK || INPUT3_MASK || INPUT4_MASK);		// need to isolate for input1 and input2
//	data = data & INPUT_MASK_MODE2;
//	}	
/* if (mode == MODE6){
 	data = data & INPUT_MASK_MODE2;
	}
 else{*/
 	
	if (input == NO1)
 	   data = data & INPUT1_MASK;		// need to isolate for input1
    if (input == NO2)
 	   data = data & INPUT2_MASK;		// need to isolate for input2
    if (input == NO3)
 	   data = data & INPUT3_MASK;		// need to isolate for input3
    if (input == NO4)
 	   data = data & INPUT4_MASK;		// need to isolate for input4
//	}
	
 return data;
}
/*****************************************************************/
unsigned char ISOLATE_INPUT_STATUS_MODE2(unsigned char data)
{
 if (mode == MODE2){
  data = INVERT_DATA(data);			// from the CS8416 locked = 0, not locked = 1
  if (multi_mode == 1)
  	 data = data & 0x07;
  else if (multi_mode == 2)
  	 data = data & 0xE0;
  }
 
 return data;
}
/*****************************************************************/
void TRANSLATE_AUDIO_REFERENCE_INPUT(void)
{
 if (reference == INTERNAL)
  	CS8416_write5(0x04,0x80); 		// internal reference
 if (reference == AES75)
 	CS8416_write5(0x04,0x88); 		// AES75 reference
 if (reference == AES110)
 	CS8416_write5(0x04,0x92); 		// AES110 reference
}
/*****************************************************************/
/* 			EEPROM FUNCTIONS									 */
/*****************************************************************/
void DATA_initialization(void)
{
 unsigned char i;
 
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
	   
 ALTERA_BUFFER_in[0] = ALIGNED_DATA0;
 ALTERA_BUFFER_in[1] = ALIGNED_DATA1;
 ALTERA_BUFFER_in[2] = ALIGNED_DATA2;
 ALTERA_BUFFER_in[3] = ALIGNED_DATA3;
 
}
/*************************************************************/
void SAVE_MIX_IN_EEPROM(void)
{
 if ((save_data == YES) && (preset_gain_receive != YES)){
 	UART0_disable();
	SPI_disable();
	
 	save_data = NO;
    current_preset = NO_PRESET;
	
 	if (save_preset == PRESETA){
  	   // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
   	   while (EEPROMwrite(KEY_ADDRESS, KEY))
			WDR();
	   WDR();
	   SAVE(mix_channelsA_Ldata, mix_channelsA_Rdata, mix_gainA, mix_gainA_R);
	   }
	   
 	else if (save_preset == PRESETB){
       // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
  	   while (EEPROMwrite(KEY_ADDRESS-1, KEY))
			WDR();
	   WDR();
	   SAVE(mix_channelsB_Ldata, mix_channelsB_Rdata, mix_gainB, mix_gainB_R);
	   }
	   
 	else if (save_preset == PRESETC){
       // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
       while (EEPROMwrite(KEY_ADDRESS-2, KEY))
			WDR();
	   WDR();
	   SAVE(mix_channelsC_Ldata, mix_channelsC_Rdata, mix_gainC, mix_gainC_R);
	   }
	   
 	else if (save_preset == PRESETD){
       // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
       while (EEPROMwrite(KEY_ADDRESS-3, KEY))
			WDR();
	   WDR();
	   SAVE(mix_channelsD_Ldata, mix_channelsD_Rdata, mix_gainD, mix_gainD_R);
	   }
	   
	UART0_enable();
	SPI_enable();
	
 	}
}
/*************************************************************/
void SAVE(unsigned char data1, unsigned char data2, unsigned char *data3, unsigned char *data4)
{
 int index = 0;
  
 	while (EEPROMwrite((save_preset*18)+index+1, data1))
		WDR();
		
	// clear watchdog timer, just in case
 	WDR();
 	index++;
	
 	while (EEPROMwrite((save_preset*18)+index+1, data2))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	index++;
	
 while (index < 10){
 	while (EEPROMwrite((save_preset*18)+index+1, *data3))
		WDR();
	 
	// clear watchdog timer, just in case
	WDR();
	
	index++;
	data3++;
	}
 
 while (index < 18){
 	while (EEPROMwrite((save_preset*18)+index+1, *data4))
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
 
 UART0_disable();
 SPI_disable();
	
 data = EEPROMread(KEY_ADDRESS);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	index = 1;
	mix_channelsA_Ldata = EEPROMread(index);
	// clear watchdog timer, just in case
 	index++;
	WDR();
	
	mix_channelsA_Rdata = EEPROMread(index);
	index++;
	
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
	index = 19;
	mix_channelsB_Ldata = EEPROMread(index);
	// clear watchdog timer, just in case
 	index++;
	WDR();
	
	mix_channelsB_Rdata = EEPROMread(index);
	index++;
	
	array_index = 0;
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
	index = 37;
	mix_channelsC_Ldata = EEPROMread(index);
	// clear watchdog timer, just in case
 	index++;
	WDR();
	
	mix_channelsC_Rdata = EEPROMread(index);
	index++;
	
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
   	 index = 55;
	 mix_channelsD_Ldata = EEPROMread(index);
	// clear watchdog timer, just in case
 	index++;
	WDR();
	
	mix_channelsD_Rdata = EEPROMread(index);
	index++;
		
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
	
  UART0_enable();
  SPI_enable();
	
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
void SAVE_MODE_IN_EEPROM(void)
{
 
 UART0_disable();
 SPI_disable();
 
 // Store key information, if startup does not read 0xAA at address 64 do not allow information to be read from EEPROM
   	while (EEPROMwrite(KEY_ADDRESS_MODE, KEY))
		WDR();
	
	WDR();
 	SAVE_DATA(MODE_ADDRESS, mode);
	WDR();
	SAVE_DATA(OUTPUT_ADDRESS, output);
	WDR();
	SAVE_DATA(DIALNORM_ADDRESS, dialnorm_enabled);
	WDR();
	SAVE_DATA(SPEAKER_ADDRESS, speaker_enabled);
	WDR();
	SAVE_DATA(OUTPUT4_ADDRESS, output4_settings);
	WDR();
	SAVE_DATA(REFERENCE_ADDRESS, reference);
	WDR();
	SAVE_DATA(CALIBRATION_ADDRESS, calibration);
	WDR();
			
 UART0_enable();
 SPI_enable();
 	
}
/*************************************************************/
void SAVE_DATA(unsigned char address1, unsigned char data1)
{
 while (EEPROMwrite(address1, data1))
	WDR();
}
/*************************************************************/
void RECALL_MODE_FROM_EEPROM(void)
{
 unsigned char data;
 
 UART0_disable();
 SPI_disable();
	
 data = EEPROMread(KEY_ADDRESS_MODE);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	mode = EEPROMread(MODE_ADDRESS);
	//setup_temp_mode = mode;
	WDR();
	output = EEPROMread(OUTPUT_ADDRESS);
	WDR();
	dialnorm_enabled = EEPROMread(DIALNORM_ADDRESS);
	WDR();
	speaker_enabled = EEPROMread(SPEAKER_ADDRESS);
	WDR();
	output4_settings = EEPROMread(OUTPUT4_ADDRESS);
	WDR();
	reference = EEPROMread(REFERENCE_ADDRESS);
	WDR();
	input_type = EEPROMread(SOURCE_ADDRESS);
	WDR();
	calibration = EEPROMread(CALIBRATION_ADDRESS);
	WDR();
	}

 UART0_enable();
 SPI_enable();
	
}
/*****************************************************************/
void CALIBRATION_SETUP(void)
{

 //calibration_data = calibration;
 
 switch(calibration){
  case 39:			  	// -22 reference
  	   calibration_data = 0;
	   break;
  case 41:	 			// -20
  	   calibration_data = 1;
	   break;
  case 43:	 			// -18
  	   calibration_data = 2;
	   break;
  case 45:	 			// -16
  	   calibration_data = 3;
	   break;
  case 47:	 			// -14
  	   calibration_data = 4;
	   break;
  case 49:	 			// -12
  	   calibration_data = 5;
	   break;
  case 51:	 			// -10
  	   calibration_data = 6;
	   break;
  default:	 
  	   NOP();
	   }
} 
/*************************************************************/
void ANALOG_CHECK(void)
{
 if ((PORTF & BIT3) == 0)
 	analog_available = YES;
 else
 	 analog_available = NO;
}

/*****************************************************************/
/*			MAIN PROGRAM STARTS HERE							 */
/*****************************************************************/
void main()
{
 	initialization();
 	
	PORTG &= ~BIT0;  //HOLD THE TDM FSYNCH LOW
	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	wait_ms(500);
	wait_ms(500);
	wait_ms(500);
	
	CONFIGURE_ALTERA();
	//LOAD_ALTERA();
/*	//initialize the audio reciever
 	init_CS8416();
 	//initialize the DSP
	RESET_SHARC();*/
	//RECALL_MODE_FROM_EEPROM();
	//RECALL_MIX_FROM_EEPROM();
	
	ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	
	//initialize the audio reciever
 	init_CS8416();
 	//initialize the DSP
	RESET_SHARC();
    
	PORTG |= BIT0;  //ALLOW THE TDM FSYNCH TO FUNCTION
				
   while(1)
   {
      WDR();
			
	  // These are routines that deal with the CS8416
			
   	  Astatus = CS8416_READ_LOCK_ALL();
	  RESET_CS8416_REF();								// reset the CS8416 if reacquired lock
	  Adata = Astatus;
	  TRANSLATE_AUDIO_INPUT_TYPE();
	  Astatus_mode2 = ISOLATE_INPUT_STATUS_MODE2(Astatus);
	  Astatus = ISOLATE_INPUT_STATUS(Astatus);
	  TRANSLATE_AUDIO_REFERENCE_INPUT();
	  RESET_CS8416();								    // reset the CS8416 if reacquired lock
			
	  WDR();
			
	  /*uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
   	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
											  
	  WDR();
			
	  uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
	  WDR();
			
  	  uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
	  WDR();*/
			
	  // These are routines that deal with the Altera
			
  	  ALTERA_TRANSLATE_UART0();  			 	 	   		   // sort data from UART for ALTERA
	  ALTERA_SORT();		  	   			 	 	   		   // sort data to be sent to ALTERA
	  ALTERA_read_write();		  	   			 	 	   // reads and writes data to the Altera
	  alteraWriteParallelControlData(thirtyTwoGroupSelect);
	  error0 = ALIGNMENT_CHECK();							   // checks if ALTERA is running smoothly
	  //while (error0 == 0)
	  //   NOP();
			   
			   
	  /*WDR();
		
	  uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
	  WDR();
	
	  uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
	  WDR();
			
	  uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
			
	  WDR();*/
			
	  // These are routines that deal with the Dolby Card
			
	  //Dstatus = DOLBY_error(PINE);			   			   // read the Dolby error flag
	  SPI_translation();									   //this routine translates the data for the SPI
	  //Metadata_translation();								   //this routine translates the metadata
			
	  WDR();
			
	  // These are routines that deal with the UART0
			
	  //uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	  //UART0_receive_buffer(uart_rx_data0);				   // place data in a receiver buffer
	  UART0_translate(uart_rx_buffer0);			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
	  UART0_setup();		   								   // prepares data for Uart Transmission
	  UART0_transmit_counter();							   // transmit the data to the main board only if it is asking for a response
			
	  WDR();
			
	  // These are routines that deal with the UART1
			
	  //UART1_translate();			 		   // translate data from main board and return that data is valid and allow for tranmission to occur
			
	  WDR();
			
			// These are routines that deal with the EEPROM
	  //SAVE_MIX_IN_EEPROM(); 								   // save data in EEPROM
	  SPI_control();										   // controls the SPI control
 			
	  //DOLBY_RESET();
	  //ANALOG_CHECK();
	 /* if ((mode == MODE1))
	  {
	     if (Dformat != pDformat)
		 {
  	 	    dolby_error_check_complete = NO;
/*		    if ((mode == MODE1) && (pDformat == NO_LOCK)){
	   			  	 if (mode_count >= 25){
	   	  		  	 	DOLBY_RESET_CARD;
	   	  		  	 	wait_us(3000);
	   	  		  	 	DOLBY_UNRESET_CARD;
	   	  		  	 	mode_count = 0;
	   	  		  	 	pDformat = Dformat;
	   	  		  	 	}
	   			     else
	      		        mode_count++;
	   	  		     }
				   else{
				     mode_count = 0;*/
            /*pDformat = Dformat;
// 			   		 }
		 }
  			   
		 DOLBY_DECODER_STATUS();
		 DOLBY_CAT552_AUDIO_ERROR_CHECK();
	  }*/
	  
//Ali-Add Start
	/*  if (pairSelectP != pairSelect)
	     NOP();
	  pairSelectP = pairSelect;*/	 
//Ali-Add End	  
   }
}


