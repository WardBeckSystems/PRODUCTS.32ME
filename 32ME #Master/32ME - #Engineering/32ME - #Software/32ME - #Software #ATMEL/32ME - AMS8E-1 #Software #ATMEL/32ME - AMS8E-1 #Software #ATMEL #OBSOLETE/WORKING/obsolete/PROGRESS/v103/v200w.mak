CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o dolby.o UARTAt128.o SPIAt128.o AMS8E1Iss3.o cs8416.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\UARTAt128.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\Main.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\AMS8E1Iss3.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\cs8416.h
v200w.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\v200w.c
dolby.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h
dolby.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.c
UARTAt128.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\UARTAt128.h C:\iccv7avr\include\iom128v.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\Main.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.h
UARTAt128.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\UARTAt128.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\UARTAt128.c
SPIAt128.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.h C:\iccv7avr\include\iom128v.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\Main.h
SPIAt128.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.c
AMS8E1Iss3.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\AMS8E1Iss3.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\SPIAt128.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\Main.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\UARTAt128.h
AMS8E1Iss3.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\AMS8E1Iss3.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\AMS8E1Iss3.c
cs8416.o: H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\cs8416.h C:\iccv7avr\include\iom128v.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\Main.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\dolby.h
cs8416.o:	H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\cs8416.c
	$(CC) -c $(CFLAGS) H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-1\WORKING\CURRENT\cs8416.c
