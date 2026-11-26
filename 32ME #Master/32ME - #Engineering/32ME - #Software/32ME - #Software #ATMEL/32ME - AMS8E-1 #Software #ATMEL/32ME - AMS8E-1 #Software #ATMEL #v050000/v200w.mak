CC = iccavr
CFLAGS =  -IH:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012 -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o dolby.o UARTAt128.o SPIAt128.o AMS8E1Iss3.o cs8416.o alteraCom.o Atmega128Driver.o altspi.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Atmega128Driver.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\cs8416.h
v200w.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\v200w.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\v200w.c
dolby.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h
dolby.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.c
UARTAt128.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.h C:\iccv7avr\include\iom128v.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.h
UARTAt128.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.c
SPIAt128.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.h C:\iccv7avr\include\iom128v.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h
SPIAt128.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.c
AMS8E1Iss3.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Atmega128Driver.h
AMS8E1Iss3.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\AMS8E1Iss3.c
cs8416.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\cs8416.h C:\iccv7avr\include\iom128v.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h
cs8416.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\cs8416.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\cs8416.c
alteraCom.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\alteraCom.h C:\iccv7avr\include\iom128v.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Main.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\macros.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\UARTAt128.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\SPIAt128.h
alteraCom.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\alteraCom.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\alteraCom.c
Atmega128Driver.o: H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Atmega128Driver.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h
Atmega128Driver.o:	H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Atmega128Driver.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\Atmega128Driver.c
altspi.o: H:\Engineering\RD\RD1_M6205_3G_SDI\Ali\M62053GNLC\M6205\application\altspi.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\common.h C:\iccv7avr\include\eeprom.h H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\dolby.h
altspi.o:	H:\Engineering\RD\RD1_M6205_3G_SDI\Ali\M62053GNLC\M6205\application\altspi.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD1_M6205_3G_SDI\Ali\M62053GNLC\M6205\application\altspi.c
