#ifndef __Main_h
#define __Main_h

/*******************************************************************/
/*	These are declarations 		 								   */		   	   				   
/*******************************************************************/

/* variable declarations */
//Ali-Add Start
extern unsigned char pairSelect;
extern unsigned char pairSelectP;
extern unsigned int thirtyTwoGroupSelect;
extern unsigned char test;
extern unsigned char ptest;
//Ali-Add End

extern unsigned char Aformat, Astatus, Astatus_mode2, pAstatus_mode2,Adata, lock_status, multi_mode_no_lock;
extern unsigned int lock_counter;
extern unsigned int ref_lock_counter;
extern unsigned char ref_lock_status;
extern unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
extern unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo, pDformat;
extern unsigned char input, input_type, volume;
extern unsigned char pinput_type, multi_reset;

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

extern unsigned char mode1, mode2, pmode, mode_count, ProgramNumber;
extern unsigned char reference;
extern unsigned char speaker_mute, volume_level;
extern unsigned char audio_monitor;
extern unsigned char volume1L, volume2L, volume3L, volume4L, volume5L;
extern unsigned char volume6L, volume7L, volume8L, volume9L, volume10L;
extern unsigned char volume1R, volume2R, volume3R, volume4R, volume5R;
extern unsigned char volume6R, volume7R, volume8R, volume9R, volume10R;
extern unsigned char output1, output2, output3, output4;

extern unsigned char preset_index, current_preset, save_preset, preset_selector;
extern unsigned char save_data, setup_mode, setup_temp_mode;
extern unsigned char PLEenable, PLE, pPLEenable;
extern unsigned char monitor, mode, output;
extern unsigned char monitorON;
extern unsigned char voiceover, VoiceoverEnable, swap;
extern unsigned char DimEnable, dim;
extern unsigned char bypass4, bypass3, bypass2, bypass1;

extern unsigned char DialNormEnabled, MixLevelEnabled;
extern unsigned char DataRateEnabled, FrameRateEnabled;

extern unsigned char frame_rate, data_rate;

extern unsigned char room_type;
extern unsigned char ext_volume_level;

extern unsigned char output4_settings;
extern unsigned char multi_mode, stereo_mode_monitoring;

/* Altera variables */

extern unsigned char error0, mode2volume;
extern unsigned char ALTERA_BUFFER_out[], ALTERA_BUFFER_in[];
extern unsigned char altera_aes4_input;
extern unsigned char altera_aes3_input_MSB;
extern unsigned char altera_aes3_input_LSB;
extern unsigned char altera_aes2_input;
extern unsigned char altera_aes1_input;
extern unsigned char altera_audio_input;
extern unsigned char altera_reference_input;
extern unsigned char demuxselect, demux12select;
extern unsigned char monitor_output, monitor_select;
extern unsigned char monitor_individual_channels;

// SPI and Metadata Declarations

extern unsigned char SPI_data_buffer[];

extern unsigned char RAW_bitstream_format1, RAW_bitstream_format; // start in PCM mode originally, if there is no metadata
extern unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
extern unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
extern unsigned char RAW_program_configuration1, RAW_program_configuration;
extern unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
extern unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
extern unsigned char RAW_dolby_samplerate, dolby_samplerate;

extern unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
extern unsigned char RAW_DD_dialogue_normalization2;
extern unsigned char RAW_DD_dialogue_normalization3;
extern unsigned char RAW_DD_dialogue_normalization4;
extern unsigned char RAW_DD_dialogue_normalization5;
extern unsigned char RAW_DD_dialogue_normalization6;
extern unsigned char RAW_DD_dialogue_normalization7;
extern unsigned char RAW_DD_dialogue_normalization8;

extern unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
extern unsigned char RAW_DD_mix_level2, RAW_DD_mix_level3;
extern unsigned char RAW_DD_mix_level4, RAW_DD_mix_level5;
extern unsigned char RAW_DD_mix_level6, RAW_DD_mix_level7;
extern unsigned char RAW_DD_mix_level8;

extern unsigned char RAW_DD_room_type, RAW_DD_room_type1;
extern unsigned char RAW_DD_room_type2, RAW_DD_room_type3;
extern unsigned char RAW_DD_room_type4, RAW_DD_room_type5;
extern unsigned char RAW_DD_room_type6, RAW_DD_room_type7;
extern unsigned char RAW_DD_room_type8;

extern unsigned char RAW_dolby_bitstream_mode8, RAW_dolby_bitstream_mode1;
extern unsigned char RAW_dolby_bitstream_mode2, RAW_dolby_bitstream_mode3;
extern unsigned char RAW_dolby_bitstream_mode4, RAW_dolby_bitstream_mode5;
extern unsigned char RAW_dolby_bitstream_mode6, RAW_dolby_bitstream_mode7;
extern unsigned char dolby_bitstream_mode;

extern unsigned char RAW_extra_bitstream_mode2_8, RAW_extra_bitstream_mode2_1;
extern unsigned char RAW_extra_bitstream_mode2_2, RAW_extra_bitstream_mode2_3;
extern unsigned char RAW_extra_bitstream_mode2_4, RAW_extra_bitstream_mode2_5;
extern unsigned char RAW_extra_bitstream_mode2_6, RAW_extra_bitstream_mode2_7;

extern unsigned char RAW_extra_bitstream_mode1_8, RAW_extra_bitstream_mode1_1;
extern unsigned char RAW_extra_bitstream_mode1_2, RAW_extra_bitstream_mode1_3;
extern unsigned char RAW_extra_bitstream_mode1_4, RAW_extra_bitstream_mode1_5;
extern unsigned char RAW_extra_bitstream_mode1_6, RAW_extra_bitstream_mode1_7;

extern unsigned char center_mixlevel, RAW_center_mixlevel1;
extern unsigned char RAW_center_mixlevel2, RAW_center_mixlevel3;
extern unsigned char RAW_center_mixlevel4, RAW_center_mixlevel5;
extern unsigned char RAW_center_mixlevel6, RAW_center_mixlevel7;
extern unsigned char RAW_center_mixlevel8;

extern unsigned char surround_mixlevel, RAW_surround_mixlevel1;
extern unsigned char RAW_surround_mixlevel2, RAW_surround_mixlevel3;
extern unsigned char RAW_surround_mixlevel4, RAW_surround_mixlevel5;
extern unsigned char RAW_surround_mixlevel6, RAW_surround_mixlevel7;
extern unsigned char RAW_surround_mixlevel8;

extern unsigned char dolby_surround_ex, RAW_dolby_surround_ex1;
extern unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
extern unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
extern unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
extern unsigned char RAW_dolby_surround_ex8;

extern unsigned char dolby_headphone, RAW_dolby_headphone1;
extern unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
extern unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
extern unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
extern unsigned char RAW_dolby_headphone8;

extern unsigned char ad_converter, RAW_ad_converter1;
extern unsigned char RAW_ad_converter2, RAW_ad_converter3;
extern unsigned char RAW_ad_converter4, RAW_ad_converter5;
extern unsigned char RAW_ad_converter6, RAW_ad_converter7;
extern unsigned char RAW_ad_converter8;

extern unsigned char RAW_DD_description1, RAW_DD_description2;
extern unsigned char RAW_DD_description3, RAW_DD_description4;
extern unsigned char RAW_DD_description5, RAW_DD_description6;
extern unsigned char RAW_DD_description7, RAW_DD_description8;

extern unsigned char RAW_audio_production_info1, RAW_audio_production_info2;
extern unsigned char RAW_audio_production_info3, RAW_audio_production_info4;
extern unsigned char RAW_audio_production_info5, RAW_audio_production_info6;
extern unsigned char RAW_audio_production_info7, RAW_audio_production_info8;

extern unsigned char rf_overmodulation, RAW_rf_overmodulation1;
extern unsigned char RAW_rf_overmodulation2, RAW_rf_overmodulation3;
extern unsigned char RAW_rf_overmodulation4, RAW_rf_overmodulation5;
extern unsigned char RAW_rf_overmodulation6, RAW_rf_overmodulation7;
extern unsigned char RAW_rf_overmodulation8;

extern unsigned char DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
extern unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
extern unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
extern unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
extern unsigned char RAW_DD_lt_rt_surround_mix8;

extern unsigned char DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
extern unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
extern unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
extern unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
extern unsigned char RAW_DD_lt_rt_center_mix8;

extern unsigned char DD_stereo_downmix, RAW_DD_stereo_downmix1;
extern unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
extern unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
extern unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
extern unsigned char RAW_DD_stereo_downmix8;

extern unsigned char DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
extern unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
extern unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
extern unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
extern unsigned char RAW_DD_lo_ro_center_mix8;

extern unsigned char DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
extern unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
extern unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
extern unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
extern unsigned char RAW_DD_lo_ro_surround_mix8;

extern unsigned char dynamic_range_gain, RAW_dynamic_range_gain1;
extern unsigned char RAW_dynamic_range_gain2, RAW_dynamic_range_gain3;
extern unsigned char RAW_dynamic_range_gain4, RAW_dynamic_range_gain5;
extern unsigned char RAW_dynamic_range_gain6, RAW_dynamic_range_gain7;
extern unsigned char RAW_dynamic_range_gain8;

extern unsigned char RAW_dynamic_range_gain_exist, RAW_dynamic_range_gain_exist1;
extern unsigned char RAW_dynamic_range_gain_exist2, RAW_dynamic_range_gain_exist3;
extern unsigned char RAW_dynamic_range_gain_exist4, RAW_dynamic_range_gain_exist5;
extern unsigned char RAW_dynamic_range_gain_exist6, RAW_dynamic_range_gain_exist7;
extern unsigned char RAW_dynamic_range_gain_exist8;

extern unsigned char compression_gain, RAW_compression_gain1;
extern unsigned char RAW_compression_gain2, RAW_compression_gain3;
extern unsigned char RAW_compression_gain4, RAW_compression_gain5;
extern unsigned char RAW_compression_gain6, RAW_compression_gain7;
extern unsigned char RAW_compression_gain8;

extern unsigned char RAW_compression_gain_exist8, RAW_compression_gain_exist1;
extern unsigned char RAW_compression_gain_exist2, RAW_compression_gain_exist3;
extern unsigned char RAW_compression_gain_exist4, RAW_compression_gain_exist5;
extern unsigned char RAW_compression_gain_exist6, RAW_compression_gain_exist7;

extern unsigned char original_bitstream, RAW_original_bitstream1;
extern unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
extern unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
extern unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
extern unsigned char RAW_original_bitstream8;

extern unsigned char copyright, RAW_copyright1;
extern unsigned char RAW_copyright2, RAW_copyright3;
extern unsigned char RAW_copyright4, RAW_copyright5;
extern unsigned char RAW_copyright6, RAW_copyright7;
extern unsigned char RAW_copyright8;

extern unsigned char DC_highpass_filter, RAW_DC_highpass_filter1;
extern unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
extern unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
extern unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
extern unsigned char RAW_DC_highpass_filter8;

extern unsigned char bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
extern unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
extern unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
extern unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
extern unsigned char RAW_bandwidth_lowpass_filter8;

extern unsigned char LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
extern unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
extern unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
extern unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
extern unsigned char RAW_LFE_lowpass_filter8;

extern unsigned char surround_3db_attn, RAW_surround_3db_attn1;
extern unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
extern unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
extern unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
extern unsigned char RAW_surround_3db_attn8;

extern unsigned char surround_90_phase_shift, RAW_surround_90_phase_shift1;
extern unsigned char RAW_surround_90_phase_shift2, RAW_surround_90_phase_shift3;
extern unsigned char RAW_surround_90_phase_shift4, RAW_surround_90_phase_shift5;
extern unsigned char RAW_surround_90_phase_shift6, RAW_surround_90_phase_shift7;
extern unsigned char RAW_surround_90_phase_shift8;

extern unsigned char RAW_begin_gain8_1, RAW_begin_gain1_1;
extern unsigned char RAW_begin_gain2_1, RAW_begin_gain3_1;
extern unsigned char RAW_begin_gain4_1, RAW_begin_gain5_1;
extern unsigned char RAW_begin_gain6_1, RAW_begin_gain7_1;
extern unsigned int begin_gain;

extern unsigned char RAW_begin_gain8_2, RAW_begin_gain1_2;
extern unsigned char RAW_begin_gain2_2, RAW_begin_gain3_2;
extern unsigned char RAW_begin_gain4_2, RAW_begin_gain5_2;
extern unsigned char RAW_begin_gain6_2, RAW_begin_gain7_2;

extern unsigned char RAW_end_gain8_1, RAW_end_gain1_1;
extern unsigned char RAW_end_gain2_1, RAW_end_gain3_1;
extern unsigned char RAW_end_gain4_1, RAW_end_gain5_1;
extern unsigned char RAW_end_gain6_1, RAW_end_gain7_1;
extern unsigned int end_gain;

extern unsigned char RAW_end_gain8_2, RAW_end_gain1_2;
extern unsigned char RAW_end_gain2_2, RAW_end_gain3_2;
extern unsigned char RAW_end_gain4_2, RAW_end_gain5_2;
extern unsigned char RAW_end_gain6_2, RAW_end_gain7_2;

extern unsigned char dolby_surround_mode, RAW_dolby_surround_mode1;
extern unsigned char RAW_dolby_surround_mode2, RAW_dolby_surround_mode3;
extern unsigned char RAW_dolby_surround_mode4, RAW_dolby_surround_mode5;
extern unsigned char RAW_dolby_surround_mode6, RAW_dolby_surround_mode7;
extern unsigned char RAW_dolby_surround_mode8;

extern unsigned char mixlevel;
extern unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
extern unsigned char buffer_count;
extern unsigned int loop_counter;
extern unsigned char extended_bitstream_request;

// Application Specific Declarations

extern unsigned char mix_channelsA_L[]; 
extern unsigned char mix_channelsB_L[]; 
extern unsigned char mix_channelsC_L[]; 
extern unsigned char mix_channelsD_L[]; 
extern unsigned char mix_channelsA_Ldata;
extern unsigned char mix_channelsB_Ldata;
extern unsigned char mix_channelsC_Ldata;
extern unsigned char mix_channelsD_Ldata;

extern unsigned char mix_gainA[]; 
extern unsigned char mix_gainB[]; 
extern unsigned char mix_gainC[]; 
extern unsigned char mix_gainD[]; 

extern unsigned char mix_gainA_R[]; 
extern unsigned char mix_gainB_R[]; 
extern unsigned char mix_gainC_R[]; 
extern unsigned char mix_gainD_R[]; 

extern unsigned char mix_channelsA_R[]; 
extern unsigned char mix_channelsB_R[]; 
extern unsigned char mix_channelsC_R[]; 
extern unsigned char mix_channelsD_R[]; 
extern unsigned char mix_channelsA_Rdata;
extern unsigned char mix_channelsB_Rdata;
extern unsigned char mix_channelsC_Rdata;
extern unsigned char mix_channelsD_Rdata;


extern unsigned char pinput;
extern unsigned char bit_depth;
extern unsigned char dolby_reset ;
extern unsigned char bootloader;
extern unsigned char mode_select;
extern unsigned char solo_selection;
extern unsigned char mode4_flag;
extern unsigned char mode4_non_input4_select;
extern unsigned char preset_gain_receive;
extern unsigned char error_checker;

extern unsigned char speaker_enabled;
extern unsigned char mute_speaker_flag;
extern unsigned char calibration_data;
extern unsigned char calibration;
extern unsigned char dialnorm_enabled;
extern unsigned char dialnorm_settings;

extern unsigned char analog_available;
extern unsigned char mode6_aes_or_analog_input_flag;
extern unsigned char analog_sdi_4, analog_sdi_3_MSB, analog_sdi_3_LSB, analog_sdi_2, analog_sdi_1;
extern unsigned char multi_mode_active;

#endif