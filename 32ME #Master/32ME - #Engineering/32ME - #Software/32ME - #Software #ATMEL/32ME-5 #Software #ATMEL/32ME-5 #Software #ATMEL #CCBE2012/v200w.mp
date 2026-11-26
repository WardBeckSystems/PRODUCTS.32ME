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
                           idata   0450   0279 =    633. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C9  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06CA   9262 =  37474. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0365  __start
       0365  __text_start
       0387  _exit
       0388  _initialization
       03A2  _port_init
       03BE  _PROCESS_INFORMATION_INCREMENT
       0516  _PROCESS_INFORMATION_DECREMENT
       0662  _LEFT_ENCODER_UPDATE
       07C2  _RIGHT_ENCODER_UPDATE
       09BC  _PROCESS_AUDIO_SOURCE
       0A9B  _PROCESS_MIX_SOURCES
       0AD0  _ISOLATE_ONES_DIGIT
       0AE6  _ISOLATE_TENS_DIGIT
       0AF7  _PROCESS_PRESET_SOURCES
       0C96  _PROCESS_SETUP_SOURCES
       0D75  _PROCESS_SYSTEM_SETUP_SOURCES
       0D7B  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0E82  _PROCESS_REFERENCE_SOURCE
       0EB6  _PROCESS_DOLBYDIGITAL_INFORMATION
       0ED9  _PROCESS_DOLBYE_INFORMATION
       0EFC  _PROCESS_DE_CONFIGURATION_INFORMATION
       1206  _PROCESS_DD_CONFIGURATION_INFORMATION
       13F0  _PROCESS_BITDEPTH_INFORMATION
       14BA  _PROCESS_DOLBYBITSTREAM_INFORMATION
       1583  _PROCESS_DOLBYSURROUND_INFORMATION
       15E0  _PROCESS_CENTERMIX_INFORMATION
       1638  _PROCESS_SURROUNDMIX_INFORMATION
       168E  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       173C  _PROCESS_LOROSURROUND_INFORMATION
       17EA  _PROCESS_LTRTCENTER_INFORMATION
       1898  _PROCESS_LOROCENTER_INFORMATION
       1946  _PROCESS_ROOMTYPE_INFORMATION
       19A1  _PROCESS_COMPRESSION_INFORMATION
       19F6  _PROCESS_DYNAMICRANGE_INFORMATION
       1A4B  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1AA1  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1AF7  _PROCESS_STEREODOWNMIX_INFORMATION
       1B4D  _PROCESS_RFMODULATION_INFORMATION
       1B7C  _PROCESS_SAMPLERATE_INFORMATION
       1BDD  _PROCESS_BEGINGAIN_INFORMATION
       1C06  _PROCESS_ENDGAIN_INFORMATION
       1C2F  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1C5A  _PROCESS_COPYRIGHT_INFORMATION
       1C85  _PROCESS_DCHIGHPASS_INFORMATION
       1CB2  _PROCESS_LFELOWPASS_INFORMATION
       1CDF  _PROCESS_SURROUND3DBATTN_INFORMATION
       1D0C  _PROCESS_SURROUND90PHASE_INFORMATION
       1D39  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1D66  _PROCESS_ADCONVERTER_INFORMATION
       1D8F  _PROCESS_FRAMERATE_INFORMATION
       1E51  _PROCESS_DATARATE_INFORMATION
       1F46  _PROCESS_DIALNORM_INFORMATION
       20F9  _PROCESS_MIXLEVEL_INFORMATION
       2270  _PROCESS_METADATA_INFORMATION
       2367  _PROCESS_VOLUME_INFORMATION
       25E7  _PROCESS_EXT_VOLUME_INFORMATION
       2865  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2886  _PROCESS_OUTPUT4_INFORMATION
       28A7  _PROCESS_MONITOR_MODE_INFORMATION
       28C7  _PROCESS_CALIBRATION_INFORMATION
       2B4B  _UPDATE_DISPLAY
       2CCD  _ACTIVITY_MONITOR
       2DB4  _COMMUNICATION_MONITOR
       2E50  _PROCESS_PUSHBUTTONS
       2E57  _READ_SWITCHES
       2E5F  _TRANSLATE_SWITCHES
       2E7E  _DEBOUNCE_PUSHBUTTONS
       2E92  _TRANSLATE_PUSHBUTTONS
       3439  _SHIFT_OUT_LEDS
       3468  _SAVE_INPUT_SOURCE_INFORMATION
       34B0  _DATA_initialization
       3503  _ANALOG_CHECK
       3507  _main
       35C6  _wait
       35CE  _INVERT_DATA
       35DA  _MIRROR
       3606  _wait_ms
       361A  _wait_us
       362F  _watchdog_init
       3633  _READ_ENCODER1
       3635  _DEBOUNCE_ENCODER1
       364C  _READ_SHAFT_ENCODER1
       364E  _TRANSLATE_SHAFT_ENCODER1
       3672  _PROCESS_SHAFT_ENCODER1
       3719  _READ_ENCODER2
       371B  _DEBOUNCE_ENCODER2
       3732  _SHAFT_ENCODER2
       373A  _READ_SHAFT_ENCODER2
       373C  _TRANSLATE_SHAFT_ENCODER2
       3760  _PROCESS_SHAFT_ENCODER2
       380B  _SAVE_SOURCE
       3811  _SOURCE_CHANGE
       3850  _PROCESS_VOLUME_SETUP_INFORMATION
       3ADA  _RETURN_FROM_INPUT_SCREEN
       3C30  _PROCESS_SOURCE_INCREMENT
       3D5A  _PROCESS_SOURCE_DECREMENT
       3E84  _SHIFT_OUT
       3E97  _AMS8Init32SelectorIO
       3EBE  _AMS8ToggleSelector
       3EDA  AMS8-5.c:AMS832SelectorOn
       3EE7  AMS8-5.c:AMS832SelectorOff
       3EF4  AMS8-5.c:AMS864SelectorOn
       3F01  AMS8-5.c:AMS864SelectorOff
       3F0E  _EEPROM_initialization
       3F12  _SAVE_DATA
       3F23  _READ_BOARD_ISSUE
       3F36  _SAVE_MODE_IN_EEPROM
       3F93  _RECALL_MODE_FROM_EEPROM
       4032  _RECALL
       4052  _SAVE
       40CF  _SIEMENS8_lcd_initialization
       40FA  _SIEMENS8_lcd_display
       410E  _SIEMENS8_lcd_write_data
       4117  _SIEMENS8_UDC_CREATOR
       412B  _SIEMENS8_ROW_CREATOR
       413F  _RENCAppendStatusBit
       4163  _SWITCH_ENCODER1
       416B  _TRANSLATE_ENCODER1
       4246  _SHAFT_ENCODER1
       4251  _SWITCH_ENCODER2
       4259  _TRANSLATE_ENCODER2
       42A5  _uart0_init
       42BC  _uart0_rx_isr
       42F4  _UART0_disable
       42F6  _UART0_enable
       42F8  _uart1_init
       4309  _UART0_setup
       4379  _UART0_transmit_counter
       45F4  _UART0_receive
       4608  _UART0_transmit
       4611  _UART0_RX_RESET
       4618  _UART0_receive_buffer
       4642  _UART0_translate
       4942  _UART0_com_check
       495E  _UART1_transmit_counter
       49CD  _UART1_receive
       49EC  _UART1_transmit
       49F3  _UART1_RX_RESET
       4A02  _UART1_translate
       4B4C  _UART1_com_check
       4B64  _atmelReadPin
       4BA9  _atmelWrite
       4BC7  _atmelIOPortInit
       4C10  mod8s
       4C14  div8s
       4C22  mod8u
       4C24  div8u
       4C25  xdiv8u
       4C3A  pop_xgset00FC
       4C41  pop_xgsetF0FC
       4C4C  push_xgsetF0FC
       4C4E  push_xgset30FC
       4C50  push_xgset00FC
       4C52  push_xgset003C
       4C57  push_xgset300C
       4C5C  pop_xgset300C
       4C61  push_xgsetF000
       4C66  pop_xgsetF000
       4C6B  push_xgset303C
       4C72  pop_xgset303C
       4C79  lsl16
       4C80  _EEPROMread
       4C87  _EEPROMwrite
       4C96  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0279 =    633. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _pairSelect
       0100  __data_start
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
       0378  _debugPairSelect
       0379  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0379   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0379  _HD_SD
       0379  __bss_start
       037A  _copyright_pgm
       037B  _originalbitstream_pgm
       037C  _roomtype_pgm
       037D  _rfmodulation_pgm
       037E  _surroundmix_pgm
       037F  _centermix_pgm
       0380  _dolbysurround_pgm
       0381  _dolbybitstream_pgm
       0382  _compression1
       0383  _dynamicrange1
       0384  _lorocenter1
       0385  _ltrtcenter1
       0386  _lorosurround1
       0387  _ltrtsurround1
       0388  _stereodownmix1
       0389  _dolbysurroundex1
       038A  _dolbyheadphone1
       038B  _adconverter1
       038C  _surround90phase1
       038D  _surround3dbattn1
       038E  _lfelowpass1
       038F  _bandwidthlowpass1
       0390  _dchighpass1
       0391  _copyright1
       0392  _originalbitstream1
       0393  _bitdepth1
       0394  _samplerate1
       0395  _roomtype1
       0396  _endgain1
       0397  _begingain1
       0398  _rfovermodulation1
       0399  _surroundmix1
       039A  _centermix1
       039B  _dolbysurround1
       039C  _dolbybitstream1
       039D  _compression
       039E  _dynamicrange
       039F  _lorocenter
       03A0  _ltrtcenter
       03A1  _lorosurround
       03A2  _ltrtsurround
       03A3  _stereodownmix
       03A4  _dolbysurroundex
       03A5  _dolbyheadphone
       03A6  _adconverter
       03A7  _surround90phase
       03A8  _surround3dbattn
       03A9  _lfelowpass
       03AA  _bandwidthlowpass
       03AB  _dchighpass
       03AC  _copyright
       03AD  _originalbitstream
       03AE  _bitdepth
       03AF  _samplerate
       03B0  _roomtype
       03B1  _endgain
       03B2  _begingain
       03B3  _rfovermodulation
       03B4  _surroundmix
       03B5  _centermix
       03B6  _dolbysurround
       03B7  _dolbybitstream
       03B8  _commandR8
       03B9  _commandR7
       03BA  _commandR6
       03BB  _commandR5
       03BC  _commandR4
       03BD  _commandR3
       03BE  _commandR2
       03BF  _commandR1
       03C0  _commandL8
       03C1  _commandL7
       03C2  _commandL6
       03C3  _commandL5
       03C4  _commandL4
       03C5  _commandL3
       03C6  _commandL2
       03C7  _commandL1
       03C8  _command11
       03C9  _command10
       03CA  _command9
       03CB  _command8
       03CC  _command7
       03CD  _command6
       03CE  _command5
       03CF  _command4
       03D0  _command2
       03D1  _command1
       03D2  _no_com
       03D3  _leds
       03D4  _pushbuttons
       03D5  _setup_sequence
       03D6  _activity_counter
       03D8  _communication_refresh
       03D9  _mode_select1
       03DA  _refresh
       03DB  _preset_counter
       03DD  _preset_hold
       03DE  _pb_counter
       03DF  _pb_release
       03E0  _rx_buffer
       03F4  _sdi_data_in
       03F5  _uart_received1
       03F6  _uart_tx_data1
       03F7  _transmit_counter1
       03F9  _com_counter1
       03FB  _transmit_counter0
       03FD  _com_counter0
       03FF  _switch2_counter
       0400  _release2
       0401  _switch1_counter
       0402  _release1
       0403  _encoder_action2
       0404  _encoder_action1
       0405  _shaft_encoder2
       0406  _shaft_encoder1
       0407  _encoder2_data
       0408  _encoder1_data
       0409  _switch2
       040B  _switch1
       040D  _uart_rx_data0
       040E  _uart_tx_data0
       040F  _uart_rx_buffer0
       0450  __bss_end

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

