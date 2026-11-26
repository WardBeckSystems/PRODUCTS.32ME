CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o control.o AMS8-5.o eeprom.o SIEMENS8.o Rotary_Encoder.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\mode5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\cs84xx.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS83.h
v200w.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\v200w.c
common.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\mode5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\cs84xx.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS83.h
common.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.c
control.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\mode5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\cs84xx.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS83.h
control.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\control.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\control.c
AMS8-5.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\mode5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\cs84xx.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS83.h
AMS8-5.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.c
eeprom.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\AMS8-5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\mode5.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\cs84xx.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS83.h
eeprom.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\eeprom.c
SIEMENS8.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h
SIEMENS8.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS8.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\SIEMENS8.c
Rotary_Encoder.o:
Rotary_Encoder.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\Rotary_Encoder.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\Rotary_Encoder.c
