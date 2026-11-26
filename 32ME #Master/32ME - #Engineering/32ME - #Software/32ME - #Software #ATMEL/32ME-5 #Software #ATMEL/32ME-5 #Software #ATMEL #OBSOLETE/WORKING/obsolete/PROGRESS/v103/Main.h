#ifndef __MAIN_H
#define __MAIN_H

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
//Ali-Add Start
#define PAIR_SELECT_MAX		30
#define PAIR_SELECT_MIN		0
extern unsigned char pairSelect;
extern unsigned char pairSelectP;
extern unsigned char pairEncoderPressed;
extern unsigned int encoderSwitchToggle;
extern unsigned int thirtyTwoSelect;
//Ali-Add End
extern unsigned int com_counter0, transmit_counter0;
extern unsigned int com_counter1, transmit_counter1;
extern unsigned int save_source_counter;

extern unsigned char data_available1, uart_tx_data1, uart_byte1;
extern unsigned char uart_received1, sdi_carrier_lock, sdi_audio_lock;
extern unsigned char sdi_data_in, sdi_check, sdi_check_counter;
extern unsigned char sdi_data_out1, sdi_data_out2;

// plo rem modularization unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
extern unsigned char information_refresh;
/* rem by plo for modularization
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;*/

extern unsigned char tx_send_data0, rx_index0;
// rem by plo modularization unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
extern unsigned char uart_received_POUND0, uart_received_DOLLAR0;
extern unsigned char translate_index0, POUND_index, DOLLAR_index;
extern unsigned char rx_buffer[];

extern unsigned char mute, analog, multi_mode;
extern unsigned char pb_release, pb_counter;

extern unsigned char preset, preset_tally, preset_hold, preset_left_or_right;
extern unsigned char preset_index;
extern unsigned int preset_counter;
extern unsigned char preset_selector;

extern unsigned char reference;
//Ali-Rem unsigned char screen = INFORMATION_SCREEN, display = 0, source = AES75, s_input_number = NO1, input = 0x02, input_number = NO1;
extern unsigned char screen, display, source, s_input_number, input, input_number; //Ali-Add
extern unsigned char psource;
extern unsigned char level, audio, volume, refresh, mute_level;
extern unsigned char volume_hundreds, volume_tens, volume_ones;
extern unsigned char volume_hundreds1, volume_tens1, volume_ones1;
extern unsigned char mode_select1;
extern unsigned char multi;

extern unsigned char ext_volume;
extern unsigned char ext_volume_hundreds, ext_volume_tens, ext_volume_ones;
extern unsigned char ext_volume_hundreds1, ext_volume_tens1, ext_volume_ones1;

extern unsigned char communication_mode, communication_refresh;
extern unsigned int communication_monitor_counter;

extern unsigned char display_max, display_min;
extern unsigned char screen_display;

extern unsigned int activity_counter;
extern unsigned char setup_sequence, setup;
extern unsigned char speaker, mode, setup_screen_mode, output;

extern unsigned char pushbuttons, pb, led_refresh, leds, input_refresh;
extern unsigned char assigns_input_source, aes75_input_source, aes110_input_source, sdi12_input_source, sdi34_input_source;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char assign_source, assign_input;
extern unsigned char analog_input_source, analog_available;

extern unsigned char dialnorm_settings;
extern unsigned char format, dialnorm, configuration, speaker_mute;
extern unsigned char format1, dialnorm1, configuration1;
extern unsigned char reference_lock;
extern unsigned char mixlevel, mixlevel1;
extern unsigned char mixlevel_pgm, mixlevel_max;
extern unsigned char dialnorm_pgm, dialnorm_max;
extern unsigned char dialnorm_min, mixlevel_min;
extern unsigned char frame_rate, frame_rate1;
extern unsigned char data_rate, data_rate1;
extern unsigned char output4_settings;
extern unsigned char save_source;

extern unsigned char prologic, prologic_hold;

extern unsigned char no_com;

extern unsigned char command1, command2, command3;
extern unsigned char command4, command5, command6;
extern unsigned char command7, command8, command9;
extern unsigned char command10, command11;

extern unsigned char commandL1, commandL2, commandL3;
extern unsigned char commandL4, commandL5, commandL6;
extern unsigned char commandL7, commandL8;

extern unsigned char commandR1, commandR2, commandR3;
extern unsigned char commandR4, commandR5, commandR6;
extern unsigned char commandR7, commandR8;

extern unsigned char voiceover, voiceover_tally;
extern unsigned char monitor_output;
extern unsigned char dim_level, dim_hundreds, dim_tens, dim_ones;
extern unsigned char cal_level, cal_hundreds, cal_tens, cal_ones;
 
extern unsigned char mix_information_change;
extern unsigned char gain_index;
extern unsigned char user_change;

extern unsigned char extended_bitstream_request;
extern unsigned char extended_bitstream_request_rec;
extern unsigned char extended_bitstream_request_data;

extern unsigned char system_setup;

extern unsigned char dolbybitstream, dolbysurround, centermix, surroundmix;
extern unsigned char rfovermodulation, begingain, endgain, roomtype;
extern unsigned char samplerate, bitdepth, originalbitstream, copyright;
extern unsigned char dchighpass, bandwidthlowpass, lfelowpass, surround3dbattn;
extern unsigned char surround90phase, adconverter, dolbyheadphone, dolbysurroundex;
extern unsigned char stereodownmix, ltrtsurround, lorosurround, ltrtcenter;
extern unsigned char lorocenter, dynamicrange, compression;

extern unsigned char dolbybitstream1, dolbysurround1, centermix1, surroundmix1;
extern unsigned char rfovermodulation1, begingain1, endgain1, roomtype1;
extern unsigned char samplerate1, bitdepth1, originalbitstream1, copyright1;
extern unsigned char dchighpass1, bandwidthlowpass1, lfelowpass1, surround3dbattn1;
extern unsigned char surround90phase1, adconverter1, dolbyheadphone1, dolbysurroundex1;
extern unsigned char stereodownmix1, ltrtsurround1, lorosurround1, ltrtcenter1;
extern unsigned char lorocenter1, dynamicrange1, compression1;

extern unsigned char dolbybitstream_pgm, dolbysurround_pgm, centermix_pgm;
extern unsigned char surroundmix_pgm, rfmodulation_pgm, roomtype_pgm;
extern unsigned char originalbitstream_pgm, copyright_pgm;
extern unsigned char program_max;

extern unsigned char setup_max;
/*
unsigned char setup_min = EXIT_SYSTEM_SCREEN;

extern unsigned char aes75_enabled = YES, aes110_enabled = YES, analog_enabled = YES, sdi12_enabled = YES, sdi34_enabled = YES;
extern unsigned char inputs_enabled = 5;

extern unsigned char assignment1 = AES75_1, assignment2 = AES75_1, assignment3 = AES75_1, assignment4 = AES75_1;
extern unsigned char assign = ASSIGN1_SCREEN;
//unsigned char assign_max = AES110_4;
extern unsigned char assign_max = SDI_8;
extern unsigned char assign_min = AES75_1;
*/
extern unsigned char sdi_available, HD_SD;
/*
extern unsigned char input_hold = INPUT1;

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
char error[] = {SPACE, SPACE, chE, chr, chr, cho, chr, SPACE, NULL};*/

extern char no_com0[];
/*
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
*/

extern unsigned char ramp_volume_level;
extern unsigned char pmode;
extern unsigned int ramp_volume_counter;
#define RAMP_COUNTER_CONSTANT	 7500
extern unsigned char mode_select;
extern unsigned char monitor_mode_output;

#endif