#include "common.h"

unsigned char uart_rx_data0, uart_tx_data0;
unsigned char uart_sort_data0 = NO, uart_new_data_sorted0 = NO;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
unsigned char uart_received0 = 0;

void uart0_init(void);
void UART0_disable(void);
void UART0_enable(void);
unsigned char UART0_receive(void);
void UART0_RX_RESET(void);
void UART0_transmit(unsigned char data);
void UART0_receive_buffer(unsigned char data);


/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart0_init(void)
{
 UCSR0B = 0x00; 	 //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; 	 //set baud rate lo
 UBRR0H = 0x00; 	 //set baud rate hi
 UCSR0B = 0x98;

 (UART0_TX_PORT) |= (uart0_tx_pin); 	 //set U10 to be TX
 (UART0_RX_PORT) &= ~(uart0_rx_pin); 	 //set U8 to be RX
 
}
/*************************************************************/
#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
  uart_rx_data0 = UDR0;
 
  uart_new_data_sorted0++;
  if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }
}
/***************************************************************/
void UART0_disable(void)
{
  UCSR0B &= ~BIT7;
}
/***************************************************************/
void UART0_enable(void)
{
  UCSR0B |= BIT7;
}
/****************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR0A & BIT7) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & (BIT4|BIT3|BIT2)) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else{
			dummy = UDR0;
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~BIT4;			//disable RXEN
 wait(500);
 UCSR0B |= BIT4;			//enable RXEN
}		
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & BIT5) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	}
}
/*************************************************************/
void UART0_receive_buffer(unsigned char data)
{
 if (uart_received0 != 0){
 	uart_received0--;
	uart_new_data_sorted0++;
 	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
	}
}
