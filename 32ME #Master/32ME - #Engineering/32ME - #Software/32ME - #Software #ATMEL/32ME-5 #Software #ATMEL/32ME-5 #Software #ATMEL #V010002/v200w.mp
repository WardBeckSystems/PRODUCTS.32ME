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
                            text   01A4   2062 =   8290. bytes (rel,con,rom)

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
       065E  _rotEncGetCurrentState
       0661  _rotEncGetRotationPosition
       0680  _RENCAppendStatusBit
       06A4  _atmelReadPin
       06E9  _atmelReadPinUC
       073A  _atmelWrite
       0758  _atmelIOPortInit
       07A1  _interruptTriggerSetup
       08C2  _interruptEnable
       08FB  _externalInterruptInit
       092B  _paliPackInit
       0941  _paliPackager
       0963  _paliPackTransmit
       0989  _timerInit
       09D3  _timerOn
       09FD  _timerOff
       0A20  _timerReset
       0A33  _main
       0A3E  _mainDisplaySoftwareVersionUntilFirstActuation
       0A57  _mainPreMainLoopUpdateSystem
       0A9B  _mainUpdateSystem
       0B09  Main.c:mainSystemNeedsUpdating
       0B1D  _mainFunctionalStateMachine
       0BA9  _mainAppend32MEAudioStatusByte
       0BB3  _mainToggleBit
       0BBF  _mainAllInit
       0BF1  _mainWatchDogInit
       0BF5  _mainAtmelRegInit
       0C05  _mainLCDInit
       0C08  _mainUART0Init
       0C0B  _mainAtmelPortInit
       0C28  _mainProcessSRSelect
       0C69  _mainProcess32Select
       0C91  _PROCESS_VOLUME_INFORMATION
       0F18  Main.c:wait_ms
       0F2C  _UARTV2UART0Rx_isr
       0F64  _UARTV2TransmitByte
       0F75  _UARTV2TransmitPacket
       0FA5  _UARTV2UART0RxByte
       0FB9  _UART0V2RxBuffer
       0FE3  _UARTV2RxReset
       0FE9  UART128V2.c:wait_ms
       0FFD  _UARTV2UART0Init
       1014  _EEPROM_initialization
       1018  _SAVE_DATA
       1029  _READ_BOARD_ISSUE
       103C  _SAVE_MODE_IN_EEPROM
       1049  _RECALL_MODE_FROM_EEPROM
       1053  _RECALL2
       105D  _RECALL
       107D  push_arg4
       107F  push_arg2
       1082  mod8u
       1084  div8u
       1085  xdiv8u
       109A  pop_xgset00FC
       10A1  pop_xgset30FC
       10AA  pop_xgsetF0FC
       10B5  push_xgsetF0FC
       10B7  push_xgset30FC
       10B9  push_xgset00FC
       10BB  push_xgset003C
       10C0  push_xgset300C
       10C5  pop_xgset300C
       10CA  push_xgsetF00C
       10D1  pop_xgsetF00C
       10D8  push_xgset303C
       10DF  pop_xgset303C
       10E6  lsl16
       10ED  _EEPROMread
       10F4  _EEPROMwrite
       1103  __text_end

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

