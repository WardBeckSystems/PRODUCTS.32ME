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
                           idata   0450   0272 =    626. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0450  __idata_start
       06C2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   06C2   907E =  36990. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0361  __start
       0361  __text_start
       0383  _exit
       0384  _initialization
       039D  _port_init
       03B9  _uart0_init
       03D0  _uart0_rx_isr
       0408  _UART0_disable
       040A  _UART0_enable
       040C  _uart1_init
       041D  _SWITCH_ENCODER1
       0425  _TRANSLATE_ENCODER1
       0500  _SHAFT_ENCODER1
       050B  _SWITCH_ENCODER2
       0513  _TRANSLATE_ENCODER2
       0554  _PROCESS_INFORMATION_INCREMENT
       06AC  _PROCESS_INFORMATION_DECREMENT
       07F8  _LEFT_ENCODER_UPDATE
       0958  _RIGHT_ENCODER_UPDATE
       0B38  _PROCESS_AUDIO_SOURCE
       0C17  _PROCESS_MIX_SOURCES
       0C4C  _ISOLATE_ONES_DIGIT
       0C62  _ISOLATE_TENS_DIGIT
       0C73  _PROCESS_PRESET_SOURCES
       0E12  _PROCESS_SETUP_SOURCES
       0EF1  _PROCESS_SYSTEM_SETUP_SOURCES
       0EF7  _PROCESS_EXTENDED_BITSTREAM_INFORMATION
       0FFE  _PROCESS_REFERENCE_SOURCE
       1032  _PROCESS_DOLBYDIGITAL_INFORMATION
       1055  _PROCESS_DOLBYE_INFORMATION
       1078  _PROCESS_DE_CONFIGURATION_INFORMATION
       1382  _PROCESS_DD_CONFIGURATION_INFORMATION
       156C  _PROCESS_BITDEPTH_INFORMATION
       1636  _PROCESS_DOLBYBITSTREAM_INFORMATION
       16FF  _PROCESS_DOLBYSURROUND_INFORMATION
       175C  _PROCESS_CENTERMIX_INFORMATION
       17B4  _PROCESS_SURROUNDMIX_INFORMATION
       180A  _PROCESS_LTRTDOLBYSURROUND_INFORMATION
       18B8  _PROCESS_LOROSURROUND_INFORMATION
       1966  _PROCESS_LTRTCENTER_INFORMATION
       1A14  _PROCESS_LOROCENTER_INFORMATION
       1AC2  _PROCESS_ROOMTYPE_INFORMATION
       1B1D  _PROCESS_COMPRESSION_INFORMATION
       1B72  _PROCESS_DYNAMICRANGE_INFORMATION
       1BC7  _PROCESS_DOLBYSURROUNDEX_INFORMATION
       1C1D  _PROCESS_DOLBYHEADPHONE_INFORMATION
       1C73  _PROCESS_STEREODOWNMIX_INFORMATION
       1CC9  _PROCESS_RFMODULATION_INFORMATION
       1CF8  _PROCESS_SAMPLERATE_INFORMATION
       1D59  _PROCESS_BEGINGAIN_INFORMATION
       1D82  _PROCESS_ENDGAIN_INFORMATION
       1DAB  _PROCESS_ORIGINALBITSTREAM_INFORMATION
       1DD6  _PROCESS_COPYRIGHT_INFORMATION
       1E01  _PROCESS_DCHIGHPASS_INFORMATION
       1E2E  _PROCESS_LFELOWPASS_INFORMATION
       1E5B  _PROCESS_SURROUND3DBATTN_INFORMATION
       1E88  _PROCESS_SURROUND90PHASE_INFORMATION
       1EB5  _PROCESS_BANDWIDTHLOWPASS_INFORMATION
       1EE2  _PROCESS_ADCONVERTER_INFORMATION
       1F0B  _PROCESS_FRAMERATE_INFORMATION
       1FCD  _PROCESS_DATARATE_INFORMATION
       20C2  _PROCESS_DIALNORM_INFORMATION
       2275  _PROCESS_MIXLEVEL_INFORMATION
       23EC  _PROCESS_METADATA_INFORMATION
       24E3  _PROCESS_VOLUME_INFORMATION
       2763  _PROCESS_EXT_VOLUME_INFORMATION
       29E1  _PROCESS_DIALNORM_SETTINGS_INFORMATION
       2A02  _PROCESS_OUTPUT4_INFORMATION
       2A23  _PROCESS_MONITOR_MODE_INFORMATION
       2A43  _PROCESS_CALIBRATION_INFORMATION
       2CC7  _UPDATE_DISPLAY
       2E49  _ACTIVITY_MONITOR
       2F30  _COMMUNICATION_MONITOR
       2FCC  _PROCESS_PUSHBUTTONS
       2FD3  _READ_SWITCHES
       2FDB  _TRANSLATE_SWITCHES
       2FFA  _DEBOUNCE_PUSHBUTTONS
       300E  _TRANSLATE_PUSHBUTTONS
       35B5  _SHIFT_OUT_LEDS
       35E4  _SAVE_INPUT_SOURCE_INFORMATION
       362C  _SAVE
       36A9  _SAVE_MODE_IN_EEPROM
       3716  _RECALL_MODE_FROM_EEPROM
       37B5  _RECALL
       37D5  _UART0_setup
       3845  _UART0_transmit_counter
       3AB0  _UART0_receive
       3AC4  _UART0_transmit
       3ACD  _UART0_RX_RESET
       3AD4  _UART0_receive_buffer
       3AFE  _UART0_translate
       3DFE  _UART0_com_check
       3E1A  _UART1_transmit_counter
       3E89  _UART1_receive
       3EA8  _UART1_transmit
       3EAF  _UART1_RX_RESET
       3EBE  _UART1_translate
       4008  _UART1_com_check
       4020  _DATA_initialization
       4074  _ANALOG_CHECK
       4078  _main
       41BF  _wait
       41C7  _INVERT_DATA
       41D3  _MIRROR
       41FF  _wait_ms
       4213  _wait_us
       4228  _watchdog_init
       422C  _READ_ENCODER1
       422E  _DEBOUNCE_ENCODER1
       4245  _READ_SHAFT_ENCODER1
       4247  _TRANSLATE_SHAFT_ENCODER1
       426B  _PROCESS_SHAFT_ENCODER1
       4312  _READ_ENCODER2
       4314  _DEBOUNCE_ENCODER2
       432B  _SHAFT_ENCODER2
       4333  _READ_SHAFT_ENCODER2
       4335  _TRANSLATE_SHAFT_ENCODER2
       4359  _PROCESS_SHAFT_ENCODER2
       4404  _SAVE_SOURCE
       440A  _SOURCE_CHANGE
       4449  _PROCESS_VOLUME_SETUP_INFORMATION
       46D3  _RETURN_FROM_INPUT_SCREEN
       4829  _PROCESS_SOURCE_INCREMENT
       4953  _PROCESS_SOURCE_DECREMENT
       4A7D  _SHIFT_OUT
       4A90  _EEPROM_initialization
       4A94  _SAVE_DATA
       4AA5  _READ_BOARD_ISSUE
       4AB8  _SIEMENS8_lcd_initialization
       4AE3  _SIEMENS8_lcd_display
       4AF7  _SIEMENS8_lcd_write_data
       4B00  _SIEMENS8_UDC_CREATOR
       4B14  _SIEMENS8_ROW_CREATOR
       4B28  mod8s
       4B2C  div8s
       4B3A  mod8u
       4B3C  div8u
       4B3D  xdiv8u
       4B52  pop_xgsetF0FC
       4B5D  push_xgsetF0FC
       4B5F  push_xgset30FC
       4B61  push_xgset00FC
       4B63  push_xgset003C
       4B68  push_xgset300C
       4B6D  pop_xgset300C
       4B72  push_xgsetF000
       4B77  pop_xgsetF000
       4B7C  push_xgset303C
       4B83  pop_xgset303C
       4B8A  _EEPROMread
       4B91  _EEPROMwrite
       4BA0  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0272 =    626. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _pairSelect
       0100  __data_start
       0101  _pairSelectP
       0102  _pairEncoderPressed
       0103  _save_source_counter
       0105  _data_available1
       0106  _uart_byte1
       0107  _sdi_carrier_lock
       0108  _sdi_audio_lock
       0109  _sdi_check
       010A  _sdi_check_counter
       010B  _sdi_data_out1
       010C  _sdi_data_out2
       010D  _data_available0
       010E  _uart_byte0
       010F  _uart_byte0_next
       0110  _uart_received_dollar
       0111  _information_refresh
       0112  _uart_rx_index0
       0113  _uart_tx_index0
       0114  _uart_received0
       0115  _rx_index_temp0
       0116  _tx_send_data0
       0117  _rx_index0
       0118  _uart_sort_data0
       0119  _uart_new_data_sorted0
       011A  _uart_received_POUND0
       011B  _uart_received_DOLLAR0
       011C  _translate_index0
       011D  _POUND_index
       011E  _DOLLAR_index
       011F  _mute
       0120  _analog
       0121  _multi_mode
       0122  _preset
       0123  _preset_tally
       0124  _preset_left_or_right
       0125  _preset_index
       0126  _preset_selector
       0127  _reference
       0128  _screen
       0129  _display
       012A  _source
       012B  _s_input_number
       012C  _input
       012D  _input_number
       012E  _psource
       012F  _level
       0130  _audio
       0131  _volume
       0132  _mute_level
       0133  _volume_hundreds
       0134  _volume_tens
       0135  _volume_ones
       0136  _volume_hundreds1
       0137  _volume_tens1
       0138  _volume_ones1
       0139  _multi
       013A  _ext_volume
       013B  _ext_volume_hundreds
       013C  _ext_volume_tens
       013D  _ext_volume_ones
       013E  _ext_volume_hundreds1
       013F  _ext_volume_tens1
       0140  _ext_volume_ones1
       0141  _communication_mode
       0142  _communication_monitor_counter
       0144  _display_max
       0145  _display_min
       0146  _screen_display
       0147  _setup
       0148  _speaker
       0149  _mode
       014A  _setup_screen_mode
       014B  _output
       014C  _pb
       014D  _led_refresh
       014E  _input_refresh
       014F  _assigns_input_source
       0150  _aes75_input_source
       0151  _aes110_input_source
       0152  _sdi12_input_source
       0153  _sdi34_input_source
       0154  _audio_source_max
       0155  _audio_source_min
       0156  _assign_source
       0157  _assign_input
       0158  _analog_input_source
       0159  _analog_available
       015A  _dialnorm_settings
       015B  _format
       015C  _dialnorm
       015D  _configuration
       015E  _speaker_mute
       015F  _format1
       0160  _dialnorm1
       0161  _configuration1
       0162  _reference_lock
       0163  _mixlevel
       0164  _mixlevel1
       0165  _mixlevel_pgm
       0166  _mixlevel_max
       0167  _dialnorm_pgm
       0168  _dialnorm_max
       0169  _dialnorm_min
       016A  _mixlevel_min
       016B  _frame_rate
       016C  _frame_rate1
       016D  _data_rate
       016E  _data_rate1
       016F  _output4_settings
       0170  _save_source
       0171  _prologic
       0172  _prologic_hold
       0173  _command3
       0174  _voiceover
       0175  _voiceover_tally
       0176  _monitor_output
       0177  _dim_level
       0178  _dim_hundreds
       0179  _dim_tens
       017A  _dim_ones
       017B  _cal_level
       017C  _cal_hundreds
       017D  _cal_tens
       017E  _cal_ones
       017F  _mix_information_change
       0180  _gain_index
       0181  _user_change
       0182  _extended_bitstream_request
       0183  _extended_bitstream_request_rec
       0184  _extended_bitstream_request_data
       0185  _system_setup
       0186  _program_max
       0187  _setup_max
       0188  _setup_min
       0189  _aes75_enabled
       018A  _aes110_enabled
       018B  _analog_enabled
       018C  _sdi12_enabled
       018D  _sdi34_enabled
       018E  _inputs_enabled
       018F  _assignment1
       0190  _assignment2
       0191  _assignment3
       0192  _assignment4
       0193  _assign
       0194  _assign_max
       0195  _assign_min
       0196  _sdi_available
       0197  _input_hold
       0198  _op_line1
       01A1  _op_line2
       01AA  _op_line3
       01B3  _line2
       01BC  _mute_temp
       01C5  _line4
       01CE  _information
       01D7  _loading
       01E0  _ref_input
       01E9  _presets
       01F2  _presetL
       01FB  _presetR
       0204  _line5
       020D  _ext_vol
       0216  _mix_mode
       021F  _gain
       0228  _save
       0231  _error
       023A  _no_com0
       0243  _output4_setup
       024C  _monitor_mode_setup
       0255  _speaker_setup
       025E  _output_setup
       0267  _mode_setup
       0270  _dim_setup
       0279  _cal_setup
       0282  _dialnorm_setup
       028B  _All
       0294  _multi_setup
       029D  _MonitorOutput
       02A6  _SysSetup
       02AF  _AssSetup
       02B8  _FavSetup
       02C1  _VerSetup
       02CA  _ExitSetup
       02D3  _InputSetup
       02DC  _DataRate
       02E5  _FrameRate
       02EE  _MixLevel
       02F7  _DialNorm
       0300  _AssignSetup
       0309  _VersionDis
       0312  _InputDis
       031B  _Information1Enabled
       031C  _Information2Enabled
       031D  _Information3Enabled
       031E  _Information4Enabled
       031F  _Information1
       0328  _Information2
       0331  _Information3
       033A  _Information4
       0343  _NoAudio
       034C  _NoLock
       0355  _ramp_volume_level
       0356  _pmode
       0357  _ramp_volume_counter
       0359  _mode_select
       035A  _monitor_mode_output
       035B  _led_shift
       035C  _source_encoder_pressed
       035D  _encoder_state1
       035E  _encoder_state2
       035F  _encoder_state2_large
       0360  _encoder_state2_fine
       0361  _counter
       0362  _LARGE_change
       0363  _FINE_change
       0364  _FINE_counter
       0365  _volume_setup_level
       0366  _volume_setup_hundreds
       0367  _volume_setup_tens
       0368  _volume_setup_ones
       0369  _volume_setup
       0372  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0372   00D7 =    215. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0372  _copyright_pgm
       0372  __bss_start
       0373  _originalbitstream_pgm
       0374  _roomtype_pgm
       0375  _rfmodulation_pgm
       0376  _surroundmix_pgm
       0377  _centermix_pgm
       0378  _dolbysurround_pgm
       0379  _dolbybitstream_pgm
       037A  _compression1
       037B  _dynamicrange1
       037C  _lorocenter1
       037D  _ltrtcenter1
       037E  _lorosurround1
       037F  _ltrtsurround1
       0380  _stereodownmix1
       0381  _dolbysurroundex1
       0382  _dolbyheadphone1
       0383  _adconverter1
       0384  _surround90phase1
       0385  _surround3dbattn1
       0386  _lfelowpass1
       0387  _bandwidthlowpass1
       0388  _dchighpass1
       0389  _copyright1
       038A  _originalbitstream1
       038B  _bitdepth1
       038C  _samplerate1
       038D  _roomtype1
       038E  _endgain1
       038F  _begingain1
       0390  _rfovermodulation1
       0391  _surroundmix1
       0392  _centermix1
       0393  _dolbysurround1
       0394  _dolbybitstream1
       0395  _compression
       0396  _dynamicrange
       0397  _lorocenter
       0398  _ltrtcenter
       0399  _lorosurround
       039A  _ltrtsurround
       039B  _stereodownmix
       039C  _dolbysurroundex
       039D  _dolbyheadphone
       039E  _adconverter
       039F  _surround90phase
       03A0  _surround3dbattn
       03A1  _lfelowpass
       03A2  _bandwidthlowpass
       03A3  _dchighpass
       03A4  _copyright
       03A5  _originalbitstream
       03A6  _bitdepth
       03A7  _samplerate
       03A8  _roomtype
       03A9  _endgain
       03AA  _begingain
       03AB  _rfovermodulation
       03AC  _surroundmix
       03AD  _centermix
       03AE  _dolbysurround
       03AF  _dolbybitstream
       03B0  _commandR8
       03B1  _commandR7
       03B2  _commandR6
       03B3  _commandR5
       03B4  _commandR4
       03B5  _commandR3
       03B6  _commandR2
       03B7  _commandR1
       03B8  _commandL8
       03B9  _commandL7
       03BA  _commandL6
       03BB  _commandL5
       03BC  _commandL4
       03BD  _commandL3
       03BE  _commandL2
       03BF  _commandL1
       03C0  _command11
       03C1  _command10
       03C2  _command9
       03C3  _command8
       03C4  _command7
       03C5  _command6
       03C6  _command5
       03C7  _command4
       03C8  _no_com
       03C9  _leds
       03CA  _pushbuttons
       03CB  _setup_sequence
       03CC  _mode_select1
       03CD  _preset_counter
       03CF  _preset_hold
       03D0  _pb_counter
       03D1  _pb_release
       03D2  _rx_buffer
       03E6  _uart_rx_data0
       03E7  _uart_tx_data0
       03E8  _uart_rx_buffer0
       0429  _sdi_data_in
       042A  _uart_received1
       042B  _uart_tx_data1
       042C  _transmit_counter1
       042E  _com_counter1
       0430  _transmit_counter0
       0432  _com_counter0
       0434  _HD_SD
       0435  _communication_refresh
       0436  _command2
       0437  _command1
       0438  _activity_counter
       043A  _refresh
       043B  _switch2_counter
       043C  _release2
       043D  _switch1_counter
       043E  _release1
       043F  _encoder_action2
       0440  _encoder_action1
       0441  _shaft_encoder2
       0442  _shaft_encoder1
       0443  _encoder2_data
       0444  _encoder1_data
       0445  _switch2
       0447  _switch1
       0449  __bss_end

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
<library>	[ div8s.s, div8u.s, gpop5.s, gpush.s, gpushx.s, gpushy.s, gpusha.s, eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

