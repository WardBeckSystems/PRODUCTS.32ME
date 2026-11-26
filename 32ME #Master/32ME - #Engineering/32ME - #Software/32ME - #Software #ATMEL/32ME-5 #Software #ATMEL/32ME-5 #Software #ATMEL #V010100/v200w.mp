NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   0098 =    152. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       0124  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   0124   007F =    127. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0124  __idata_start
       01A3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   01A4   1FEE =   8174. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00D2  __start
       00D2  __text_start
       00F4  _exit
       00F5  SIEMENS8.c:wait_ms
       0109  _SIEMENS8_lcd_initialization
       014B  _SIEMENS8_lcd_display
       0167  _SIEMENS8_lcd_write_data
       0178  _SIEMENS8_UDC_CREATOR
       019C  _SIEMENS8_ROW_CREATOR
       01C0  _rotEncDebug
       01C4  _rotEncUsingInterruptsInit
       0292  _rotEncLevelInit
       029A  _rotEncUpExternalInterrupt_isr
       02C5  RotaryEncoder.c:rotationIgnoreTimerOn
       02CE  RotaryEncoder.c:rotationIgnoreTimerOff
       02D3  RotaryEncoder.c:rotationIgnoreUpCounterReset
       02D7  RotaryEncoder.c:rotationIgnoreDownCounterReset
       02DB  _rotEncDownExternalInterrupt_isr
       0387  RotaryEncoder.c:enableSelectionTimeOut
       0397  RotaryEncoder.c:serviceSelectionTimeOut
       03C6  _rotEncTimerOverFlow_isr
       0416  _rotEncDebounceOverFlow_isr
       0457  RotaryEncoder.c:rotEncTimerReset
       045E  RotaryEncoder.c:rotEncFunction
       04F2  RotaryEncoder.c:rotEncToggleBit
       04FE  _rotEncGetRotation
       0504  _rotEncGetPair
       0507  _rotEncGetLevel
       050A  _rotEncGetGroup
       050D  _rotEncGetSampleRate
       0510  _rotEncGetLastAction
       0513  _rotEncGetServiceReqFlag
       0519  _rotEncSetCurrentSampleRate
       051E  _rotEncSetCurrentGroup
       0523  _switchExternalInterrupt_isr
       0599  RotaryEncoder.c:rotEncBeginDebounce
       05A5  _rotEncSwitchSetState
       0624  _rotEncGetCurrentState
       0627  _rotEncGetRotationPosition
       0646  _RENCAppendStatusBit
       066A  _atmelReadPin
       06AF  _atmelReadPinUC
       0700  _atmelWrite
       071E  _atmelIOPortInit
       0767  _interruptTriggerSetup
       0888  _interruptEnable
       08C1  _externalInterruptInit
       08F1  _paliPackInit
       0907  _paliPackager
       0929  _paliPackTransmit
       094F  _timerInit
       0999  _timerOn
       09C3  _timerOff
       09E6  _timerReset
       09F9  _main
       0A04  _mainDisplaySoftwareVersionUntilFirstActuation
       0A1D  _mainPreMainLoopUpdateSystem
       0A61  _mainUpdateSystem
       0ACF  Main.c:mainSystemNeedsUpdating
       0AE3  _mainFunctionalStateMachine
       0B6B  _mainAppend32MEAudioStatusByte
       0B75  _mainToggleBit
       0B81  _mainAllInit
       0BB3  _mainWatchDogInit
       0BB7  _mainAtmelRegInit
       0BC7  _mainLCDInit
       0BCA  _mainUART0Init
       0BCD  _mainAtmelPortInit
       0BEA  _mainProcessSRSelect
       0C2B  _mainProcess32Select
       0C53  _PROCESS_VOLUME_INFORMATION
       0EDA  Main.c:wait_ms
       0EEE  _UARTV2UART0Rx_isr
       0F26  _UARTV2TransmitByte
       0F37  _UARTV2TransmitPacket
       0F67  _UARTV2UART0RxByte
       0F7B  _UART0V2RxBuffer
       0FA5  _UARTV2RxReset
       0FAB  UART128V2.c:wait_ms
       0FBF  _UARTV2UART0Init
       0FD6  _EEPROM_initialization
       0FDA  _SAVE_DATA
       0FEC  _READ_BOARD_ISSUE
       1001  _SAVE_MODE_IN_EEPROM
       100F  _RECALL_MODE_FROM_EEPROM
       1019  _RECALL2
       1023  _RECALL
       1043  push_arg4
       1045  push_arg2
       1048  mod8u
       104A  div8u
       104B  xdiv8u
       1060  pop_xgset00FC
       1067  pop_xgset30FC
       1070  pop_xgsetF0FC
       107B  push_xgsetF0FC
       107D  push_xgset30FC
       107F  push_xgset00FC
       1081  push_xgset003C
       1086  push_xgset300C
       108B  pop_xgset300C
       1090  push_xgsetF00C
       1097  pop_xgsetF00C
       109E  push_xgset303C
       10A5  pop_xgset303C
       10AC  lsl16
       10B3  _EEPROMread
       10BA  _EEPROMwrite
       10C9  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   007F =    127. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _overflowCounter
       0100  __data_start
       0102  _rotaryEncoder_currentstate
       0104  RotaryEncoder.c:pushbuttonCounter
       0106  RotaryEncoder.c:switchHoldTime
       0107  _switchHoldTimer
       0109  RotaryEncoder.c:timerSelect
       010A  RotaryEncoder.c:debounceTimer
       010B  RotaryEncoder.c:rotationIgnoreTimer
       010C  RotaryEncoder.c:rotEncCounter
       010D  RotaryEncoder.c:rotationIgnoreUpCounter
       010E  RotaryEncoder.c:rotationIgnoreDownCounter
       010F  RotaryEncoder.c:rotationIgnoreUpFlag
       0110  RotaryEncoder.c:rotationIgnoreDownFlag
       0111  RotaryEncoder.c:holdServiceFlag
       0112  RotaryEncoder.c:rotEncRotationDirection
       0113  RotaryEncoder.c:rotEncRotationPhase1
       0114  RotaryEncoder.c:newUpdateFlag
       0115  RotaryEncoder.c:lastAction
       0116  RotaryEncoder.c:switchPinReading
       0117  RotaryEncoder.c:debounceFlag
       0118  RotaryEncoder.c:testingdebug
       0119  RotaryEncoder.c:serviceReqFlag
       011A  Main.c:pState
       011B  Main.c:pState1
       011C  Main.c:pState2
       011D  Main.c:pState3
       011E  Main.c:serviceReqFlag1
       011F  Main.c:serviceReqFlag0
       0120  Main.c:serviceReqFlag
       0121  _thirtyTwoMEAudioStatus
       0122  Main.c:previousState
       0123  _Volume
       012C  _PairSel
       0135  _groupSelectTitle
       013E  _groupSelected
       0147  _sampleRateTitle
       0150  _sampleRateSelected
       0159  _line2
       0162  _line4
       016B  _line5
       0174  _softwareVersion
       017D  Main.c:previousPair
       017E  Main.c:previousSampleRate
       017F  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   017F   0099 =    153. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       017F  __bss_start
       017F  TimerLib.h:time
       0180  TimerLib.h:timerSel
       0181  RotaryEncoder.c:tempdebug
       0182  RotaryEncoder.c:retemp2
       0183  RotaryEncoder.c:retemp
       0184  RotaryEncoder.c:debounceDelay1
       0185  RotaryEncoder.c:debounceDelay0
       0186  RotaryEncoder.c:rotEncSwitchPress
       0187  RotaryEncoder.c:rotEncRunningRotationalCounter
       0188  RotaryEncoder.c:rotEncoderAction
       0189  RotaryEncoder.c:encoderState
       018A  RotaryEncoder.c:tempDownPinLevel
       018B  RotaryEncoder.c:tempUpPinLevel
       018C  RotaryEncoder.c:downPinLevel
       018D  RotaryEncoder.c:upPinLevel
       018E  RotaryEncoder.c:switchBit
       0190  RotaryEncoder.c:downBit
       0192  RotaryEncoder.c:upBit
       0194  RotaryEncoder.c:switchPin
       0196  RotaryEncoder.c:switchDDR
       0198  RotaryEncoder.c:downPin
       019A  RotaryEncoder.c:upPin
       019C  RotaryEncoder.c:downDDR
       019E  RotaryEncoder.c:upDDR
       01A0  RotaryEncoder.c:switchPort
       01A2  RotaryEncoder.c:downPort
       01A4  RotaryEncoder.c:upPort
       01A6  RotaryEncoder.c:levelStartUp
       01A7  RotaryEncoder.c:levelMin
       01A8  RotaryEncoder.c:levelMax
       01A9  RotaryEncoder.c:currentSampleRate
       01AA  RotaryEncoder.c:currentGroup
       01AB  RotaryEncoder.c:currentLevel
       01AC  RotaryEncoder.c:currentPair
       01AD  TimerLib.h:time:1
       01AE  TimerLib.h:timerSel:1
       01AF  TimerLib.h:time:2
       01B0  TimerLib.h:timerSel:2
       01B1  PaliComProtocolPackager.c:arrayCounter
       01B3  _paliPackTxArrayGlobal
       01BF  TimerLib.h:time:3
       01C0  TimerLib.h:timerSel:3
       01C1  TimerLib.c:prescaleTimer3
       01C3  TimerLib.c:prescaleTimer2
       01C5  TimerLib.c:prescaleTimer1
       01C7  TimerLib.h:time:4
       01C8  TimerLib.h:timerSel:4
       01C9  Main.c:volume_ones
       01CA  Main.c:volume_tens
       01CB  Main.c:volume_hundreds
       01CC  TimerLib.h:time:5
       01CD  TimerLib.h:timerSel:5
       01CE  UART128V2.c:uart_new_data_sorted0
       01CF  UART128V2.c:uart_rx_data0
       01D0  UART128V2.c:uart_tx_data0
       01D1  UART128V2.c:uart_received0
       01D2  UART128V2.c:uart_rx_index0
       01D3  UART128V2.c:uart_rx_buffer0
       0214  TimerLib.h:time:6
       0215  TimerLib.h:timerSel:6
       0216  TimerLib.h:time:7
       0217  TimerLib.h:timerSel:7
       0218  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0070 =    112. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv715avr\lib\crtatmega.o	[ crtatmega.s ]
SIEMENS8.o	[ SIEMENS8.c ]
RotaryEncoder.o	[ RotaryEncoder.c ]
Atmega128Driver.o	[ Atmega128Driver.c ]
ExternalInterrupt.o	[ ExternalInterrupt.c ]
PaliComProtocolPackager.o	[ PaliComProtocolPackager.c ]
TimerLib.o	[ TimerLib.c ]
Main.o	[ Main.c ]
UART128V2.o	[ UART128V2.c ]
eeprom.o	[ eeprom.c ]
<library>	[ asave.s, div8u.s, gpop3.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, lsl16.s, eepromr.s ]
[ eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

