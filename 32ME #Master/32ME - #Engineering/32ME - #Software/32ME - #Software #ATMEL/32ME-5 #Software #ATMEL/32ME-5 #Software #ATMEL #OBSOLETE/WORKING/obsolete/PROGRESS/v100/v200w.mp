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
                           idata   0450   0274 =    628. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C4  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C4   9112 =  37138. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0362  __text_start
       0362  __start
       0384  _exit
       0385  _initialization
       039E  _port_init
       03BA  _uart0_init
       03D1  _uart0_rx_isr
       0409  _UART0_disable
       040B  _UART0_enable
       040D  _uart1_init
       041E  _SWITCH_ENCODER1
       0426  _TRANSLATE_ENCODER1
       0501  _SHAFT_ENCODER1
       050C  _SWITCH_ENCODER2
       0514  _TRANSLATE_ENCODER2
       0560  _PROCESS_INFORMATION_INCREMENT
       06B8  _PROCESS_INFORMATION_DECREMENT
       0804  _LEFT_ENCODER_UPDATE
       0964  _RIGHT_ENCODER_UPDATE
       0B44  _PROCESS_AUDIO_SOURCE
       0C23  _PROCESS_MIX_SOURCES
       0C58  _ISOLATE_ONES_DIGIT
       0C6E  _ISOLATE_TENS_DIGIT
       0C7F  _PROCESS_PRESET_SOURCES
       0E1E  _PROCESS_SETUP_SOURCES
       0EFD  _PROCESS_SYSTEM_SETUP_SOURCES
       0F03  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       100A  _PROCESS_REFERENCE_SOURCE
       103E  _PROCESS_DOLBYDIGITAL_INFORMATION
       1061  _PROCESS_DOLBYE_INFORMATION
       1084  _PROCESS_DE_CONFIGURATION_INFORMATION
       138E  _PROCESS_DD_CONFIGURATION_INFORMATION
       1578  _PROCESS_BITDEPTH_INFORMATION
       1642  _PROCESS_DOLBYBITSTREAM_INFORMATION
       170B  _PROCESS_DOLBYSURROUND_INFORMATION
       1768  _PROCESS_CENTERMIX_INFORMATION
       17C0  _PROCESS_SURROUNDMIX_INFORMATION
       1816  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       18C4  _PROCESS_LOROSURROUND_INFORMATION
       1972  _PROCESS_LTRTCENTER_INFORMATION
       1A20  _PROCESS_LOROCENTER_INFORMATION
       1ACE  _PROCESS_ROOMTYPE_INFORMATION
       1B29  _PROCESS_COMPRESSION_INFORMATION
       1B7E  _PROCESS_DYNAMICRANGE_INFORMATION
       1BD3  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1C29  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C7F  _PROCESS_STEREODOWNMIX_INFORMATION
       1CD5  _PROCESS_RFMODULATION_INFORMATION
       1D04  _PROCESS_SAMPLERATE_INFORMATION
       1D65  _PROCESS_BEGINGAIN_INFORMATION
       1D8E  _PROCESS_ENDGAIN_INFORMATION
       1DB7  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DE2  _PROCESS_COPYRIGHT_INFORMATION
       1E0D  _PROCESS_DCHIGHPASS_INFORMATION
       1E3A  _PROCESS_LFELOWPASS_INFORMATION
       1E67  _PROCESS_SURROUND3DBATTN_INFORMATION
       1E94  _PROCESS_SURROUND90PHASE_INFORMATION
       1EC1  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1EEE  _PROCESS_ADCONVERTER_INFORMATION
       1F17  _PROCESS_FRAMERATE_INFORMATION
       1FD9  _PROCESS_DATARATE_INFORMATION
       20CE  _PROCESS_DIALNORM_INFORMATION
       2281  _PROCESS_MIXLEVEL_INFORMATION
       23F8  _PROCESS_METADATA_INFORMATION
       24EF  _PROCESS_VOLUME_INFORMATION
       276F  _PROCESS_EXT_VOLUME_INFORMATION
       29ED  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2A0E  _PROCESS_OUTPUT4_INFORMATION
       2A2F  _PROCESS_MONITOR_MODE_INFORMATION
       2A4F  _PROCESS_CALIBRATION_INFORMATION
       2CD3  _UPDATE_DISPLAY
       2E55  _ACTIVITY_MONITOR
       2F3C  _COMMUNICATION_MONITOR
       2FD8  _PROCESS_PUSHBUTTONS
       2FDF  _READ_SWITCHES
       2FE7  _TRANSLATE_SWITCHES
       3006  _DEBOUNCE_PUSHBUTTONS
       301A  _TRANSLATE_PUSHBUTTONS
       35C1  _SHIFT_OUT_LEDS
       35F0  _SAVE_INPUT_SOURCE_INFORMATION
       3638  _SAVE
       36B5  _SAVE_MODE_IN_EEPROM
       3722  _RECALL_MODE_FROM_EEPROM
       37C1  _RECALL
       37E1  _UART0_setup
       3851  _UART0_transmit_counter
       3AC9  _UART0_receive
       3ADD  _UART0_transmit
       3AE6  _UART0_RX_RESET
       3AED  _UART0_receive_buffer
       3B17  _UART0_translate
       3E17  _UART0_com_check
       3E33  _UART1_transmit_counter
       3EA2  _UART1_receive
       3EC1  _UART1_transmit
       3EC8  _UART1_RX_RESET
       3ED7  _UART1_translate
       4021  _UART1_com_check
       4039  _DATA_initialization
       408D  _ANALOG_CHECK
       4091  _main
       41D8  _wait
       41E0  _INVERT_DATA
       41EC  _MIRROR
       4218  _wait_ms
       422C  _wait_us
       4241  _watchdog_init
       4245  _READ_ENCODER1
       4247  _DEBOUNCE_ENCODER1
       425E  _READ_SHAFT_ENCODER1
       4260  _TRANSLATE_SHAFT_ENCODER1
       4284  _PROCESS_SHAFT_ENCODER1
       432B  _READ_ENCODER2
       432D  _DEBOUNCE_ENCODER2
       4344  _SHAFT_ENCODER2
       434C  _READ_SHAFT_ENCODER2
       434E  _TRANSLATE_SHAFT_ENCODER2
       4372  _PROCESS_SHAFT_ENCODER2
       441D  _SAVE_SOURCE
       4423  _SOURCE_CHANGE
       4462  _PROCESS_VOLUME_SETUP_INFORMATION
       46EC  _RETURN_FROM_INPUT_SCREEN
       4842  _PROCESS_SOURCE_INCREMENT
       496C  _PROCESS_SOURCE_DECREMENT
       4A96  _SHIFT_OUT
       4AA9  _EEPROM_initialization
       4AAD  _SAVE_DATA
       4ABE  _READ_BOARD_ISSUE
       4AD1  _SIEMENS8_lcd_initialization
       4AFC  _SIEMENS8_lcd_display
       4B10  _SIEMENS8_lcd_write_data
       4B19  _SIEMENS8_UDC_CREATOR
       4B2D  _SIEMENS8_ROW_CREATOR
       4B41  _AppendStatusBit
       4B65  mod8s
       4B69  div8s
       4B77  mod8u
       4B79  div8u
       4B7A  xdiv8u
       4B8F  pop_xgset00FC
       4B96  pop_xgsetF0FC
       4BA1  push_xgsetF0FC
       4BA3  push_xgset30FC
       4BA5  push_xgset00FC
       4BA7  push_xgset003C
       4BAC  push_xgset300C
       4BB1  pop_xgset300C
       4BB6  push_xgsetF000
       4BBB  pop_xgsetF000
       4BC0  push_xgset303C
       4BC7  pop_xgset303C
       4BCE  lsl16
       4BD5  _EEPROMread
       4BDC  _EEPROMwrite
       4BEB  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0274 =    628. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _pairSelect
       0101  _pairSelectP
       0102  _pairEncoderPressed
       0103  _encoderSwitchToggle
       0105  _save_source_counter
       0107  _data_available1
       0108  _uart_byte1
       0109  _sdi_carrier_lock
       010A  _sdi_audio_lock
       010B  _sdi_check
       010C  _sdi_check_counter
       010D  _sdi_data_out1
       010E  _sdi_data_out2
       010F  _data_available0
       0110  _uart_byte0
       0111  _uart_byte0_next
       0112  _uart_received_dollar
       0113  _information_refresh
       0114  _uart_rx_index0
       0115  _uart_tx_index0
       0116  _uart_received0
       0117  _rx_index_temp0
       0118  _tx_send_data0
       0119  _rx_index0
       011A  _uart_sort_data0
       011B  _uart_new_data_sorted0
       011C  _uart_received_POUND0
       011D  _uart_received_DOLLAR0
       011E  _translate_index0
       011F  _POUND_index
       0120  _DOLLAR_index
       0121  _mute
       0122  _analog
       0123  _multi_mode
       0124  _preset
       0125  _preset_tally
       0126  _preset_left_or_right
       0127  _preset_index
       0128  _preset_selector
       0129  _reference
       012A  _screen
       012B  _display
       012C  _source
       012D  _s_input_number
       012E  _input
       012F  _input_number
       0130  _psource
       0131  _level
       0132  _audio
       0133  _volume
       0134  _mute_level
       0135  _volume_hundreds
       0136  _volume_tens
       0137  _volume_ones
       0138  _volume_hundreds1
       0139  _volume_tens1
       013A  _volume_ones1
       013B  _multi
       013C  _ext_volume
       013D  _ext_volume_hundreds
       013E  _ext_volume_tens
       013F  _ext_volume_ones
       0140  _ext_volume_hundreds1
       0141  _ext_volume_tens1
       0142  _ext_volume_ones1
       0143  _communication_mode
       0144  _communication_monitor_counter
       0146  _display_max
       0147  _display_min
       0148  _screen_display
       0149  _setup
       014A  _speaker
       014B  _mode
       014C  _setup_screen_mode
       014D  _output
       014E  _pb
       014F  _led_refresh
       0150  _input_refresh
       0151  _assigns_input_source
       0152  _aes75_input_source
       0153  _aes110_input_source
       0154  _sdi12_input_source
       0155  _sdi34_input_source
       0156  _audio_source_max
       0157  _audio_source_min
       0158  _assign_source
       0159  _assign_input
       015A  _analog_input_source
       015B  _analog_available
       015C  _dialnorm_settings
       015D  _format
       015E  _dialnorm
       015F  _configuration
       0160  _speaker_mute
       0161  _format1
       0162  _dialnorm1
       0163  _configuration1
       0164  _reference_lock
       0165  _mixlevel
       0166  _mixlevel1
       0167  _mixlevel_pgm
       0168  _mixlevel_max
       0169  _dialnorm_pgm
       016A  _dialnorm_max
       016B  _dialnorm_min
       016C  _mixlevel_min
       016D  _frame_rate
       016E  _frame_rate1
       016F  _data_rate
       0170  _data_rate1
       0171  _output4_settings
       0172  _save_source
       0173  _prologic
       0174  _prologic_hold
       0175  _command3
       0176  _voiceover
       0177  _voiceover_tally
       0178  _monitor_output
       0179  _dim_level
       017A  _dim_hundreds
       017B  _dim_tens
       017C  _dim_ones
       017D  _cal_level
       017E  _cal_hundreds
       017F  _cal_tens
       0180  _cal_ones
       0181  _mix_information_change
       0182  _gain_index
       0183  _user_change
       0184  _extended_bitstream_request
       0185  _extended_bitstream_request_rec
       0186  _extended_bitstream_request_data
       0187  _system_setup
       0188  _program_max
       0189  _setup_max
       018A  _setup_min
       018B  _aes75_enabled
       018C  _aes110_enabled
       018D  _analog_enabled
       018E  _sdi12_enabled
       018F  _sdi34_enabled
       0190  _inputs_enabled
       0191  _assignment1
       0192  _assignment2
       0193  _assignment3
       0194  _assignment4
       0195  _assign
       0196  _assign_max
       0197  _assign_min
       0198  _sdi_available
       0199  _input_hold
       019A  _op_line1
       01A3  _op_line2
       01AC  _op_line3
       01B5  _line2
       01BE  _mute_temp
       01C7  _line4
       01D0  _information
       01D9  _loading
       01E2  _ref_input
       01EB  _presets
       01F4  _presetL
       01FD  _presetR
       0206  _line5
       020F  _ext_vol
       0218  _mix_mode
       0221  _gain
       022A  _save
       0233  _error
       023C  _no_com0
       0245  _output4_setup
       024E  _monitor_mode_setup
       0257  _speaker_setup
       0260  _output_setup
       0269  _mode_setup
       0272  _dim_setup
       027B  _cal_setup
       0284  _dialnorm_setup
       028D  _All
       0296  _multi_setup
       029F  _MonitorOutput
       02A8  _SysSetup
       02B1  _AssSetup
       02BA  _FavSetup
       02C3  _VerSetup
       02CC  _ExitSetup
       02D5  _InputSetup
       02DE  _DataRate
       02E7  _FrameRate
       02F0  _MixLevel
       02F9  _DialNorm
       0302  _AssignSetup
       030B  _VersionDis
       0314  _InputDis
       031D  _Information1Enabled
       031E  _Information2Enabled
       031F  _Information3Enabled
       0320  _Information4Enabled
       0321  _Information1
       032A  _Information2
       0333  _Information3
       033C  _Information4
       0345  _NoAudio
       034E  _NoLock
       0357  _ramp_volume_level
       0358  _pmode
       0359  _ramp_volume_counter
       035B  _mode_select
       035C  _monitor_mode_output
       035D  _led_shift
       035E  _source_encoder_pressed
       035F  _encoder_state1
       0360  _encoder_state2
       0361  _encoder_state2_large
       0362  _encoder_state2_fine
       0363  _counter
       0364  _LARGE_change
       0365  _FINE_change
       0366  _FINE_counter
       0367  _volume_setup_level
       0368  _volume_setup_hundreds
       0369  _volume_setup_tens
       036A  _volume_setup_ones
       036B  _volume_setup
       0374  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0374   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0374  _copyright_pgm
       0374  __bss_start
       0375  _originalbitstream_pgm
       0376  _roomtype_pgm
       0377  _rfmodulation_pgm
       0378  _surroundmix_pgm
       0379  _centermix_pgm
       037A  _dolbysurround_pgm
       037B  _dolbybitstream_pgm
       037C  _compression1
       037D  _dynamicrange1
       037E  _lorocenter1
       037F  _ltrtcenter1
       0380  _lorosurround1
       0381  _ltrtsurround1
       0382  _stereodownmix1
       0383  _dolbysurroundex1
       0384  _dolbyheadphone1
       0385  _adconverter1
       0386  _surround90phase1
       0387  _surround3dbattn1
       0388  _lfelowpass1
       0389  _bandwidthlowpass1
       038A  _dchighpass1
       038B  _copyright1
       038C  _originalbitstream1
       038D  _bitdepth1
       038E  _samplerate1
       038F  _roomtype1
       0390  _endgain1
       0391  _begingain1
       0392  _rfovermodulation1
       0393  _surroundmix1
       0394  _centermix1
       0395  _dolbysurround1
       0396  _dolbybitstream1
       0397  _compression
       0398  _dynamicrange
       0399  _lorocenter
       039A  _ltrtcenter
       039B  _lorosurround
       039C  _ltrtsurround
       039D  _stereodownmix
       039E  _dolbysurroundex
       039F  _dolbyheadphone
       03A0  _adconverter
       03A1  _surround90phase
       03A2  _surround3dbattn
       03A3  _lfelowpass
       03A4  _bandwidthlowpass
       03A5  _dchighpass
       03A6  _copyright
       03A7  _originalbitstream
       03A8  _bitdepth
       03A9  _samplerate
       03AA  _roomtype
       03AB  _endgain
       03AC  _begingain
       03AD  _rfovermodulation
       03AE  _surroundmix
       03AF  _centermix
       03B0  _dolbysurround
       03B1  _dolbybitstream
       03B2  _commandR8
       03B3  _commandR7
       03B4  _commandR6
       03B5  _commandR5
       03B6  _commandR4
       03B7  _commandR3
       03B8  _commandR2
       03B9  _commandR1
       03BA  _commandL8
       03BB  _commandL7
       03BC  _commandL6
       03BD  _commandL5
       03BE  _commandL4
       03BF  _commandL3
       03C0  _commandL2
       03C1  _commandL1
       03C2  _command11
       03C3  _command10
       03C4  _command9
       03C5  _command8
       03C6  _command7
       03C7  _command6
       03C8  _command5
       03C9  _command4
       03CA  _no_com
       03CB  _leds
       03CC  _pushbuttons
       03CD  _setup_sequence
       03CE  _mode_select1
       03CF  _preset_counter
       03D1  _preset_hold
       03D2  _pb_counter
       03D3  _pb_release
       03D4  _rx_buffer
       03E8  _uart_rx_data0
       03E9  _uart_tx_data0
       03EA  _uart_rx_buffer0
       042B  _sdi_data_in
       042C  _uart_received1
       042D  _uart_tx_data1
       042E  _transmit_counter1
       0430  _com_counter1
       0432  _transmit_counter0
       0434  _com_counter0
       0436  _HD_SD
       0437  _communication_refresh
       0438  _command2
       0439  _command1
       043A  _activity_counter
       043C  _refresh
       043D  _switch2_counter
       043E  _release2
       043F  _switch1_counter
       0440  _release1
       0441  _encoder_action2
       0442  _encoder_action1
       0443  _shaft_encoder2
       0444  _shaft_encoder1
       0445  _encoder2_data
       0446  _encoder1_data
       0447  _switch2
       0449  _switch1
       044B  __bss_end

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
RotaryEncoder.o	[ RotaryEncoder.c ]
<library>	[ div8s.s, div8u.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s, eepromr.s, eepromw.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

