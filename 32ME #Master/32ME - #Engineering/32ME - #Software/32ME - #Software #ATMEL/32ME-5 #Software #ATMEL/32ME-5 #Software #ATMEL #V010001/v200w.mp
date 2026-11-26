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
                            text   01A4   2058 =   8280. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       00D2  __text_start
       00D2  __start
       00F2  _exit
       00F3  SIEMENS8.c:wait_ms
       0107  _SIEMENS8_lcd_initialization
       014D  _SIEMENS8_lcd_display
       0169  _SIEMENS8_lcd_write_data
       017A  _SIEMENS8_UDC_CREATOR
       019E  _SIEMENS8_ROW_CREATOR
       01C2  _rotEncDebug
       01C6  _rotEncUsingInterruptsInit
       0294  _rotEncLevelInit
       029C  _rotEncUpExternalInterrupt_isr
       02C7  RotaryEncoder.c:rotationIgnoreTimerOn
       02D0  RotaryEncoder.c:rotationIgnoreTimerOff
       02D5  RotaryEncoder.c:rotationIgnoreUpCounterReset
       02D9  RotaryEncoder.c:rotationIgnoreDownCounterReset
       02DD  _rotEncDownExternalInterrupt_isr
       038B  RotaryEncoder.c:enableSelectionTimeOut
       039B  RotaryEncoder.c:serviceSelectionTimeOut
       03CA  _rotEncTimerOverFlow_isr
       041A  _rotEncDebounceOverFlow_isr
       045B  RotaryEncoder.c:rotEncTimerReset
       045F  RotaryEncoder.c:rotEncFunction
       04F3  RotaryEncoder.c:rotEncToggleBit
       04FF  _rotEncGetRotation
       0505  _rotEncGetPair
       0508  _rotEncGetLevel
       050B  _rotEncGetGroup
       050E  _rotEncGetSampleRate
       0511  _rotEncGetLastAction
       0514  _rotEncGetServiceReqFlag
       051A  _rotEncSetCurrentSampleRate
       051F  _rotEncSetCurrentGroup
       0524  _switchExternalInterrupt_isr
       059A  RotaryEncoder.c:rotEncBeginDebounce
       05A6  _rotEncSwitchSetState
       065B  _rotEncGetCurrentState
       065E  _rotEncGetRotationPosition
       067D  _RENCAppendStatusBit
       06A1  _atmelReadPin
       06E6  _atmelReadPinUC
       0737  _atmelWrite
       0755  _atmelIOPortInit
       079E  _interruptTriggerSetup
       08BF  _interruptEnable
       08F8  _externalInterruptInit
       0928  _paliPackInit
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
       0BA2  _mainAppend32MEAudioStatusByte
       0BAC  _mainToggleBit
       0BB8  _mainAllInit
       0BEA  _mainWatchDogInit
       0BEE  _mainAtmelRegInit
       0BFE  _mainLCDInit
       0C01  _mainUART0Init
       0C04  _mainAtmelPortInit
       0C21  _mainProcessSRSelect
       0C62  _mainProcess32Select
       0C8A  _PROCESS_VOLUME_INFORMATION
       0F11  Main.c:wait_ms
       0F25  _UARTV2UART0Rx_isr
       0F5D  _UARTV2TransmitByte
       0F6E  _UARTV2TransmitPacket
       0F9E  _UARTV2UART0RxByte
       0FB2  _UART0V2RxBuffer
       0FDC  _UARTV2RxReset
       0FE2  UART128V2.c:wait_ms
       0FF6  _UARTV2UART0Init
       100D  _EEPROM_initialization
       1011  _SAVE_DATA
       1023  _READ_BOARD_ISSUE
       1038  _SAVE_MODE_IN_EEPROM
       1046  _RECALL_MODE_FROM_EEPROM
       1050  _RECALL2
       105A  _RECALL
       107A  push_arg4
       107C  push_arg2
       107F  mod8u
       1081  div8u
       1082  xdiv8u
       1097  pop_xgset00FC
       109E  pop_xgset30FC
       10A7  pop_xgsetF0FC
       10B2  push_xgsetF0FC
       10B4  push_xgset30FC
       10B6  push_xgset00FC
       10B8  push_xgset003C
       10BD  push_xgset300C
       10C2  pop_xgset300C
       10C7  push_xgsetF00C
       10CE  pop_xgsetF00C
       10D5  push_xgset303C
       10DC  pop_xgset303C
       10E3  lsl16
       10EA  _EEPROMread
       10EF  _EEPROMwrite
       10FE  __text_end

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
       01AD  TimerLib.h:time:6
       01AE  TimerLib.h:timerSel:6
       01AF  TimerLib.h:time:1
       01B0  TimerLib.h:timerSel:1
       01B1  PaliComProtocolPackager.c:arrayCounter
       01B3  _paliPackTxArrayGlobal
       01BF  TimerLib.h:time:2
       01C0  TimerLib.h:timerSel:2
       01C1  TimerLib.c:prescaleTimer3
       01C3  TimerLib.c:prescaleTimer2
       01C5  TimerLib.c:prescaleTimer1
       01C7  TimerLib.h:time:7
       01C8  TimerLib.h:timerSel:7
       01C9  Main.c:volume_ones
       01CA  Main.c:volume_tens
       01CB  Main.c:volume_hundreds
       01CC  TimerLib.h:time:3
       01CD  TimerLib.h:timerSel:3
       01CE  UART128V2.c:uart_new_data_sorted0
       01CF  UART128V2.c:uart_rx_data0
       01D0  UART128V2.c:uart_tx_data0
       01D1  UART128V2.c:uart_received0
       01D2  UART128V2.c:uart_rx_index0
       01D3  UART128V2.c:uart_rx_buffer0
       0214  TimerLib.h:time:4
       0215  TimerLib.h:timerSel:4
       0216  TimerLib.h:time:5
       0217  TimerLib.h:timerSel:5
       0218  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0070 =    112. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avrv712\lib\crtatmega.o	[ crtatmega.s ]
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

