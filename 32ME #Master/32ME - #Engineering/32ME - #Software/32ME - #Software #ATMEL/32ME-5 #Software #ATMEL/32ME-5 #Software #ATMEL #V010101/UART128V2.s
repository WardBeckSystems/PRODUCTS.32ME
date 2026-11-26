	.module UART128V2.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\UART128V2.c
	.area vector(rom, abs)
	.org 72
	jmp _UARTV2UART0Rx_isr
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\UART128V2.c
	.dbfunc e UARTV2UART0Rx_isr _UARTV2UART0Rx_isr fV
	.even
_UARTV2UART0Rx_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 19
; /*******************************************************************************/
; /* Name: UART128V2.c
; /* Desc: made for atmega128.  UART functions and initializations.
; /*
; /*
; /*
; /******************************************************************************/
; 
; #include "UART128V2.h"
; 
; static unsigned char uart_rx_data0, uart_new_data_sorted0, uart_rx_index0, uart_tx_data0, uart_received0;
; static unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; static void wait_ms(int time);
; 
; /*====================== RX AND TX FUNCTIONS ==============================*/
; 
; #pragma interrupt_handler UARTV2UART0Rx_isr:19
; void UARTV2UART0Rx_isr(void)
; {
	.dbline 20
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 21
;   WDR();
	wdr
	.dbline 23
;   
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 24
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L2
X0:
	.dbline 24
	.dbline 25
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 26
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 27
; 	   }
	xjmp L3
L2:
	.dbline 28
;  	else{
	.dbline 29
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 30
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 31
; 	   }
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R2,y+
	out 0x3f,R2
	ld R31,y+
	ld R30,y+
	ld R25,y+
	ld R24,y+
	ld R2,y+
	reti
	.dbend
	.dbfunc e UARTV2TransmitByte _UARTV2TransmitByte fV
;           data -> R10
	.even
_UARTV2TransmitByte::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 42
; 
; }
; 
; /******************************************************************************/
; /* Name: 
; /* Desc: 
; /*
; /*
; /******************************************************************************/
; void UARTV2TransmitByte(unsigned char data)
; {
	.dbline 43
;  	 wait_ms(35); // delay required to give atmel on main board time to process data before bogging
	ldi R16,35
	ldi R17,0
	xcall _wait_ms
	xjmp L6
L5:
	.dbline 47
; 	 			  // down the uart bus.  30 ms seemed to work well.  without this delay, when knob is
; 				  // rotated quickly, it would cuase system to behave very sluggishly.
;  	 while (!(UCSR0A & (1<<UDRE0))) // loop until transmit buffer is empty
;  	 {
	.dbline 48
;   	   	   NOP();
	nop
	.dbline 49
;  	 }
L6:
	.dbline 46
	sbis 0xb,5
	rjmp L5
X1:
	.dbline 51
;  
; 	 UDR0 = data;
	out 0xc,R10
	.dbline 52
; 	 uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.dbfunc e UARTV2TransmitPacket _UARTV2TransmitPacket fV
; volumeHundreds -> R12
;     volumeOnes -> R10
;     volumeTens -> R12
; thirtyTwoMEAudioStatusx -> y+6
;        volumex -> R10
;      pairDatax -> R14
	.even
_UARTV2TransmitPacket::
	xcall push_xgset00FC
	mov R10,R18
	mov R14,R16
	.dbline -1
	.dbline 78
; 	
; 	
; }
; 
; /******************************************************************************/
; /* Name: UARTV2TransmitPacket
; /* Desc: function is specific to 32 ME product.  Transmits a packet of data in the
; /* 		 following format:
; 		 		   
; 				   1st byte: #
; 				   2nd byte: F
; 				   3rd byte: pair select data
; 				   4th byte: ?
; 				   5th byte: volume level data
; 				   6th byte: E
; 				   7th byte: 32ME audio status bit0: 1 = monitor chans 33 - 64
; 				   	   		 	  			   		 0 = monitor chans 0 - 32
; 				   						 bit [2,1]: 00 = smux1 (30khz to 50khz sample rate)
; 										 	 		01 = smux2 (60khz to 100khz sample rate)
; 													10 = smux4 (120khz to 200khz sample rate)
; /*
; /*
; /*
; /******************************************************************************/
; void UARTV2TransmitPacket(unsigned char pairDatax, unsigned char volumex, unsigned char thirtyTwoMEAudioStatusx)
; {
	.dbline 81
;   	 unsigned char volumeTens, volumeOnes, volumeHundreds;
; 	 
; 	 wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 83
; 	 
; 	 volumeHundreds = volumex/100;
	ldi R17,100
	mov R16,R10
	xcall div8u
	mov R12,R16
	.dbline 84
; 	 volumeTens = ((volumex/10) - (volumeHundreds*10));
	ldi R24,10
	mul R24,R12
	movw R2,R0
	ldi R17,10
	mov R16,R10
	xcall div8u
	mov R12,R16
	sub R12,R2
	.dbline 85
; 	 volumeOnes = volumex-((volumex/10)*10);
	ldi R17,10
	mov R16,R10
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R10,R0
	.dbline 87
; 	 
; 	 UARTV2TransmitByte(POUND);
	ldi R16,35
	xcall _UARTV2TransmitByte
	.dbline 88
; 	 UARTV2TransmitByte(chF);
	ldi R16,70
	xcall _UARTV2TransmitByte
	.dbline 89
; 	 UARTV2TransmitByte(pairDatax);
	mov R16,R14
	xcall _UARTV2TransmitByte
	.dbline 90
; 	 UARTV2TransmitByte(volumeTens);
	mov R16,R12
	xcall _UARTV2TransmitByte
	.dbline 93
; 			   
; 			
; 	 UARTV2TransmitByte(volumeOnes);	 
	mov R16,R10
	xcall _UARTV2TransmitByte
	.dbline 94
;      UARTV2TransmitByte(chE);     
	ldi R16,69
	xcall _UARTV2TransmitByte
	.dbline 98
; // PLO REM		  UART0_transmit(SDI12); //Ali-Add
; 				  
; 	 //thirtyTwoMEAudioStatusx = 0x05; // testing purposes.
; 	 UARTV2TransmitByte(thirtyTwoMEAudioStatusx);
	ldd R16,y+6
	xcall _UARTV2TransmitByte
	.dbline 99
; 	 UARTV2TransmitByte(0);//UARTV2TransmitByte(input_number);	
	clr R16
	xcall _UARTV2TransmitByte
	.dbline 100
; 	 UARTV2TransmitByte(DOLLAR);
	ldi R16,36
	xcall _UARTV2TransmitByte
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset00FC
	.dbsym r volumeHundreds 12 c
	.dbsym r volumeOnes 10 c
	.dbsym r volumeTens 12 c
	.dbsym l thirtyTwoMEAudioStatusx 6 c
	.dbsym r volumex 10 c
	.dbsym r pairDatax 14 c
	.dbend
	.dbfunc e UARTV2UART0RxByte _UARTV2UART0RxByte fc
;          dummy -> R12
;              i -> R10
	.even
_UARTV2UART0RxByte::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 106
; }
; /****************************************************************/
; 
; /*****************************************************************************/
; unsigned char UARTV2UART0RxByte(void)
; {
	.dbline 111
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L10
X2:
	.dbline 111
	.dbline 113
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L12
X3:
	.dbline 113
	.dbline 114
; 		   i = UDR0;
	in R10,0xc
	.dbline 115
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 116
; 		   }
	xjmp L13
L12:
	.dbline 117
; 		else{
	.dbline 118
; 			dummy = UDR0;
	in R12,0xc
	.dbline 120
; 			//SIEMENS8_lcd_display(error);
; 			UARTV2RxReset();			//restart UART0 receiver
	xcall _UARTV2RxReset
	.dbline 121
; 			}
L13:
	.dbline 122
; 	}
L10:
	.dbline 123
;  return i;
	mov R16,R10
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0V2RxBuffer _UART0V2RxBuffer fV
;           data -> R16
	.even
_UART0V2RxBuffer::
	.dbline -1
	.dbline 128
; }
; 
; /*************************************************************/
; void UART0V2RxBuffer(unsigned char data)
; {
	.dbline 129
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L15
X4:
	.dbline 129
	.dbline 130
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 131
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 132
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L17
X5:
	.dbline 132
	.dbline 133
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 134
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 135
; 	   }
	xjmp L18
L17:
	.dbline 136
;  	else{
	.dbline 137
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 138
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 139
; 	   }
L18:
	.dbline 140
; 	}
L15:
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UARTV2RxReset _UARTV2RxReset fV
	.even
_UARTV2RxReset::
	.dbline -1
	.dbline 144
; }
; 
; void UARTV2RxReset(void)
; {
	.dbline 145
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 146
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 147
;  UCSR0B |= 0x10;			//enable rxen
	sbi 0xa,4
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc s wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms:
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 151
; }
; 
; static void wait_ms(int time)
; {
	xjmp L22
L21:
	.dbline 154
; 	int i;
; 	
; 	while(time){
	.dbline 155
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L24:
	.dbline 156
; 			  	  WDR();		  // this loop equals one ms
	wdr
L25:
	.dbline 155
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 155
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L24
X6:
	.dbline 158
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 159
; 			  }
L22:
	.dbline 154
	cpi R16,0
	cpc R16,R17
	brne L21
X7:
	.dbline -2
L20:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e UARTV2UART0Init _UARTV2UART0Init fV
	.even
_UARTV2UART0Init::
	.dbline -1
	.dbline 172
; 			  
; }
; 
; /*=============== INITIALIZATIONS ============================================*/
; 
; /*******************************************************************************
; /* NAME: UARTV2UART0Init
; /* Desc: Initializes UART0
; /*
; /*
; /******************************************************************************/
; void UARTV2UART0Init(void)
; {
	.dbline 173
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 174
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 175
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 176
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 177
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 179
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 181
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 182
;  PORTF &= ~0x04; //set U16 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L28:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\UART128V2.c
_uart_new_data_sorted0:
	.blkb 1
	.dbsym s uart_new_data_sorted0 _uart_new_data_sorted0 c
_uart_rx_data0:
	.blkb 1
	.dbsym s uart_rx_data0 _uart_rx_data0 c
_uart_tx_data0:
	.blkb 1
	.dbsym s uart_tx_data0 _uart_tx_data0 c
_uart_received0:
	.blkb 1
	.dbsym s uart_received0 _uart_received0 c
_uart_rx_index0:
	.blkb 1
	.dbsym s uart_rx_index0 _uart_rx_index0 c
_uart_rx_buffer0:
	.blkb 65
	.dbsym s uart_rx_buffer0 _uart_rx_buffer0 A[65:65]c
_time:
	.blkb 1
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
;  
; }
