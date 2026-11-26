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
                            text   01A4   1FF6 =   8182. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00D2  __start
       00D2  __text_start
       00F4  _exit
       00F5  SIEMENS8.c:wait_ms
       0109  _SIEMENS8_lcd_initialization
       014F  _SIEMENS8_lcd_display
       016B  _SIEMENS8_lcd_write_data
       017C  _SIEMENS8_UDC_CREATOR
       01A0  _SIEMENS8_ROW_CREATOR
       01C4  _rotEncDebug
       01C8  _rotEncUsingInterruptsInit
       0296  _rotEncLevelInit
       029E  _rotEncUpExternalInterrupt_isr
       02C9  RotaryEncoder.c:rotationIgnoreTimerOn
       02D2  RotaryEncoder.c:rotationIgnoreTimerOff
       02D7  RotaryEncoder.c:rotationIgnoreUpCounterReset
       02DB  RotaryEncoder.c:rotationIgnoreDownCounterReset
       02DF  _rotEncDownExternalInterrupt_isr
       038B  RotaryEncoder.c:enableSelectionTimeOut
       039B  RotaryEncoder.c:serviceSelectionTimeOut
       03CA  _rotEncTimerOverFlow_isr
       041A  _rotEncDebounceOverFlow_isr
       045B  RotaryEncoder.c:rotEncTimerReset
       0462  RotaryEncoder.c:rotEncFunction
       04F6  RotaryEncoder.c:rotEncToggleBit
       0502  _rotEncGetRotation
       0508  _rotEncGetPair
       050B  _rotEncGetLevel
       050E  _rotEncGetGroup
       0511  _rotEncGetSampleRate
       0514  _rotEncGetLastAction
       0517  _rotEncGetServiceReqFlag
       051D  _rotEncSetCurrentSampleRate
       0522  _rotEncSetCurrentGroup
       0527  _switchExternalInterrupt_isr
       059D  RotaryEncoder.c:rotEncBeginDebounce
       05A9  _rotEncSwitchSetState
       0628  _rotEncGetCurrentState
       062B  _rotEncGetRotationPosition
       064A  _RENCAppendStatusBit
       066E  _atmelReadPin
       06B3  _atmelReadPinUC
       0704  _atmelWrite
       0722  _atmelIOPortInit
       076B  _interruptTriggerSetup
       088C  _interruptEnable
       08C5  _externalInterruptInit
       08F5  _paliPackInit
       090B  _paliPackager
       092D  _paliPackTransmit
       0953  _timerInit
       099D  _timerOn
       09C7  _timerOff
       09EA  _timerReset
       09FD  _main
       0A08  _mainDisplaySoftwareVersionUntilFirstActuation
       0A21  _mainPreMainLoopUpdateSystem
       0A65  _mainUpdateSystem
       0AD3  Main.c:mainSystemNeedsUpdating
       0AE7  _mainFunctionalStateMachine
       0B73  _mainAppend32MEAudioStatusByte
       0B7D  _mainToggleBit
       0B89  _mainAllInit
       0BBB  _mainWatchDogInit
       0BBF  _mainAtmelRegInit
       0BCF  _mainLCDInit
       0BD2  _mainUART0Init
       0BD5  _mainAtmelPortInit
       0BF2  _mainProcessSRSelect
       0C33  _mainProcess32Select
       0C5B  _PROCESS_VOLUME_INFORMATION
       0EE2  Main.c:wait_ms
       0EF6  _UARTV2UART0Rx_isr
       0F2E  _UARTV2TransmitByte
       0F3F  _UARTV2TransmitPacket
       0F6F  _UARTV2UART0RxByte
       0F83  _UART0V2RxBuffer
       0FAD  _UARTV2RxReset
       0FB3  UART128V2.c:wait_ms
       0FC7  _UARTV2UART0Init
       0FDE  _EEPROM_initialization
       0FE2  _SAVE_DATA
       0FF3  _READ_BOARD_ISSUE
       1006  _SAVE_MODE_IN_EEPROM
       1013  _RECALL_MODE_FROM_EEPROM
       101D  _RECALL2
       1027  _RECALL
       1047  push_arg4
       1049  push_arg2
       104C  mod8u
       104E  div8u
       104F  xdiv8u
       1064  pop_xgset00FC
       106B  pop_xgset30FC
       1074  pop_xgsetF0FC
       107F  push_xgsetF0FC
       1081  push_xgset30FC
       1083  push_xgset00FC
       1085  push_xgset003C
       108A  push_xgset300C
       108F  pop_xgset300C
       1094  push_xgsetF00C
       109B  pop_xgsetF00C
       10A2  push_xgset303C
       10A9  pop_xgset303C
       10B0  lsl16
       10B7  _EEPROMread
       10BE  _EEPROMwrite
       10CD  __text_end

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
                             bss   017F   0091 =    145. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       017F  RotaryEncoder.c:tempdebug
       017F  __bss_start
       0180  RotaryEncoder.c:retemp2
       0181  RotaryEncoder.c:retemp
       0182  RotaryEncoder.c:debounceDelay1
       0183  RotaryEncoder.c:debounceDelay0
       0184  RotaryEncoder.c:rotEncSwitchPress
       0185  RotaryEncoder.c:rotEncRunningRotationalCounter
       0186  RotaryEncoder.c:rotEncoderAction
       0187  RotaryEncoder.c:encoderState
       0188  RotaryEncoder.c:tempDownPinLevel
       0189  RotaryEncoder.c:tempUpPinLevel
       018A  RotaryEncoder.c:downPinLevel
       018B  RotaryEncoder.c:upPinLevel
       018C  RotaryEncoder.c:switchBit
       018E  RotaryEncoder.c:downBit
       0190  RotaryEncoder.c:upBit
       0192  RotaryEncoder.c:switchPin
       0194  RotaryEncoder.c:switchDDR
       0196  RotaryEncoder.c:downPin
       0198  RotaryEncoder.c:upPin
       019A  RotaryEncoder.c:downDDR
       019C  RotaryEncoder.c:upDDR
       019E  RotaryEncoder.c:switchPort
       01A0  RotaryEncoder.c:downPort
       01A2  RotaryEncoder.c:upPort
       01A4  RotaryEncoder.c:levelStartUp
       01A5  RotaryEncoder.c:levelMin
       01A6  RotaryEncoder.c:levelMax
       01A7  RotaryEncoder.c:currentSampleRate
       01A8  RotaryEncoder.c:currentGroup
       01A9  RotaryEncoder.c:currentLevel
       01AA  RotaryEncoder.c:currentPair
       01AB  TimerLib.h:time
       01AC  TimerLib.h:timerSel
       01AD  PaliComProtocolPackager.c:arrayCounter
       01AF  _paliPackTxArrayGlobal
       01BB  TimerLib.c:prescaleTimer3
       01BD  TimerLib.c:prescaleTimer2
       01BF  TimerLib.c:prescaleTimer1
       01C1  TimerLib.h:time:1
       01C2  TimerLib.h:timerSel:1
       01C3  Main.c:volume_ones
       01C4  Main.c:volume_tens
       01C5  Main.c:volume_hundreds
       01C6  TimerLib.h:time:2
       01C7  TimerLib.h:timerSel:2
       01C8  UART128V2.c:uart_rx_buffer0
       0209  UART128V2.c:uart_received0
       020A  UART128V2.c:uart_tx_data0
       020B  UART128V2.c:uart_rx_index0
       020C  UART128V2.c:uart_new_data_sorted0
       020D  UART128V2.c:uart_rx_data0
       020E  TimerLib.h:time:3
       020F  TimerLib.h:timerSel:3
       0210  __bss_end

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

