CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = SIEMENS8.o RotaryEncoder.o Atmega128Driver.o ExternalInterrupt.o PaliComProtocolPackager.o TimerLib.o Main.o UART128V2.o eeprom.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
SIEMENS8.o: C:\DOCUME~1\Ali\Desktop\V010200\SIEMENS83.H C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\DOCUME~1\Ali\Desktop\V010200\common.h
SIEMENS8.o:	C:\DOCUME~1\Ali\Desktop\V010200\SIEMENS8.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\SIEMENS8.c
RotaryEncoder.o: C:\DOCUME~1\Ali\Desktop\V010200\RotaryEncoder.h C:\iccv715avr\include\iom128v.h C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.h C:\DOCUME~1\Ali\Desktop\V010200\PinAssignment.h C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\eeprom.h C:\DOCUME~1\Ali\Desktop\V010200\AMS8-5.h C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.h C:\DOCUME~1\Ali\Desktop\V010200\control.h
RotaryEncoder.o:	C:\DOCUME~1\Ali\Desktop\V010200\RotaryEncoder.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\RotaryEncoder.c
Atmega128Driver.o: C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
Atmega128Driver.o:	C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.c
ExternalInterrupt.o: C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.h C:\DOCUME~1\Ali\Desktop\V010200\PinAssignment.h C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
ExternalInterrupt.o:	C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.c
PaliComProtocolPackager.o: C:\DOCUME~1\Ali\Desktop\V010200\PaliComProtocolPackager.h C:\DOCUME~1\Ali\Desktop\V010200\UART128V2.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\eeprom.h
PaliComProtocolPackager.o:	C:\DOCUME~1\Ali\Desktop\V010200\PaliComProtocolPackager.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\PaliComProtocolPackager.c
TimerLib.o: C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
TimerLib.o:	C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.c
Main.o: C:\DOCUME~1\Ali\Desktop\V010200\Main2.h C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\DOCUME~1\Ali\Desktop\V010200\RotaryEncoder.h C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.h C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.h C:\DOCUME~1\Ali\Desktop\V010200\PinAssignment.h C:\DOCUME~1\Ali\Desktop\V010200\AMS8-5.h C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.h C:\DOCUME~1\Ali\Desktop\V010200\control.h C:\DOCUME~1\Ali\Desktop\V010200\UART128V2.h C:\DOCUME~1\Ali\Desktop\V010200\SIEMENS83.h
Main.o:	C:\DOCUME~1\Ali\Desktop\V010200\Main.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\Main.c
UART128V2.o: C:\DOCUME~1\Ali\Desktop\V010200\UART128V2.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\eeprom.h
UART128V2.o:	C:\DOCUME~1\Ali\Desktop\V010200\UART128V2.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\UART128V2.c
eeprom.o: C:\DOCUME~1\Ali\Desktop\V010200\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\DOCUME~1\Ali\Desktop\V010200\eeprom.h C:\DOCUME~1\Ali\Desktop\V010200\Main.h C:\DOCUME~1\Ali\Desktop\V010200\RotaryEncoder.h C:\DOCUME~1\Ali\Desktop\V010200\TimerLib.h C:\DOCUME~1\Ali\Desktop\V010200\ExternalInterrupt.h C:\DOCUME~1\Ali\Desktop\V010200\PinAssignment.h C:\DOCUME~1\Ali\Desktop\V010200\AMS8-5.h C:\DOCUME~1\Ali\Desktop\V010200\Atmega128Driver.h C:\DOCUME~1\Ali\Desktop\V010200\control.h C:\DOCUME~1\Ali\Desktop\V010200\UARTAt128.h
eeprom.o:	C:\DOCUME~1\Ali\Desktop\V010200\eeprom.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V010200\eeprom.c
