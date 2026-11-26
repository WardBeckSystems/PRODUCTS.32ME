CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o AMS8-5.o eeprom.o SIEMENS8.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\mode5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\cs84xx.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS83.h
v200w.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\v200w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\v200w.c
common.o: C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\mode5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\cs84xx.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS83.h
common.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.c
control.o: C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\mode5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\cs84xx.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS83.h
control.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\control.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\control.c
AMS8-5.o: C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\mode5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\cs84xx.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS83.h
AMS8-5.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.c
eeprom.o: C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\AMS8-5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\mode5.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\cs84xx.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.h C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS83.h
eeprom.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\eeprom.c
SIEMENS8.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8.o:	C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS8.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\32ChannelMon\AMS8\Atmel\AMS8-B\AMS8-5\v1001\SIEMENS8.c
