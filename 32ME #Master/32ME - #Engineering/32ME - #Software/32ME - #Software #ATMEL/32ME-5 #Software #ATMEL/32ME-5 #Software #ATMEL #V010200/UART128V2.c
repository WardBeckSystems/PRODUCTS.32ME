/*******************************************************************************/
/* Name: UART128V2.c
/* Desc: made for atmega128.  UART functions and initializations.
/*
/*
/*
/******************************************************************************/

#include "UART128V2.h"

static unsigned char uart_rx_data0, uart_new_data_sorted0, uart_rx_index0, uart_tx_data0, uart_received0;
static unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
static void wait_ms(int time);

/*====================== RX AND TX FUNCTIONS ==============================*/

#pragma interrupt_handler UARTV2UART0Rx_isr:19
void UARTV2UART0Rx_isr(void)
{
  uart_rx_data0 = UDR0;
  WDR();
  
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

/******************************************************************************/
/* Name: 
/* Desc: 
/*
/*
/******************************************************************************/
void UARTV2TransmitByte(unsigned char data)
{
 	 wait_ms(35); // delay required to give atmel on main board time to process data before bogging
	 			  // down the uart bus.  30 ms seemed to work well.  without this delay, when knob is
				  // rotated quickly, it would cuase system to behave very sluggishly.
 	 while (!(UCSR0A & (1<<UDRE0))) // loop until transmit buffer is empty
 	 {
  	   	   NOP();
 	 }
 
	 UDR0 = data;
	 uart_tx_data0++;
	
	
}

/******************************************************************************/
/* Name: UARTV2TransmitPacket
/* Desc: function is specific to 32 ME product.  Transmits a packet of data in the
/* 		 following format:
		 		   
				   1st byte: #
				   2nd byte: F
				   3rd byte: pair select data
				   4th byte: ?
				   5th byte: volume level data
				   6th byte: E
				   7th byte: 32ME audio status bit0: 1 = monitor chans 33 - 64
				   	   		 	  			   		 0 = monitor chans 0 - 32
				   						 bit [2,1]: 00 = smux1 (30khz to 50khz sample rate)
										 	 		01 = smux2 (60khz to 100khz sample rate)
													10 = smux4 (120khz to 200khz sample rate)
/*
/*
/*
/******************************************************************************/
void UARTV2TransmitPacket(unsigned char pairDatax, unsigned char volumex, unsigned char thirtyTwoMEAudioStatusx)
{
  	 unsigned char volumeTens, volumeOnes, volumeHundreds;
	 
	 wait_ms(100);
	 
	 volumeHundreds = volumex/100;
	 volumeTens = ((volumex/10) - (volumeHundreds*10));
	 volumeOnes = volumex-((volumex/10)*10);
	 
	 UARTV2TransmitByte(POUND);
	 UARTV2TransmitByte(chF);
	 UARTV2TransmitByte(pairDatax);
	 UARTV2TransmitByte(volumeTens);
			   
			
	 UARTV2TransmitByte(volumeOnes);	 
     UARTV2TransmitByte(chE);     
// PLO REM		  UART0_transmit(SDI12); //Ali-Add
				  
	 //thirtyTwoMEAudioStatusx = 0x05; // testing purposes.
	 UARTV2TransmitByte(thirtyTwoMEAudioStatusx);
	 UARTV2TransmitByte(0);//UARTV2TransmitByte(input_number);	
	 UARTV2TransmitByte(DOLLAR);
}
/****************************************************************/

/*****************************************************************************/
unsigned char UARTV2UART0RxByte(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else{
			dummy = UDR0;
			//SIEMENS8_lcd_display(error);
			UARTV2RxReset();			//restart UART0 receiver
			}
	}
 return i;
}

/*************************************************************/
void UART0V2RxBuffer(unsigned char data)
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

void UARTV2RxReset(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable rxen
}

static void wait_ms(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<100;i++)
			  	  WDR();		  // this loop equals one ms
	 		  
			  --time;
			  }
			  
}

/*=============== INITIALIZATIONS ============================================*/

/*******************************************************************************
/* NAME: UARTV2UART0Init
/* Desc: Initializes UART0
/*
/*
/******************************************************************************/
void UARTV2UART0Init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 //UCSR0B = 0x18;
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
 
}