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
                            text   06C6   903A =  36922. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0363  __text_start
       0363  __start
       0385  _exit
       0386  _initialization
       039F  _port_init
       03BB  _uart0_init
       03D2  _uart0_rx_isr
       040A  _UART0_disable
       040C  _UART0_enable
       040E  _uart1_init
       041F  _SWITCH_ENCODER1
       0427  _TRANSLATE_ENCODER1
       0502  _SHAFT_ENCODER1
       050D  _SWITCH_ENCODER2
       0515  _TRANSLATE_ENCODER2
       0561  _PROCESS_INFORMATION_INCREMENT
       06B9  _PROCESS_INFORMATION_DECREMENT
       0805  _LEFT_ENCODER_UPDATE
       0965  _RIGHT_ENCODER_UPDATE
       0B5F  _PROCESS_AUDIO_SOURCE
       0C3E  _PROCESS_MIX_SOURCES
       0C73  _ISOLATE_ONES_DIGIT
       0C89  _ISOLATE_TENS_DIGIT
       0C9A  _PROCESS_PRESET_SOURCES
       0E39  _PROCESS_SETUP_SOURCES
       0F18  _PROCESS_SYSTEM_SETUP_SOURCES
       0F1E  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       1025  _PROCESS_REFERENCE_SOURCE
       1059  _PROCESS_DOLBYDIGITAL_INFORMATION
       107C  _PROCESS_DOLBYE_INFORMATION
       109F  _PROCESS_DE_CONFIGURATION_INFORMATION
       13A9  _PROCESS_DD_CONFIGURATION_INFORMATION
       1593  _PROCESS_BITDEPTH_INFORMATION
       165D  _PROCESS_DOLBYBITSTREAM_INFORMATION
       1726  _PROCESS_DOLBYSURROUND_INFORMATION
       1783  _PROCESS_CENTERMIX_INFORMATION
       17DB  _PROCESS_SURROUNDMIX_INFORMATION
       1831  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       18DF  _PROCESS_LOROSURROUND_INFORMATION
       198D  _PROCESS_LTRTCENTER_INFORMATION
       1A3B  _PROCESS_LOROCENTER_INFORMATION
       1AE9  _PROCESS_ROOMTYPE_INFORMATION
       1B44  _PROCESS_COMPRESSION_INFORMATION
       1B99  _PROCESS_DYNAMICRANGE_INFORMATION
       1BEE  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1C44  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C9A  _PROCESS_STEREODOWNMIX_INFORMATION
       1CF0  _PROCESS_RFMODULATION_INFORMATION
       1D1F  _PROCESS_SAMPLERATE_INFORMATION
       1D80  _PROCESS_BEGINGAIN_INFORMATION
       1DA9  _PROCESS_ENDGAIN_INFORMATION
       1DD2  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DFD  _PROCESS_COPYRIGHT_INFORMATION
       1E28  _PROCESS_DCHIGHPASS_INFORMATION
       1E55  _PROCESS_LFELOWPASS_INFORMATION
       1E82  _PROCESS_SURROUND3DBATTN_INFORMATION
       1EAF  _PROCESS_SURROUND90PHASE_INFORMATION
       1EDC  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1F09  _PROCESS_ADCONVERTER_INFORMATION
       1F32  _PROCESS_FRAMERATE_INFORMATION
       1FF4  _PROCESS_DATARATE_INFORMATION
       20E9  _PROCESS_DIALNORM_INFORMATION
       229C  _PROCESS_MIXLEVEL_INFORMATION
       2413  _PROCESS_METADATA_INFORMATION
       250A  _PROCESS_VOLUME_INFORMATION
       278A  _PROCESS_EXT_VOLUME_INFORMATION
       2A08  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2A29  _PROCESS_OUTPUT4_INFORMATION
       2A4A  _PROCESS_MONITOR_MODE_INFORMATION
       2A6A  _PROCESS_CALIBRATION_INFORMATION
       2CEE  _UPDATE_DISPLAY
       2E70  _ACTIVITY_MONITOR
       2F57  _COMMUNICATION_MONITOR
       2FF3  _PROCESS_PUSHBUTTONS
       2FFA  _READ_SWITCHES
       3002  _TRANSLATE_SWITCHES
       3021  _DEBOUNCE_PUSHBUTTONS
       3035  _TRANSLATE_PUSHBUTTONS
       35DC  _SHIFT_OUT_LEDS
       360B  _SAVE_INPUT_SOURCE_INFORMATION
       3653  _SAVE
       36D0  _SAVE_MODE_IN_EEPROM
       373D  _RECALL_MODE_FROM_EEPROM
       37DC  _RECALL
       37FC  _UART0_setup
       386C  _UART0_transmit_counter
       3AE4  _UART0_receive
       3AF8  _UART0_transmit
       3B01  _UART0_RX_RESET
       3B08  _UART0_receive_buffer
       3B32  _UART0_translate
       3E32  _UART0_com_check
       3E4E  _UART1_transmit_counter
       3EBD  _UART1_receive
       3EDC  _UART1_transmit
       3EE3  _UART1_RX_RESET
       3EF2  _UART1_translate
       403C  _UART1_com_check
       4054  _DATA_initialization
       40A8  _ANALOG_CHECK
       40AC  _main
       416D  _wait
       4175  _INVERT_DATA
       4181  _MIRROR
       41AD  _wait_ms
       41C1  _wait_us
       41D6  _watchdog_init
       41DA  _READ_ENCODER1
       41DC  _DEBOUNCE_ENCODER1
       41F3  _READ_SHAFT_ENCODER1
       41F5  _TRANSLATE_SHAFT_ENCODER1
       4219  _PROCESS_SHAFT_ENCODER1
       42C0  _READ_ENCODER2
       42C2  _DEBOUNCE_ENCODER2
       42D9  _SHAFT_ENCODER2
       42E1  _READ_SHAFT_ENCODER2
       42E3  _TRANSLATE_SHAFT_ENCODER2
       4307  _PROCESS_SHAFT_ENCODER2
       43B2  _SAVE_SOURCE
       43B8  _SOURCE_CHANGE
       43F7  _PROCESS_VOLUME_SETUP_INFORMATION
       4681  _RETURN_FROM_INPUT_SCREEN
       47D7  _PROCESS_SOURCE_INCREMENT
       4901  _PROCESS_SOURCE_DECREMENT
       4A2B  _SHIFT_OUT
       4A3E  _EEPROM_initialization
       4A42  _SAVE_DATA
       4A53  _READ_BOARD_ISSUE
       4A66  _SIEMENS8_lcd_initialization
       4A91  _SIEMENS8_lcd_display
       4AA5  _SIEMENS8_lcd_write_data
       4AAE  _SIEMENS8_UDC_CREATOR
       4AC2  _SIEMENS8_ROW_CREATOR
       4AD6  _RENCAppendStatusBit
       4AFA  mod8s
       4AFE  div8s
       4B0C  mod8u
       4B0E  div8u
       4B0F  xdiv8u
       4B24  pop_xgset00FC
       4B2B  pop_xgsetF0FC
       4B36  push_xgsetF0FC
       4B38  push_xgset30FC
       4B3A  push_xgset00FC
       4B3C  push_xgset003C
       4B41  push_xgset300C
       4B46  pop_xgset300C
       4B4B  push_xgsetF000
       4B50  pop_xgsetF000
       4B55  push_xgset303C
       4B5C  pop_xgset303C
       4B63  lsl16
       4B6A  _EEPROMread
       4B71  _EEPROMwrite
       4B80  __text_end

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
       0111  _data_available0
       0112  _uart_byte0
       0113  _uart_byte0_next
       0114  _uart_received_dollar
       0115  _information_refresh
       0116  _uart_rx_index0
       0117  _uart_tx_index0
       0118  _uart_received0
       0119  _rx_index_temp0
       011A  _tx_send_data0
       011B  _rx_index0
       011C  _uart_sort_data0
       011D  _uart_new_data_sorted0
       011E  _uart_received_POUND0
       011F  _uart_received_DOLLAR0
       0120  _translate_index0
       0121  _POUND_index
       0122  _DOLLAR_index
       0123  _mute
       0124  _analog
       0125  _multi_mode
       0126  _preset
       0127  _preset_tally
       0128  _preset_left_or_right
       0129  _preset_index
       012A  _preset_selector
       012B  _reference
       012C  _screen
       012D  _display
       012E  _source
       012F  _s_input_number
       0130  _input
       0131  _input_number
       0132  _psource
       0133  _level
       0134  _audio
       0135  _volume
       0136  _mute_level
       0137  _volume_hundreds
       0138  _volume_tens
       0139  _volume_ones
       013A  _volume_hundreds1
       013B  _volume_tens1
       013C  _volume_ones1
       013D  _multi
       013E  _ext_volume
       013F  _ext_volume_hundreds
       0140  _ext_volume_tens
       0141  _ext_volume_ones
       0142  _ext_volume_hundreds1
       0143  _ext_volume_tens1
       0144  _ext_volume_ones1
       0145  _communication_mode
       0146  _communication_monitor_counter
       0148  _display_max
       0149  _display_min
       014A  _screen_display
       014B  _setup
       014C  _speaker
       014D  _mode
       014E  _setup_screen_mode
       014F  _output
       0150  _pb
       0151  _led_refresh
       0152  _input_refresh
       0153  _assigns_input_source
       0154  _aes75_input_source
       0155  _aes110_input_source
       0156  _sdi12_input_source
       0157  _sdi34_input_source
       0158  _audio_source_max
       0159  _audio_source_min
       015A  _assign_source
       015B  _assign_input
       015C  _analog_input_source
       015D  _analog_available
       015E  _dialnorm_settings
       015F  _format
       0160  _dialnorm
       0161  _configuration
       0162  _speaker_mute
       0163  _format1
       0164  _dialnorm1
       0165  _configuration1
       0166  _reference_lock
       0167  _mixlevel
       0168  _mixlevel1
       0169  _mixlevel_pgm
       016A  _mixlevel_max
       016B  _dialnorm_pgm
       016C  _dialnorm_max
       016D  _dialnorm_min
       016E  _mixlevel_min
       016F  _frame_rate
       0170  _frame_rate1
       0171  _data_rate
       0172  _data_rate1
       0173  _output4_settings
       0174  _save_source
       0175  _prologic
       0176  _prologic_hold
       0177  _command3
       0178  _voiceover
       0179  _voiceover_tally
       017A  _monitor_output
       017B  _dim_level
       017C  _dim_hundreds
       017D  _dim_tens
       017E  _dim_ones
       017F  _cal_level
       0180  _cal_hundreds
       0181  _cal_tens
       0182  _cal_ones
       0183  _mix_information_change
       0184  _gain_index
       0185  _user_change
       0186  _extended_bitstream_request
       0187  _extended_bitstream_request_rec
       0188  _extended_bitstream_request_data
       0189  _system_setup
       018A  _program_max
       018B  _setup_max
       018C  _setup_min
       018D  _aes75_enabled
       018E  _aes110_enabled
       018F  _analog_enabled
       0190  _sdi12_enabled
       0191  _sdi34_enabled
       0192  _inputs_enabled
       0193  _assignment1
       0194  _assignment2
       0195  _assignment3
       0196  _assignment4
       0197  _assign
       0198  _assign_max
       0199  _assign_min
       019A  _sdi_available
       019B  _input_hold
       019C  _op_line1
       01A5  _op_line2
       01AE  _op_line3
       01B7  _line2
       01C0  _mute_temp
       01C9  _line4
       01D2  _information
       01DB  _loading
       01E4  _ref_input
       01ED  _presets
       01F6  _presetL
       01FF  _presetR
       0208  _line5
       0211  _ext_vol
       021A  _mix_mode
       0223  _gain
       022C  _save
       0235  _error
       023E  _no_com0
       0247  _output4_setup
       0250  _monitor_mode_setup
       0259  _speaker_setup
       0262  _output_setup
       026B  _mode_setup
       0274  _dim_setup
       027D  _cal_setup
       0286  _dialnorm_setup
       028F  _All
       0298  _multi_setup
       02A1  _MonitorOutput
       02AA  _SysSetup
       02B3  _AssSetup
       02BC  _FavSetup
       02C5  _VerSetup
       02CE  _ExitSetup
       02D7  _InputSetup
       02E0  _DataRate
       02E9  _FrameRate
       02F2  _MixLevel
       02FB  _DialNorm
       0304  _AssignSetup
       030D  _VersionDis
       0316  _InputDis
       031F  _Information1Enabled
       0320  _Information2Enabled
       0321  _Information3Enabled
       0322  _Information4Enabled
       0323  _Information1
       032C  _Information2
       0335  _Information3
       033E  _Information4
       0347  _NoAudio
       0350  _NoLock
       0359  _ramp_volume_level
       035A  _pmode
       035B  _ramp_volume_counter
       035D  _mode_select
       035E  _monitor_mode_output
       035F  _led_shift
       0360  _source_encoder_pressed
       0361  _encoder_state1
       0362  _encoder_state2
       0363  _encoder_state2_large
       0364  _encoder_state2_fine
       0365  _counter
       0366  _LARGE_change
       0367  _FINE_change
       0368  _FINE_counter
       0369  _volume_setup_level
       036A  _volume_setup_hundreds
       036B  _volume_setup_tens
       036C  _volume_setup_ones
       036D  _volume_setup
       0376  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0376   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0376  _copyright_pgm
       0376  __bss_start
       0377  _originalbitstream_pgm
       0378  _roomtype_pgm
       0379  _rfmodulation_pgm
       037A  _surroundmix_pgm
       037B  _centermix_pgm
       037C  _dolbysurround_pgm
       037D  _dolbybitstream_pgm
       037E  _compression1
       037F  _dynamicrange1
       0380  _lorocenter1
       0381  _ltrtcenter1
       0382  _lorosurround1
       0383  _ltrtsurround1
       0384  _stereodownmix1
       0385  _dolbysurroundex1
       0386  _dolbyheadphone1
       0387  _adconverter1
       0388  _surround90phase1
       0389  _surround3dbattn1
       038A  _lfelowpass1
       038B  _bandwidthlowpass1
       038C  _dchighpass1
       038D  _copyright1
       038E  _originalbitstream1
       038F  _bitdepth1
       0390  _samplerate1
       0391  _roomtype1
       0392  _endgain1
       0393  _begingain1
       0394  _rfovermodulation1
       0395  _surroundmix1
       0396  _centermix1
       0397  _dolbysurround1
       0398  _dolbybitstream1
       0399  _compression
       039A  _dynamicrange
       039B  _lorocenter
       039C  _ltrtcenter
       039D  _lorosurround
       039E  _ltrtsurround
       039F  _stereodownmix
       03A0  _dolbysurroundex
       03A1  _dolbyheadphone
       03A2  _adconverter
       03A3  _surround90phase
       03A4  _surround3dbattn
       03A5  _lfelowpass
       03A6  _bandwidthlowpass
       03A7  _dchighpass
       03A8  _copyright
       03A9  _originalbitstream
       03AA  _bitdepth
       03AB  _samplerate
       03AC  _roomtype
       03AD  _endgain
       03AE  _begingain
       03AF  _rfovermodulation
       03B0  _surroundmix
       03B1  _centermix
       03B2  _dolbysurround
       03B3  _dolbybitstream
       03B4  _commandR8
       03B5  _commandR7
       03B6  _commandR6
       03B7  _commandR5
       03B8  _commandR4
       03B9  _commandR3
       03BA  _commandR2
       03BB  _commandR1
       03BC  _commandL8
       03BD  _commandL7
       03BE  _commandL6
       03BF  _commandL5
       03C0  _commandL4
       03C1  _commandL3
       03C2  _commandL2
       03C3  _commandL1
       03C4  _command11
       03C5  _command10
       03C6  _command9
       03C7  _command8
       03C8  _command7
       03C9  _command6
       03CA  _command5
       03CB  _command4
       03CC  _no_com
       03CD  _leds
       03CE  _pushbuttons
       03CF  _setup_sequence
       03D0  _mode_select1
       03D1  _preset_counter
       03D3  _preset_hold
       03D4  _pb_counter
       03D5  _pb_release
       03D6  _rx_buffer
       03EA  _uart_rx_data0
       03EB  _uart_tx_data0
       03EC  _uart_rx_buffer0
       042D  _sdi_data_in
       042E  _uart_received1
       042F  _uart_tx_data1
       0430  _transmit_counter1
       0432  _com_counter1
       0434  _transmit_counter0
       0436  _com_counter0
       0438  _HD_SD
       0439  _communication_refresh
       043A  _command2
       043B  _command1
       043C  _activity_counter
       043E  _refresh
       043F  _switch2_counter
       0440  _release2
       0441  _switch1_counter
       0442  _release1
       0443  _encoder_action2
       0444  _encoder_action1
       0445  _shaft_encoder2
       0446  _shaft_encoder1
       0447  _encoder2_data
       0448  _encoder1_data
       0449  _switch2
       044B  _switch1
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
<library>	[ div8s.s, div8u.s, gpop3.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, lsl16.s, eepromr.s, eepromw.s ]


User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

