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
                           idata   0450   0276 =    630. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C6  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C6   9016 =  36886. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0363  __start
       0363  __text_start
       0385  _exit
       0386  _initialization
       03A0  _port_init
       03BC  _PROCESS_INFORMATION_INCREMENT
       0514  _PROCESS_INFORMATION_DECREMENT
       0660  _LEFT_ENCODER_UPDATE
       07C0  _RIGHT_ENCODER_UPDATE
       09BA  _PROCESS_AUDIO_SOURCE
       0A99  _PROCESS_MIX_SOURCES
       0ACE  _ISOLATE_ONES_DIGIT
       0AE4  _ISOLATE_TENS_DIGIT
       0AF5  _PROCESS_PRESET_SOURCES
       0C94  _PROCESS_SETUP_SOURCES
       0D73  _PROCESS_SYSTEM_SETUP_SOURCES
       0D79  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0E80  _PROCESS_REFERENCE_SOURCE
       0EB4  _PROCESS_DOLBYDIGITAL_INFORMATION
       0ED7  _PROCESS_DOLBYE_INFORMATION
       0EFA  _PROCESS_DE_CONFIGURATION_INFORMATION
       1204  _PROCESS_DD_CONFIGURATION_INFORMATION
       13EE  _PROCESS_BITDEPTH_INFORMATION
       14B8  _PROCESS_DOLBYBITSTREAM_INFORMATION
       1581  _PROCESS_DOLBYSURROUND_INFORMATION
       15DE  _PROCESS_CENTERMIX_INFORMATION
       1636  _PROCESS_SURROUNDMIX_INFORMATION
       168C  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       173A  _PROCESS_LOROSURROUND_INFORMATION
       17E8  _PROCESS_LTRTCENTER_INFORMATION
       1896  _PROCESS_LOROCENTER_INFORMATION
       1944  _PROCESS_ROOMTYPE_INFORMATION
       199F  _PROCESS_COMPRESSION_INFORMATION
       19F4  _PROCESS_DYNAMICRANGE_INFORMATION
       1A49  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1A9F  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1AF5  _PROCESS_STEREODOWNMIX_INFORMATION
       1B4B  _PROCESS_RFMODULATION_INFORMATION
       1B7A  _PROCESS_SAMPLERATE_INFORMATION
       1BDB  _PROCESS_BEGINGAIN_INFORMATION
       1C04  _PROCESS_ENDGAIN_INFORMATION
       1C2D  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1C58  _PROCESS_COPYRIGHT_INFORMATION
       1C83  _PROCESS_DCHIGHPASS_INFORMATION
       1CB0  _PROCESS_LFELOWPASS_INFORMATION
       1CDD  _PROCESS_SURROUND3DBATTN_INFORMATION
       1D0A  _PROCESS_SURROUND90PHASE_INFORMATION
       1D37  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1D64  _PROCESS_ADCONVERTER_INFORMATION
       1D8D  _PROCESS_FRAMERATE_INFORMATION
       1E4F  _PROCESS_DATARATE_INFORMATION
       1F44  _PROCESS_DIALNORM_INFORMATION
       20F7  _PROCESS_MIXLEVEL_INFORMATION
       226E  _PROCESS_METADATA_INFORMATION
       2365  _PROCESS_VOLUME_INFORMATION
       25E5  _PROCESS_EXT_VOLUME_INFORMATION
       2863  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2884  _PROCESS_OUTPUT4_INFORMATION
       28A5  _PROCESS_MONITOR_MODE_INFORMATION
       28C5  _PROCESS_CALIBRATION_INFORMATION
       2B49  _UPDATE_DISPLAY
       2CCB  _ACTIVITY_MONITOR
       2DB2  _COMMUNICATION_MONITOR
       2E4E  _PROCESS_PUSHBUTTONS
       2E55  _READ_SWITCHES
       2E5D  _TRANSLATE_SWITCHES
       2E7C  _DEBOUNCE_PUSHBUTTONS
       2E90  _TRANSLATE_PUSHBUTTONS
       3437  _SHIFT_OUT_LEDS
       3466  _SAVE_INPUT_SOURCE_INFORMATION
       34AE  _DATA_initialization
       3501  _ANALOG_CHECK
       3505  _main
       35C4  _wait
       35CC  _INVERT_DATA
       35D8  _MIRROR
       3604  _wait_ms
       3618  _wait_us
       362D  _watchdog_init
       3631  _READ_ENCODER1
       3633  _DEBOUNCE_ENCODER1
       364A  _READ_SHAFT_ENCODER1
       364C  _TRANSLATE_SHAFT_ENCODER1
       3670  _PROCESS_SHAFT_ENCODER1
       3717  _READ_ENCODER2
       3719  _DEBOUNCE_ENCODER2
       3730  _SHAFT_ENCODER2
       3738  _READ_SHAFT_ENCODER2
       373A  _TRANSLATE_SHAFT_ENCODER2
       375E  _PROCESS_SHAFT_ENCODER2
       3809  _SAVE_SOURCE
       380F  _SOURCE_CHANGE
       384E  _PROCESS_VOLUME_SETUP_INFORMATION
       3AD8  _RETURN_FROM_INPUT_SCREEN
       3C2E  _PROCESS_SOURCE_INCREMENT
       3D58  _PROCESS_SOURCE_DECREMENT
       3E82  _SHIFT_OUT
       3E95  _EEPROM_initialization
       3E99  _SAVE_DATA
       3EAA  _READ_BOARD_ISSUE
       3EBD  _SAVE_MODE_IN_EEPROM
       3F1A  _RECALL_MODE_FROM_EEPROM
       3FB9  _RECALL
       3FD9  _SAVE
       4056  _SIEMENS8_lcd_initialization
       4081  _SIEMENS8_lcd_display
       4095  _SIEMENS8_lcd_write_data
       409E  _SIEMENS8_UDC_CREATOR
       40B2  _SIEMENS8_ROW_CREATOR
       40C6  _RENCAppendStatusBit
       40EA  _SWITCH_ENCODER1
       40F2  _TRANSLATE_ENCODER1
       41CD  _SHAFT_ENCODER1
       41D8  _SWITCH_ENCODER2
       41E0  _TRANSLATE_ENCODER2
       422C  _uart0_init
       4243  _uart0_rx_isr
       427B  _UART0_disable
       427D  _UART0_enable
       427F  _uart1_init
       4290  _UART0_setup
       4300  _UART0_transmit_counter
       4578  _UART0_receive
       458C  _UART0_transmit
       4595  _UART0_RX_RESET
       459C  _UART0_receive_buffer
       45C6  _UART0_translate
       48C6  _UART0_com_check
       48E2  _UART1_transmit_counter
       4951  _UART1_receive
       4970  _UART1_transmit
       4977  _UART1_RX_RESET
       4986  _UART1_translate
       4AD0  _UART1_com_check
       4AE8  mod8s
       4AEC  div8s
       4AFA  mod8u
       4AFC  div8u
       4AFD  xdiv8u
       4B12  pop_xgset00FC
       4B19  pop_xgsetF0FC
       4B24  push_xgsetF0FC
       4B26  push_xgset30FC
       4B28  push_xgset00FC
       4B2A  push_xgset003C
       4B2F  push_xgset300C
       4B34  pop_xgset300C
       4B39  push_xgsetF000
       4B3E  pop_xgsetF000
       4B43  push_xgset303C
       4B4A  pop_xgset303C
       4B51  lsl16
       4B58  _EEPROMread
       4B5F  _EEPROMwrite
       4B6E  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0276 =    630. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _pairSelect
       0101  _pairSelectP
       0102  _pairEncoderPressed
       0103  _encoderSwitchToggle
       0105  _thirtyTwoSelect
       0107  _save_source_counter
       0109  _data_available1
       010A  _uart_byte1
       010B  _sdi_carrier_lock
       010C  _sdi_audio_lock
       010D  _sdi_check
       010E  _sdi_check_counter
       010F  _sdi_data_out1
       0110  _sdi_data_out2
       0111  _information_refresh
       0112  _tx_send_data0
       0113  _rx_index0
       0114  _uart_received_POUND0
       0115  _uart_received_DOLLAR0
       0116  _translate_index0
       0117  _POUND_index
       0118  _DOLLAR_index
       0119  _mute
       011A  _analog
       011B  _multi_mode
       011C  _preset
       011D  _preset_tally
       011E  _preset_left_or_right
       011F  _preset_index
       0120  _preset_selector
       0121  _reference
       0122  _screen
       0123  _display
       0124  _source
       0125  _s_input_number
       0126  _input
       0127  _input_number
       0128  _psource
       0129  _level
       012A  _audio
       012B  _volume
       012C  _mute_level
       012D  _volume_hundreds
       012E  _volume_tens
       012F  _volume_ones
       0130  _volume_hundreds1
       0131  _volume_tens1
       0132  _volume_ones1
       0133  _multi
       0134  _ext_volume
       0135  _ext_volume_hundreds
       0136  _ext_volume_tens
       0137  _ext_volume_ones
       0138  _ext_volume_hundreds1
       0139  _ext_volume_tens1
       013A  _ext_volume_ones1
       013B  _communication_mode
       013C  _communication_monitor_counter
       013E  _display_max
       013F  _display_min
       0140  _screen_display
       0141  _setup
       0142  _speaker
       0143  _mode
       0144  _setup_screen_mode
       0145  _output
       0146  _pb
       0147  _led_refresh
       0148  _input_refresh
       0149  _assigns_input_source
       014A  _aes75_input_source
       014B  _aes110_input_source
       014C  _sdi12_input_source
       014D  _sdi34_input_source
       014E  _audio_source_max
       014F  _audio_source_min
       0150  _assign_source
       0151  _assign_input
       0152  _analog_input_source
       0153  _analog_available
       0154  _dialnorm_settings
       0155  _format
       0156  _dialnorm
       0157  _configuration
       0158  _speaker_mute
       0159  _format1
       015A  _dialnorm1
       015B  _configuration1
       015C  _reference_lock
       015D  _mixlevel
       015E  _mixlevel1
       015F  _mixlevel_pgm
       0160  _mixlevel_max
       0161  _dialnorm_pgm
       0162  _dialnorm_max
       0163  _dialnorm_min
       0164  _mixlevel_min
       0165  _frame_rate
       0166  _frame_rate1
       0167  _data_rate
       0168  _data_rate1
       0169  _output4_settings
       016A  _save_source
       016B  _prologic
       016C  _prologic_hold
       016D  _command3
       016E  _voiceover
       016F  _voiceover_tally
       0170  _monitor_output
       0171  _dim_level
       0172  _dim_hundreds
       0173  _dim_tens
       0174  _dim_ones
       0175  _cal_level
       0176  _cal_hundreds
       0177  _cal_tens
       0178  _cal_ones
       0179  _mix_information_change
       017A  _gain_index
       017B  _user_change
       017C  _extended_bitstream_request
       017D  _extended_bitstream_request_rec
       017E  _extended_bitstream_request_data
       017F  _system_setup
       0180  _program_max
       0181  _setup_max
       0182  _setup_min
       0183  _aes75_enabled
       0184  _aes110_enabled
       0185  _analog_enabled
       0186  _sdi12_enabled
       0187  _sdi34_enabled
       0188  _inputs_enabled
       0189  _assignment1
       018A  _assignment2
       018B  _assignment3
       018C  _assignment4
       018D  _assign
       018E  _assign_max
       018F  _assign_min
       0190  _sdi_available
       0191  _input_hold
       0192  _op_line1
       019B  _op_line2
       01A4  _op_line3
       01AD  _line2
       01B6  _mute_temp
       01BF  _line4
       01C8  _information
       01D1  _loading
       01DA  _ref_input
       01E3  _presets
       01EC  _presetL
       01F5  _presetR
       01FE  _line5
       0207  _ext_vol
       0210  _mix_mode
       0219  _gain
       0222  _save
       022B  _error
       0234  _no_com0
       023D  _output4_setup
       0246  _monitor_mode_setup
       024F  _speaker_setup
       0258  _output_setup
       0261  _mode_setup
       026A  _dim_setup
       0273  _cal_setup
       027C  _dialnorm_setup
       0285  _All
       028E  _multi_setup
       0297  _MonitorOutput
       02A0  _SysSetup
       02A9  _AssSetup
       02B2  _FavSetup
       02BB  _VerSetup
       02C4  _ExitSetup
       02CD  _InputSetup
       02D6  _DataRate
       02DF  _FrameRate
       02E8  _MixLevel
       02F1  _DialNorm
       02FA  _AssignSetup
       0303  _VersionDis
       030C  _InputDis
       0315  _Information1Enabled
       0316  _Information2Enabled
       0317  _Information3Enabled
       0318  _Information4Enabled
       0319  _Information1
       0322  _Information2
       032B  _Information3
       0334  _Information4
       033D  _NoAudio
       0346  _NoLock
       034F  _ramp_volume_level
       0350  _pmode
       0351  _ramp_volume_counter
       0353  _mode_select
       0354  _monitor_mode_output
       0355  _led_shift
       0356  _source_encoder_pressed
       0357  _encoder_state1
       0358  _encoder_state2
       0359  _encoder_state2_large
       035A  _encoder_state2_fine
       035B  _counter
       035C  _LARGE_change
       035D  _FINE_change
       035E  _FINE_counter
       035F  _volume_setup_level
       0360  _volume_setup_hundreds
       0361  _volume_setup_tens
       0362  _volume_setup_ones
       0363  _volume_setup
       036C  _uart_rx_index0
       036D  _uart_tx_index0
       036E  _uart_received0
       036F  _rx_index_temp0
       0370  _uart_sort_data0
       0371  _uart_new_data_sorted0
       0372  _data_available0
       0373  _uart_byte0
       0374  _uart_byte0_next
       0375  _uart_received_dollar
       0376  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0376   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0376  _HD_SD
       0376  __bss_start
       0377  _copyright_pgm
       0378  _originalbitstream_pgm
       0379  _roomtype_pgm
       037A  _rfmodulation_pgm
       037B  _surroundmix_pgm
       037C  _centermix_pgm
       037D  _dolbysurround_pgm
       037E  _dolbybitstream_pgm
       037F  _compression1
       0380  _dynamicrange1
       0381  _lorocenter1
       0382  _ltrtcenter1
       0383  _lorosurround1
       0384  _ltrtsurround1
       0385  _stereodownmix1
       0386  _dolbysurroundex1
       0387  _dolbyheadphone1
       0388  _adconverter1
       0389  _surround90phase1
       038A  _surround3dbattn1
       038B  _lfelowpass1
       038C  _bandwidthlowpass1
       038D  _dchighpass1
       038E  _copyright1
       038F  _originalbitstream1
       0390  _bitdepth1
       0391  _samplerate1
       0392  _roomtype1
       0393  _endgain1
       0394  _begingain1
       0395  _rfovermodulation1
       0396  _surroundmix1
       0397  _centermix1
       0398  _dolbysurround1
       0399  _dolbybitstream1
       039A  _compression
       039B  _dynamicrange
       039C  _lorocenter
       039D  _ltrtcenter
       039E  _lorosurround
       039F  _ltrtsurround
       03A0  _stereodownmix
       03A1  _dolbysurroundex
       03A2  _dolbyheadphone
       03A3  _adconverter
       03A4  _surround90phase
       03A5  _surround3dbattn
       03A6  _lfelowpass
       03A7  _bandwidthlowpass
       03A8  _dchighpass
       03A9  _copyright
       03AA  _originalbitstream
       03AB  _bitdepth
       03AC  _samplerate
       03AD  _roomtype
       03AE  _endgain
       03AF  _begingain
       03B0  _rfovermodulation
       03B1  _surroundmix
       03B2  _centermix
       03B3  _dolbysurround
       03B4  _dolbybitstream
       03B5  _commandR8
       03B6  _commandR7
       03B7  _commandR6
       03B8  _commandR5
       03B9  _commandR4
       03BA  _commandR3
       03BB  _commandR2
       03BC  _commandR1
       03BD  _commandL8
       03BE  _commandL7
       03BF  _commandL6
       03C0  _commandL5
       03C1  _commandL4
       03C2  _commandL3
       03C3  _commandL2
       03C4  _commandL1
       03C5  _command11
       03C6  _command10
       03C7  _command9
       03C8  _command8
       03C9  _command7
       03CA  _command6
       03CB  _command5
       03CC  _command4
       03CD  _command2
       03CE  _command1
       03CF  _no_com
       03D0  _leds
       03D1  _pushbuttons
       03D2  _setup_sequence
       03D3  _activity_counter
       03D5  _communication_refresh
       03D6  _mode_select1
       03D7  _refresh
       03D8  _preset_counter
       03DA  _preset_hold
       03DB  _pb_counter
       03DC  _pb_release
       03DD  _rx_buffer
       03F1  _sdi_data_in
       03F2  _uart_received1
       03F3  _uart_tx_data1
       03F4  _transmit_counter1
       03F6  _com_counter1
       03F8  _transmit_counter0
       03FA  _com_counter0
       03FC  _switch2_counter
       03FD  _release2
       03FE  _switch1_counter
       03FF  _release1
       0400  _encoder_action2
       0401  _encoder_action1
       0402  _shaft_encoder2
       0403  _shaft_encoder1
       0404  _encoder2_data
       0405  _encoder1_data
       0406  _switch2
       0408  _switch1
       040A  _uart_rx_data0
       040B  _uart_tx_data0
       040C  _uart_rx_buffer0
       044D  __bss_end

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
UARTAt128.o	[ UARTAt128.c ]
<library>	[ div8s.s, div8u.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s, eepromr.s, eepromw.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

