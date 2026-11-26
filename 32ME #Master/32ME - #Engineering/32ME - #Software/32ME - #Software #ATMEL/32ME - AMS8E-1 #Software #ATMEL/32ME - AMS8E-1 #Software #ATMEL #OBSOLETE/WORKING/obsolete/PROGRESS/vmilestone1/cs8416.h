#ifndef __cs8416_h
#define __cs8416_h

#include <iom128v.h>
#include "Main.h"
#include "common.h"

void init_CS8416(void);
void CS8416_write_ALL(unsigned char address, unsigned char data);
void CS8416_write1(unsigned char address, unsigned char data);
void CS8416_write2(unsigned char address, unsigned char data);
void CS8416_write3(unsigned char address, unsigned char data);
void CS8416_write4(unsigned char address, unsigned char data);
void CS8416_write5(unsigned char address, unsigned char data);
void CS8416_write_data(unsigned char data_out);
unsigned char CS8416_read1(unsigned char address);
unsigned char CS8416_read2(unsigned char address);
unsigned char CS8416_read3(unsigned char address);
unsigned char CS8416_read4(unsigned char address);
unsigned char CS8416_read5(unsigned char address);
unsigned char CS8416_read_data(void);
void RESET_CS8416(void);
void RESET_CS8416_REF(void);
unsigned char CS8416_READ_LOCK_ALL(void);
unsigned char CS8416_READ_AUDIO_ALL(void);



#endif