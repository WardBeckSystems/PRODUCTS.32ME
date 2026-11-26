#ifndef __UART128V2_H
#define __UART128V2_H

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include "common.h"

#define UART_RECEIVE_BUFFER	  		   64
#define UART_RECEIVE_BUFFER_SIZE	   UART_RECEIVE_BUFFER+1



void UARTV2UART0Rx_isr(void);
void UARTV2TransmitByte(unsigned char data);
void UARTV2TransmitPacket(unsigned char pairDatax, unsigned char volumex, unsigned char thirtyTwoMEAudioStatusx);
unsigned char UARTV2UART0RxByte(void);
void UART0V2RxBuffer(unsigned char data);
void UARTV2RxReset(void);
void UARTV2UART0Init(void);



#endif