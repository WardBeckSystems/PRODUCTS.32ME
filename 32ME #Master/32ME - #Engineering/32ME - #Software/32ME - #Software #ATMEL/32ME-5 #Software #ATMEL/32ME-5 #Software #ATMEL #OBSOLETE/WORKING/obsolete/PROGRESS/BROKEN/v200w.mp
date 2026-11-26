NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   03C4 =    964. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0450  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0450   0273 =    627. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C4   8FC2 =  36802. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0362  __text_start
       0362  __start
       0384  _exit
       0385  _initialization
       039B  _port_init
       03B7  _uart0_init
       03CE  _uart0_rx_isr
       0406  _UART0_disable
       0408  _UART0_enable
       040A  _uart1_init
       041B  _SWITCH_ENCODER1
       0423  _TRANSLATE_ENCODER1
       04FE  _SHAFT_ENCODER1
       0509  _SWITCH_ENCODER2
       0511  _TRANSLATE_ENCODER2
       0552  _PROCESS_INFORMATION_INCREMENT
       06AA  _PROCESS_INFORMATION_DECREMENT
       07F6  _LEFT_ENCODER_UPDATE
       0956  _RIGHT_ENCODER_UPDATE
       0B3E  _PROCESS_AUDIO_SOURCE
       0C1D  _PROCESS_MIX_SOURCES
       0C52  _ISOLATE_ONES_DIGIT
       0C68  _ISOLATE_TENS_DIGIT
       0C79  _PROCESS_PRESET_SOURCES
       0E18  _PROCESS_SETUP_SOURCES
       0EF7  _PROCESS_SYSTEM_SETUP_SOURCES
       0EFD  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       1004  _PROCESS_REFERENCE_SOURCE
       1038  _PROCESS_DOLBYDIGITAL_INFORMATION
       105B  _PROCESS_DOLBYE_INFORMATION
       107E  _PROCESS_DE_CONFIGURATION_INFORMATION
       1388  _PROCESS_DD_CONFIGURATION_INFORMATION
       1572  _PROCESS_BITDEPTH_INFORMATION
       163C  _PROCESS_DOLBYBITSTREAM_INFORMATION
       1705  _PROCESS_DOLBYSURROUND_INFORMATION
       1762  _PROCESS_CENTERMIX_INFORMATION
       17BA  _PROCESS_SURROUNDMIX_INFORMATION
       1810  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       18BE  _PROCESS_LOROSURROUND_INFORMATION
       196C  _PROCESS_LTRTCENTER_INFORMATION
       1A1A  _PROCESS_LOROCENTER_INFORMATION
       1AC8  _PROCESS_ROOMTYPE_INFORMATION
       1B23  _PROCESS_COMPRESSION_INFORMATION
       1B78  _PROCESS_DYNAMICRANGE_INFORMATION
       1BCD  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1C23  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C79  _PROCESS_STEREODOWNMIX_INFORMATION
       1CCF  _PROCESS_RFMODULATION_INFORMATION
       1CFE  _PROCESS_SAMPLERATE_INFORMATION
       1D5F  _PROCESS_BEGINGAIN_INFORMATION
       1D88  _PROCESS_ENDGAIN_INFORMATION
       1DB1  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DDC  _PROCESS_COPYRIGHT_INFORMATION
       1E07  _PROCESS_DCHIGHPASS_INFORMATION
       1E34  _PROCESS_LFELOWPASS_INFORMATION
       1E61  _PROCESS_SURROUND3DBATTN_INFORMATION
       1E8E  _PROCESS_SURROUND90PHASE_INFORMATION
       1EBB  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1EE8  _PROCESS_ADCONVERTER_INFORMATION
       1F11  _PROCESS_FRAMERATE_INFORMATION
       1FD3  _PROCESS_DATARATE_INFORMATION
       20C8  _PROCESS_DIALNORM_INFORMATION
       227B  _PROCESS_MIXLEVEL_INFORMATION
       23F2  _PROCESS_METADATA_INFORMATION
       24E9  _PROCESS_VOLUME_INFORMATION
       2769  _PROCESS_EXT_VOLUME_INFORMATION
       29E7  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2A08  _PROCESS_OUTPUT4_INFORMATION
       2A29  _PROCESS_MONITOR_MODE_INFORMATION
       2A49  _PROCESS_CALIBRATION_INFORMATION
       2CCD  _UPDATE_DISPLAY
       2E4F  _ACTIVITY_MONITOR
       2F36  _COMMUNICATION_MONITOR
       2FD2  _PROCESS_PUSHBUTTONS
       2FD9  _READ_SWITCHES
       2FE1  _TRANSLATE_SWITCHES
       3000  _DEBOUNCE_PUSHBUTTONS
       3014  _TRANSLATE_PUSHBUTTONS
       35BB  _SHIFT_OUT_LEDS
       35EA  _SAVE_INPUT_SOURCE_INFORMATION
       3632  _SAVE
       36AF  _SAVE_MODE_IN_EEPROM
       371C  _RECALL_MODE_FROM_EEPROM
       37BB  _RECALL
       37DB  _UART0_setup
       384B  _UART0_transmit_counter
       3ACC  _UART0_receive
       3AE0  _UART0_transmit
       3AE9  _UART0_RX_RESET
       3AF0  _UART0_receive_buffer
       3B1A  _UART0_translate
       3E1A  _UART0_com_check
       3E36  _UART1_transmit_counter
       3EA5  _UART1_receive
       3EC4  _UART1_transmit
       3ECB  _UART1_RX_RESET
       3EDA  _UART1_translate
       4024  _UART1_com_check
       403C  _DATA_initialization
       4090  _ANALOG_CHECK
       4094  _main
       4130  _wait
       4138  _INVERT_DATA
       4144  _MIRROR
       4170  _wait_ms
       4184  _wait_us
       4199  _watchdog_init
       419D  _READ_ENCODER1
       419F  _DEBOUNCE_ENCODER1
       41B6  _READ_SHAFT_ENCODER1
       41B8  _TRANSLATE_SHAFT_ENCODER1
       41DC  _PROCESS_SHAFT_ENCODER1
       4283  _READ_ENCODER2
       4285  _DEBOUNCE_ENCODER2
       429C  _SHAFT_ENCODER2
       42A4  _READ_SHAFT_ENCODER2
       42A6  _TRANSLATE_SHAFT_ENCODER2
       42CA  _PROCESS_SHAFT_ENCODER2
       4375  _SAVE_SOURCE
       437B  _SOURCE_CHANGE
       43BA  _PROCESS_VOLUME_SETUP_INFORMATION
       4644  _RETURN_FROM_INPUT_SCREEN
       479A  _PROCESS_SOURCE_INCREMENT
       48C4  _PROCESS_SOURCE_DECREMENT
       49EE  _SHIFT_OUT
       4A01  _EEPROM_initialization
       4A05  _SAVE_DATA
       4A16  _READ_BOARD_ISSUE
       4A29  _SIEMENS8_lcd_initialization
       4A54  _SIEMENS8_lcd_display
       4A68  _SIEMENS8_lcd_write_data
       4A71  _SIEMENS8_UDC_CREATOR
       4A85  _SIEMENS8_ROW_CREATOR
       4A99  _append_status_bit
       4ABD  mod8s
       4AC1  div8s
       4ACF  mod8u
       4AD1  div8u
       4AD2  xdiv8u
       4AE7  pop_xgset00FC
       4AEE  pop_xgsetF0FC
       4AF9  push_xgsetF0FC
       4AFB  push_xgset30FC
       4AFD  push_xgset00FC
       4AFF  push_xgset003C
       4B04  push_xgset300C
       4B09  pop_xgset300C
       4B0E  push_xgsetF000
       4B13  pop_xgsetF000
       4B18  push_xgset303C
       4B1F  pop_xgset303C
       4B26  lsl16
       4B2D  _EEPROMread
       4B34  _EEPROMwrite
       4B43  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0273 =    627. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _pairSelect
       0101  _pairSelectP
       0102  _pair_encoder_pressed
       0104  _save_source_counter
       0106  _data_available1
       0107  _uart_byte1
       0108  _sdi_carrier_lock
       0109  _sdi_audio_lock
       010A  _sdi_check
       010B  _sdi_check_counter
       010C  _sdi_data_out1
       010D  _sdi_data_out2
       010E  _data_available0
       010F  _uart_byte0
       0110  _uart_byte0_next
       0111  _uart_received_dollar
       0112  _information_refresh
       0113  _uart_rx_index0
       0114  _uart_tx_index0
       0115  _uart_received0
       0116  _rx_index_temp0
       0117  _tx_send_data0
       0118  _rx_index0
       0119  _uart_sort_data0
       011A  _uart_new_data_sorted0
       011B  _uart_received_POUND0
       011C  _uart_received_DOLLAR0
       011D  _translate_index0
       011E  _POUND_index
       011F  _DOLLAR_index
       0120  _mute
       0121  _analog
       0122  _multi_mode
       0123  _preset
       0124  _preset_tally
       0125  _preset_left_or_right
       0126  _preset_index
       0127  _preset_selector
       0128  _reference
       0129  _screen
       012A  _display
       012B  _source
       012C  _s_input_number
       012D  _input
       012E  _input_number
       012F  _psource
       0130  _level
       0131  _audio
       0132  _volume
       0133  _mute_level
       0134  _volume_hundreds
       0135  _volume_tens
       0136  _volume_ones
       0137  _volume_hundreds1
       0138  _volume_tens1
       0139  _volume_ones1
       013A  _multi
       013B  _ext_volume
       013C  _ext_volume_hundreds
       013D  _ext_volume_tens
       013E  _ext_volume_ones
       013F  _ext_volume_hundreds1
       0140  _ext_volume_tens1
       0141  _ext_volume_ones1
       0142  _communication_mode
       0143  _communication_monitor_counter
       0145  _display_max
       0146  _display_min
       0147  _screen_display
       0148  _setup
       0149  _speaker
       014A  _mode
       014B  _setup_screen_mode
       014C  _output
       014D  _pb
       014E  _led_refresh
       014F  _input_refresh
       0150  _assigns_input_source
       0151  _aes75_input_source
       0152  _aes110_input_source
       0153  _sdi12_input_source
       0154  _sdi34_input_source
       0155  _audio_source_max
       0156  _audio_source_min
       0157  _assign_source
       0158  _assign_input
       0159  _analog_input_source
       015A  _analog_available
       015B  _dialnorm_settings
       015C  _format
       015D  _dialnorm
       015E  _configuration
       015F  _speaker_mute
       0160  _format1
       0161  _dialnorm1
       0162  _configuration1
       0163  _reference_lock
       0164  _mixlevel
       0165  _mixlevel1
       0166  _mixlevel_pgm
       0167  _mixlevel_max
       0168  _dialnorm_pgm
       0169  _dialnorm_max
       016A  _dialnorm_min
       016B  _mixlevel_min
       016C  _frame_rate
       016D  _frame_rate1
       016E  _data_rate
       016F  _data_rate1
       0170  _output4_settings
       0171  _save_source
       0172  _prologic
       0173  _prologic_hold
       0174  _command3
       0175  _voiceover
       0176  _voiceover_tally
       0177  _monitor_output
       0178  _dim_level
       0179  _dim_hundreds
       017A  _dim_tens
       017B  _dim_ones
       017C  _cal_level
       017D  _cal_hundreds
       017E  _cal_tens
       017F  _cal_ones
       0180  _mix_information_change
       0181  _gain_index
       0182  _user_change
       0183  _extended_bitstream_request
       0184  _extended_bitstream_request_rec
       0185  _extended_bitstream_request_data
       0186  _system_setup
       0187  _program_max
       0188  _setup_max
       0189  _setup_min
       018A  _aes75_enabled
       018B  _aes110_enabled
       018C  _analog_enabled
       018D  _sdi12_enabled
       018E  _sdi34_enabled
       018F  _inputs_enabled
       0190  _assignment1
       0191  _assignment2
       0192  _assignment3
       0193  _assignment4
       0194  _assign
       0195  _assign_max
       0196  _assign_min
       0197  _sdi_available
       0198  _input_hold
       0199  _op_line1
       01A2  _op_line2
       01AB  _op_line3
       01B4  _line2
       01BD  _mute_temp
       01C6  _line4
       01CF  _information
       01D8  _loading
       01E1  _ref_input
       01EA  _presets
       01F3  _presetL
       01FC  _presetR
       0205  _line5
       020E  _ext_vol
       0217  _mix_mode
       0220  _gain
       0229  _save
       0232  _error
       023B  _no_com0
       0244  _output4_setup
       024D  _monitor_mode_setup
       0256  _speaker_setup
       025F  _output_setup
       0268  _mode_setup
       0271  _dim_setup
       027A  _cal_setup
       0283  _dialnorm_setup
       028C  _All
       0295  _multi_setup
       029E  _MonitorOutput
       02A7  _SysSetup
       02B0  _AssSetup
       02B9  _FavSetup
       02C2  _VerSetup
       02CB  _ExitSetup
       02D4  _InputSetup
       02DD  _DataRate
       02E6  _FrameRate
       02EF  _MixLevel
       02F8  _DialNorm
       0301  _AssignSetup
       030A  _VersionDis
       0313  _InputDis
       031C  _Information1Enabled
       031D  _Information2Enabled
       031E  _Information3Enabled
       031F  _Information4Enabled
       0320  _Information1
       0329  _Information2
       0332  _Information3
       033B  _Information4
       0344  _NoAudio
       034D  _NoLock
       0356  _ramp_volume_level
       0357  _pmode
       0358  _ramp_volume_counter
       035A  _mode_select
       035B  _monitor_mode_output
       035C  _led_shift
       035D  _source_encoder_pressed
       035E  _encoder_state1
       035F  _encoder_state2
       0360  _encoder_state2_large
       0361  _encoder_state2_fine
       0362  _counter
       0363  _LARGE_change
       0364  _FINE_change
       0365  _FINE_counter
       0366  _volume_setup_level
       0367  _volume_setup_hundreds
       0368  _volume_setup_tens
       0369  _volume_setup_ones
       036A  _volume_setup
       0373  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0373   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0373  _copyright_pgm
       0373  __bss_start
       0374  _originalbitstream_pgm
       0375  _roomtype_pgm
       0376  _rfmodulation_pgm
       0377  _surroundmix_pgm
       0378  _centermix_pgm
       0379  _dolbysurround_pgm
       037A  _dolbybitstream_pgm
       037B  _compression1
       037C  _dynamicrange1
       037D  _lorocenter1
       037E  _ltrtcenter1
       037F  _lorosurround1
       0380  _ltrtsurround1
       0381  _stereodownmix1
       0382  _dolbysurroundex1
       0383  _dolbyheadphone1
       0384  _adconverter1
       0385  _surround90phase1
       0386  _surround3dbattn1
       0387  _lfelowpass1
       0388  _bandwidthlowpass1
       0389  _dchighpass1
       038A  _copyright1
       038B  _originalbitstream1
       038C  _bitdepth1
       038D  _samplerate1
       038E  _roomtype1
       038F  _endgain1
       0390  _begingain1
       0391  _rfovermodulation1
       0392  _surroundmix1
       0393  _centermix1
       0394  _dolbysurround1
       0395  _dolbybitstream1
       0396  _compression
       0397  _dynamicrange
       0398  _lorocenter
       0399  _ltrtcenter
       039A  _lorosurround
       039B  _ltrtsurround
       039C  _stereodownmix
       039D  _dolbysurroundex
       039E  _dolbyheadphone
       039F  _adconverter
       03A0  _surround90phase
       03A1  _surround3dbattn
       03A2  _lfelowpass
       03A3  _bandwidthlowpass
       03A4  _dchighpass
       03A5  _copyright
       03A6  _originalbitstream
       03A7  _bitdepth
       03A8  _samplerate
       03A9  _roomtype
       03AA  _endgain
       03AB  _begingain
       03AC  _rfovermodulation
       03AD  _surroundmix
       03AE  _centermix
       03AF  _dolbysurround
       03B0  _dolbybitstream
       03B1  _commandR8
       03B2  _commandR7
       03B3  _commandR6
       03B4  _commandR5
       03B5  _commandR4
       03B6  _commandR3
       03B7  _commandR2
       03B8  _commandR1
       03B9  _commandL8
       03BA  _commandL7
       03BB  _commandL6
       03BC  _commandL5
       03BD  _commandL4
       03BE  _commandL3
       03BF  _commandL2
       03C0  _commandL1
       03C1  _command11
       03C2  _command10
       03C3  _command9
       03C4  _command8
       03C5  _command7
       03C6  _command6
       03C7  _command5
       03C8  _command4
       03C9  _no_com
       03CA  _leds
       03CB  _pushbuttons
       03CC  _setup_sequence
       03CD  _mode_select1
       03CE  _preset_counter
       03D0  _preset_hold
       03D1  _pb_counter
       03D2  _pb_release
       03D3  _rx_buffer
       03E7  _uart_rx_data0
       03E8  _uart_tx_data0
       03E9  _uart_rx_buffer0
       042A  _sdi_data_in
       042B  _uart_received1
       042C  _uart_tx_data1
       042D  _transmit_counter1
       042F  _com_counter1
       0431  _transmit_counter0
       0433  _com_counter0
       0435  _HD_SD
       0436  _communication_refresh
       0437  _command2
       0438  _command1
       0439  _activity_counter
       043B  _refresh
       043C  _switch2_counter
       043D  _release2
       043E  _switch1_counter
       043F  _release1
       0440  _encoder_action2
       0441  _encoder_action1
       0442  _shaft_encoder2
       0443  _shaft_encoder1
       0444  _encoder2_data
       0445  _encoder1_data
       0446  _switch2
       0448  _switch1
       044A  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
v200w.o	[ v200w.c ]
common.o	[ common.c ]
control.o	[ control.c ]
AMS8-5.o	[ AMS8 ]
eeprom.o	[ eeprom.c ]
SIEMENS8.o	[ SIEMENS8.c ]
Rotary_Encoder.o	[ Rotary_Encoder.c ]
<library>	[ div8s.s, div8u.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s, eepromr.s, eepromw.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

