CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8.o control.o mode5.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
v200w.o:	H:\AMS8\Software\Atmel\Ams8e-5\V2119\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\V2119\v200w.c
common.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
common.o:	H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\V2119\common.c
SIEMENS8.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8.o:	H:\AMS8\Software\Atmel\Ams8e-5\V2119\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\V2119\SIEMENS8.c
control.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
control.o:	H:\AMS8\Software\Atmel\Ams8e-5\V2119\control.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\V2119\control.c
mode5.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
mode5.o:	H:\AMS8\Software\Atmel\Ams8e-5\V2119\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS8\Software\Atmel\Ams8e-5\V2119\mode5.c
