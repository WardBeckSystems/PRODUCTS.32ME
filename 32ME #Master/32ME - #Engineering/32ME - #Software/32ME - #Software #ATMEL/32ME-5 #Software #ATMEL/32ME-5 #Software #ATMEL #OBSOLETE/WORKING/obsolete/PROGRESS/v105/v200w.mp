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
                           idata   0450   0278 =    632. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C8  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C8   925A =  37466. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0364  __start
       0364  __text_start
       0386  _exit
       0387  _initialization
       03A1  _port_init
       03BD  _PROCESS_INFORMATION_INCREMENT
       0515  _PROCESS_INFORMATION_DECREMENT
       0661  _LEFT_ENCODER_UPDATE
       07C1  _RIGHT_ENCODER_UPDATE
       09BF  _PROCESS_AUDIO_SOURCE
       0A9E  _PROCESS_MIX_SOURCES
       0AD3  _ISOLATE_ONES_DIGIT
       0AE9  _ISOLATE_TENS_DIGIT
       0AFA  _PROCESS_PRESET_SOURCES
       0C99  _PROCESS_SETUP_SOURCES
       0D78  _PROCESS_SYSTEM_SETUP_SOURCES
       0D7E  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0E85  _PROCESS_REFERENCE_SOURCE
       0EB9  _PROCESS_DOLBYDIGITAL_INFORMATION
       0EDC  _PROCESS_DOLBYE_INFORMATION
       0EFF  _PROCESS_DE_CONFIGURATION_INFORMATION
       1209  _PROCESS_DD_CONFIGURATION_INFORMATION
       13F3  _PROCESS_BITDEPTH_INFORMATION
       14BD  _PROCESS_DOLBYBITSTREAM_INFORMATION
       1586  _PROCESS_DOLBYSURROUND_INFORMATION
       15E3  _PROCESS_CENTERMIX_INFORMATION
       163B  _PROCESS_SURROUNDMIX_INFORMATION
       1691  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       173F  _PROCESS_LOROSURROUND_INFORMATION
       17ED  _PROCESS_LTRTCENTER_INFORMATION
       189B  _PROCESS_LOROCENTER_INFORMATION
       1949  _PROCESS_ROOMTYPE_INFORMATION
       19A4  _PROCESS_COMPRESSION_INFORMATION
       19F9  _PROCESS_DYNAMICRANGE_INFORMATION
       1A4E  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1AA4  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1AFA  _PROCESS_STEREODOWNMIX_INFORMATION
       1B50  _PROCESS_RFMODULATION_INFORMATION
       1B7F  _PROCESS_SAMPLERATE_INFORMATION
       1BE0  _PROCESS_BEGINGAIN_INFORMATION
       1C09  _PROCESS_ENDGAIN_INFORMATION
       1C32  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1C5D  _PROCESS_COPYRIGHT_INFORMATION
       1C88  _PROCESS_DCHIGHPASS_INFORMATION
       1CB5  _PROCESS_LFELOWPASS_INFORMATION
       1CE2  _PROCESS_SURROUND3DBATTN_INFORMATION
       1D0F  _PROCESS_SURROUND90PHASE_INFORMATION
       1D3C  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1D69  _PROCESS_ADCONVERTER_INFORMATION
       1D92  _PROCESS_FRAMERATE_INFORMATION
       1E54  _PROCESS_DATARATE_INFORMATION
       1F49  _PROCESS_DIALNORM_INFORMATION
       20FC  _PROCESS_MIXLEVEL_INFORMATION
       2273  _PROCESS_METADATA_INFORMATION
       236A  _PROCESS_VOLUME_INFORMATION
       25EA  _PROCESS_EXT_VOLUME_INFORMATION
       2868  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2889  _PROCESS_OUTPUT4_INFORMATION
       28AA  _PROCESS_MONITOR_MODE_INFORMATION
       28CA  _PROCESS_CALIBRATION_INFORMATION
       2B4E  _UPDATE_DISPLAY
       2CD0  _ACTIVITY_MONITOR
       2DB7  _COMMUNICATION_MONITOR
       2E53  _PROCESS_PUSHBUTTONS
       2E5A  _READ_SWITCHES
       2E62  _TRANSLATE_SWITCHES
       2E81  _DEBOUNCE_PUSHBUTTONS
       2E95  _TRANSLATE_PUSHBUTTONS
       343C  _SHIFT_OUT_LEDS
       346B  _SAVE_INPUT_SOURCE_INFORMATION
       34B3  _DATA_initialization
       3506  _ANALOG_CHECK
       350A  _main
       35C9  _wait
       35D1  _INVERT_DATA
       35DD  _MIRROR
       3609  _wait_ms
       361D  _wait_us
       3632  _watchdog_init
       3636  _READ_ENCODER1
       3638  _DEBOUNCE_ENCODER1
       364F  _READ_SHAFT_ENCODER1
       3651  _TRANSLATE_SHAFT_ENCODER1
       3675  _PROCESS_SHAFT_ENCODER1
       371C  _READ_ENCODER2
       371E  _DEBOUNCE_ENCODER2
       3735  _SHAFT_ENCODER2
       373D  _READ_SHAFT_ENCODER2
       373F  _TRANSLATE_SHAFT_ENCODER2
       3763  _PROCESS_SHAFT_ENCODER2
       380E  _SAVE_SOURCE
       3814  _SOURCE_CHANGE
       3853  _PROCESS_VOLUME_SETUP_INFORMATION
       3ADD  _RETURN_FROM_INPUT_SCREEN
       3C33  _PROCESS_SOURCE_INCREMENT
       3D5D  _PROCESS_SOURCE_DECREMENT
       3E87  _SHIFT_OUT
       3E9A  _AMS8Init32SelectorIO
       3EC0  _AMS8ToggleSelector
       3ED8  AMS8-5.c:AMS832SelectorOn
       3EE5  AMS8-5.c:AMS832SelectorOff
       3EF2  AMS8-5.c:AMS864SelectorOn
       3EFF  AMS8-5.c:AMS864SelectorOff
       3F0C  _EEPROM_initialization
       3F10  _SAVE_DATA
       3F21  _READ_BOARD_ISSUE
       3F34  _SAVE_MODE_IN_EEPROM
       3F91  _RECALL_MODE_FROM_EEPROM
       4030  _RECALL
       4050  _SAVE
       40CD  _SIEMENS8_lcd_initialization
       40F8  _SIEMENS8_lcd_display
       410C  _SIEMENS8_lcd_write_data
       4115  _SIEMENS8_UDC_CREATOR
       4129  _SIEMENS8_ROW_CREATOR
       413D  _RENCAppendStatusBit
       4161  _SWITCH_ENCODER1
       4169  _TRANSLATE_ENCODER1
       4244  _SHAFT_ENCODER1
       424F  _SWITCH_ENCODER2
       4257  _TRANSLATE_ENCODER2
       42A3  _uart0_init
       42BA  _uart0_rx_isr
       42F2  _UART0_disable
       42F4  _UART0_enable
       42F6  _uart1_init
       4307  _UART0_setup
       4377  _UART0_transmit_counter
       45EF  _UART0_receive
       4603  _UART0_transmit
       460C  _UART0_RX_RESET
       4613  _UART0_receive_buffer
       463D  _UART0_translate
       493D  _UART0_com_check
       4959  _UART1_transmit_counter
       49C8  _UART1_receive
       49E7  _UART1_transmit
       49EE  _UART1_RX_RESET
       49FD  _UART1_translate
       4B47  _UART1_com_check
       4B5F  _atmelReadPin
       4BA4  _atmelWrite
       4BC2  _atmelIOPortInit
       4C0B  mod8s
       4C0F  div8s
       4C1D  mod8u
       4C1F  div8u
       4C20  xdiv8u
       4C35  pop_xgset00FC
       4C3C  pop_xgsetF0FC
       4C47  push_xgsetF0FC
       4C49  push_xgset30FC
       4C4B  push_xgset00FC
       4C4D  push_xgset003C
       4C52  push_xgset300C
       4C57  pop_xgset300C
       4C5C  push_xgsetF000
       4C61  pop_xgsetF000
       4C66  push_xgset303C
       4C6D  pop_xgset303C
       4C74  lsl16
       4C7B  _EEPROMread
       4C82  _EEPROMwrite
       4C91  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0278 =    632. bytes (rel,con,ram)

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
       036C  AMS8-5.c:selectorToggle
       036E  _uart_rx_index0
       036F  _uart_tx_index0
       0370  _uart_received0
       0371  _rx_index_temp0
       0372  _uart_sort_data0
       0373  _uart_new_data_sorted0
       0374  _data_available0
       0375  _uart_byte0
       0376  _uart_byte0_next
       0377  _uart_received_dollar
       0378  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0378   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0378  _HD_SD
       0378  __bss_start
       0379  _copyright_pgm
       037A  _originalbitstream_pgm
       037B  _roomtype_pgm
       037C  _rfmodulation_pgm
       037D  _surroundmix_pgm
       037E  _centermix_pgm
       037F  _dolbysurround_pgm
       0380  _dolbybitstream_pgm
       0381  _compression1
       0382  _dynamicrange1
       0383  _lorocenter1
       0384  _ltrtcenter1
       0385  _lorosurround1
       0386  _ltrtsurround1
       0387  _stereodownmix1
       0388  _dolbysurroundex1
       0389  _dolbyheadphone1
       038A  _adconverter1
       038B  _surround90phase1
       038C  _surround3dbattn1
       038D  _lfelowpass1
       038E  _bandwidthlowpass1
       038F  _dchighpass1
       0390  _copyright1
       0391  _originalbitstream1
       0392  _bitdepth1
       0393  _samplerate1
       0394  _roomtype1
       0395  _endgain1
       0396  _begingain1
       0397  _rfovermodulation1
       0398  _surroundmix1
       0399  _centermix1
       039A  _dolbysurround1
       039B  _dolbybitstream1
       039C  _compression
       039D  _dynamicrange
       039E  _lorocenter
       039F  _ltrtcenter
       03A0  _lorosurround
       03A1  _ltrtsurround
       03A2  _stereodownmix
       03A3  _dolbysurroundex
       03A4  _dolbyheadphone
       03A5  _adconverter
       03A6  _surround90phase
       03A7  _surround3dbattn
       03A8  _lfelowpass
       03A9  _bandwidthlowpass
       03AA  _dchighpass
       03AB  _copyright
       03AC  _originalbitstream
       03AD  _bitdepth
       03AE  _samplerate
       03AF  _roomtype
       03B0  _endgain
       03B1  _begingain
       03B2  _rfovermodulation
       03B3  _surroundmix
       03B4  _centermix
       03B5  _dolbysurround
       03B6  _dolbybitstream
       03B7  _commandR8
       03B8  _commandR7
       03B9  _commandR6
       03BA  _commandR5
       03BB  _commandR4
       03BC  _commandR3
       03BD  _commandR2
       03BE  _commandR1
       03BF  _commandL8
       03C0  _commandL7
       03C1  _commandL6
       03C2  _commandL5
       03C3  _commandL4
       03C4  _commandL3
       03C5  _commandL2
       03C6  _commandL1
       03C7  _command11
       03C8  _command10
       03C9  _command9
       03CA  _command8
       03CB  _command7
       03CC  _command6
       03CD  _command5
       03CE  _command4
       03CF  _command2
       03D0  _command1
       03D1  _no_com
       03D2  _leds
       03D3  _pushbuttons
       03D4  _setup_sequence
       03D5  _activity_counter
       03D7  _communication_refresh
       03D8  _mode_select1
       03D9  _refresh
       03DA  _preset_counter
       03DC  _preset_hold
       03DD  _pb_counter
       03DE  _pb_release
       03DF  _rx_buffer
       03F3  _sdi_data_in
       03F4  _uart_received1
       03F5  _uart_tx_data1
       03F6  _transmit_counter1
       03F8  _com_counter1
       03FA  _transmit_counter0
       03FC  _com_counter0
       03FE  _switch2_counter
       03FF  _release2
       0400  _switch1_counter
       0401  _release1
       0402  _encoder_action2
       0403  _encoder_action1
       0404  _shaft_encoder2
       0405  _shaft_encoder1
       0406  _encoder2_data
       0407  _encoder1_data
       0408  _switch2
       040A  _switch1
       040C  _uart_rx_data0
       040D  _uart_tx_data0
       040E  _uart_rx_buffer0
       044F  __bss_end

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
Atmega128Driver.o	[ Atmega128Driver.c ]
<library>	[ div8s.s, div8u.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s, eepromr.s, eepromw.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

