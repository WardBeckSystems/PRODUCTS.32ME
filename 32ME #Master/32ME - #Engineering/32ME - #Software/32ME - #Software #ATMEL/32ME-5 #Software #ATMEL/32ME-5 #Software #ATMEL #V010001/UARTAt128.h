#ifndef __ATMEGA128UART_H
#define __ATMEGA128UART_H

#include <iom128v.h>
#include "common.h"
#include "Main.h"
#include "RotaryEncoder.h"
// these are the subroutines pertaining to the UART

void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_BUFFER);
void UART0_com_check(void);
unsigned char UART0_receive(void);
void UART0_receive_buffer(unsigned char data);
void UART0_RX_RESET(void);

void UART0_flush(void);
void UART0_disable(void);
void UART0_enable(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
void UART1_transmit_counter(void);
unsigned char UART1_receive(void);
void UART1_RX_RESET(void);
void UART1_translate(unsigned char data);
void UART1_com_check(void);

extern unsigned char uart_rx_buffer0[];
extern unsigned char uart_rx_index0, uart_tx_index0, uart_received0;
extern unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0;
extern unsigned char thirtyTwoMEAudioStatus;



#endif