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
                            text   01A4   205A =   8282. bytes (rel,con,rom)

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
       065A  _rotEncGetCurrentState
       065D  _rotEncGetRotationPosition
       067C  _RENCAppendStatusBit
       06A0  _atmelReadPin
       06E5  _atmelReadPinUC
       0736  _atmelWrite
       0754  _atmelIOPortInit
       079D  _interruptTriggerSetup
       08BE  _interruptEnable
       08F7  _externalInterruptInit
       0927  _paliPackInit
       093D  _paliPackager
       095F  _paliPackTransmit
       0985  _timerInit
       09CF  _timerOn
       09F9  _timerOff
       0A1C  _timerReset
       0A2F  _main
       0A3A  _mainDisplaySoftwareVersionUntilFirstActuation
       0A53  _mainPreMainLoopUpdateSystem
       0A97  _mainUpdateSystem
       0B05  Main.c:mainSystemNeedsUpdating
       0B19  _mainFunctionalStateMachine
       0BA1  _mainAppend32MEAudioStatusByte
       0BAB  _mainToggleBit
       0BB7  _mainAllInit
       0BE9  _mainWatchDogInit
       0BED  _mainAtmelRegInit
       0BFD  _mainLCDInit
       0C00  _mainUART0Init
       0C03  _mainAtmelPortInit
       0C20  _mainProcessSRSelect
       0C61  _mainProcess32Select
       0C89  _PROCESS_VOLUME_INFORMATION
       0F10  Main.c:wait_ms
       0F24  _UARTV2UART0Rx_isr
       0F5C  _UARTV2TransmitByte
       0F6D  _UARTV2TransmitPacket
       0F9D  _UARTV2UART0RxByte
       0FB1  _UART0V2RxBuffer
       0FDB  _UARTV2RxReset
       0FE1  UART128V2.c:wait_ms
       0FF5  _UARTV2UART0Init
       100C  _EEPROM_initialization
       1010  _SAVE_DATA
       1022  _READ_BOARD_ISSUE
       1037  _SAVE_MODE_IN_EEPROM
       1045  _RECALL_MODE_FROM_EEPROM
       104F  _RECALL2
       1059  _RECALL
       1079  push_arg4
       107B  push_arg2
       107E  mod8u
       1080  div8u
       1081  xdiv8u
       1096  pop_xgset00FC
       109D  pop_xgset30FC
       10A6  pop_xgsetF0FC
       10B1  push_xgsetF0FC
       10B3  push_xgset30FC
       10B5  push_xgset00FC
       10B7  push_xgset003C
       10BC  push_xgset300C
       10C1  pop_xgset300C
       10C6  push_xgsetF00C
       10CD  pop_xgsetF00C
       10D4  push_xgset303C
       10DB  pop_xgset303C
       10E2  lsl16
       10E9  _EEPROMread
       10F0  _EEPROMwrite
       10FF  __text_end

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

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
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

