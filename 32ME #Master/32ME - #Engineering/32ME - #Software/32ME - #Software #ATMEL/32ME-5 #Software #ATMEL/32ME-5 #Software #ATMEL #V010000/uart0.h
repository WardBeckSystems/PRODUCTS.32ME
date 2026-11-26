#ifndef __UART0_H
#define __UART0_H

#define UART0_TX_PORT		PORTF
#define	uart0_tx_pin 		BIT3
#define UART0_RX_PORT		PORTF
#define	uart0_rx_pin 		BIT2

#define UART_RECEIVE_BUFFER	 255
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1

#define RX_BUFFER 			 23
#define RX_BUFFER_SIZE		 RX_BUFFER+1

extern unsigned char uart_rx_data0, uart_tx_data0;
extern unsigned char uart_sort_data0, uart_new_data_sorted0;
extern unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
extern unsigned char uart_rx_index0, uart_tx_index0;
extern unsigned char uart_received0;

extern void uart0_init(void);
extern void UART0_disable(void);
extern void UART0_enable(void);
extern unsigned char UART0_receive(void);
extern void UART0_RX_RESET(void);
extern void UART0_transmit(unsigned char data);

#endif
