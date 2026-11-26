#ifndef __UARTAt128_h
#define __UartAt128_h

#include <iom128v.h>
#include "common.h"
#include "Main.h"

void uart0_init(void);
void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_buffer);
unsigned char UART0_receive(void);
void UART0_flush(void);
void UART0_receive_buffer(unsigned char data);
void UART0_RX_RESET(void);
void UART0_disable(void);
void UART0_enable(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
unsigned char UART1_receive(void);
void UART1_translate(void);
void UART1_transmit(unsigned char data);

extern unsigned char uart_rx_buffer0[];

#endif