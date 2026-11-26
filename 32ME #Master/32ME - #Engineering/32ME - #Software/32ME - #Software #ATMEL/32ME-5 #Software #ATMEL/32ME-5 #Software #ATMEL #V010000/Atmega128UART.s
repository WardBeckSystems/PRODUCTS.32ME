	.module Atmega128UART.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 64
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_received0 _uart_received0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_data_available0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e data_available0 _data_available0 c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received_dollar::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbsym e uart_received_dollar _uart_received_dollar c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 10
; #include "Atmega128UART.h"
; 
; unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
; unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
; unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
; unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
; 
; void uart0_init(void)
; {
	.dbline 11
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 12
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 13
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 14
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 15
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 17
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 19
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 20
;  PORTF &= ~0x04; //set U16 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
	.even
_uart0_rx_isr::
	st -y,R2
	st -y,R24
	st -y,R25
	st -y,R30
	st -y,R31
	in R2,0x3f
	st -y,R2
	.dbline -1
	.dbline 26
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 27
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 28
;   WDR();
	wdr
	.dbline 30
;   
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 31
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L3
X0:
	.dbline 31
	.dbline 32
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 33
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 34
; 	   }
	xjmp L4
L3:
	.dbline 35
;  	else{
	.dbline 36
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 37
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 38
; 	   }
L4:
	.dbline -2
L2:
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
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 43
; 
; }
; 
; void UART0_disable(void)
; {
	.dbline 44
;  UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 48
; }
; 
; void UART0_enable(void)
; {
	.dbline 49
;  UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 59
; }
; /**************************************************************/
; //UART1 initialisation
; // desired baud rate:9600
; // actual baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 60
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 61
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 62
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 63
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 64
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 65
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 76
;  
;  //PORTF |= 0x20; //set U22 to be TX
;  //PORTF &= ~0x10; //set U23 to be RX
;  
; }
; 
; /*************************************************************/
; /* 			This section is for the UART					 */
; /*************************************************************/
; void UART0_setup(void)
; {
	.dbline 77
;    if (communication_refresh == YES)
	lds R24,_communication_refresh
	cpi R24,1
	breq X13
	xjmp L9
X13:
X1:
	.dbline 78
;    {
	.dbline 79
;       communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 80
; 	  data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 81
; 	  if (communication_mode == VOLUME_SCREEN)
	lds R24,_communication_mode
	cpi R24,10
	brne L11
X2:
	.dbline 82
; 	  {
	.dbline 83
; 	     uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 84
; 	  }	   
	xjmp L12
L11:
	.dbline 85
; 	  else if (communication_mode == INFORMATION_SCREEN)
	lds R2,_communication_mode
	tst R2
	brne L13
X3:
	.dbline 86
; 	  {
	.dbline 87
; 	     switch (display)
	lds R16,_display
	clr R17
	cpi R16,0
	cpc R16,R17
	breq L18
X4:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L19
X5:
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L15
X6:
L21:
	cpi R16,11
	ldi R30,0
	cpc R17,R30
	breq L20
X7:
	xjmp L15
L18:
	.dbline 90
; 		 {
;             case CONFIGURATION:
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 91
; 		    break;
	xjmp L14
L19:
	.dbline 93
;  		    case DIALNORM:
; 		       command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 94
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 95
; 		    break; 		
	xjmp L14
L20:
	.dbline 97
;  		    case MIXLEVEL:
;  		       command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 98
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 99
; 		    break; 
	xjmp L14
L15:
	.dbline 101
;  		    default: 	   
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 102
; 		 }
	.dbline 103
; 	  }
	xjmp L14
L13:
	.dbline 104
; 	  else if (communication_mode == SOURCE_SCREEN)
	lds R24,_communication_mode
	cpi R24,1
	brne L22
X8:
	.dbline 105
; 	  {
	.dbline 106
; 	     uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 107
;       }
	xjmp L23
L22:
	.dbline 108
; 	  else if (communication_mode == FAVOURITE_SCREEN)
	lds R24,_communication_mode
	cpi R24,255
	brne L24
X9:
	.dbline 109
; 	  {
	.dbline 110
; 	     uart_byte0_next = FAVOURITE_COM;
	ldi R24,2
	sts _uart_byte0_next,R24
	.dbline 111
; 	  }
	xjmp L25
L24:
	.dbline 112
; 	  else if (communication_mode == LEFT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,11
	brne L26
X10:
	.dbline 113
; 	  {
	.dbline 114
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 115
; 	  }
	xjmp L27
L26:
	.dbline 116
; 	  else if (communication_mode == RIGHT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,12
	brne L28
X11:
	.dbline 117
; 	  {
	.dbline 118
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 119
; 	  }
	xjmp L29
L28:
	.dbline 120
; 	  else if (communication_mode == SETUP_SCREEN)
	lds R24,_communication_mode
	cpi R24,101
	brne L30
X12:
	.dbline 121
; 	  {
	.dbline 122
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 123
; 	  }
	xjmp L31
L30:
	.dbline 125
; 	  else
; 	  {
	.dbline 126
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 127
; 	  }
L31:
L29:
L27:
L25:
L23:
L14:
L12:
	.dbline 128
;    }
L9:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
;           temp -> R20
	.even
_UART0_transmit_counter::
	xcall push_xgsetF000
	sbiw R28,2
	.dbline -1
	.dbline 132
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 133
;    unsigned char temp =0;
	clr R20
	.dbline 135
;  
;    if (data_available0 == YES)
	lds R24,_data_available0
	cpi R24,1
	breq X95
	xjmp L33
X95:
X14:
	.dbline 136
;    {
	.dbline 137
;       if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L35
X15:
	.dbline 138
; 	     transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L36
L35:
	.dbline 140
; 	  else
; 	  {
	.dbline 141
; 	     transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 143
; 	     //uart_received0 = 0;		   //reset uart received flag
; 	     switch(uart_byte0)
	lds R22,_uart_byte0
	clr R23
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L40
X16:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brge X96
	xjmp L37
X96:
X17:
L174:
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne X97
	xjmp L67
X97:
X18:
	xjmp L37
L40:
	.dbline 146
; 		 {
; 	   	    case VOLUME_COM:		  	// F command transmission
; 			   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L41
X19:
	.dbline 147
; 			   {
	.dbline 148
; 			      volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 149
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 150
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 151
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 152
; 			   }
	xjmp L38
L41:
	.dbline 153
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L43
X20:
	.dbline 154
; 			   {
	.dbline 155
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 156
; 			   }
	xjmp L38
L43:
	.dbline 157
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L45
X21:
	.dbline 158
; 			   {
	.dbline 167
; /* Ali-Rem Start
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
; 				     UART0_transmit(chF);
; 				  else
; 				     UART0_transmit(volume_hundreds1);
; //Ali-Rem End */
; //Ali-Add Start
; 		  	   	  
; 				  pairSelect = RENCAppendStatusBit(7, thirtyTwoSelect, pairSelect);
	lds R2,_pairSelect
	clr R3
	std y+1,R3
	std y+0,R2
	lds R18,_thirtyTwoSelect
	lds R19,_thirtyTwoSelect+1
	ldi R16,7
	ldi R17,0
	xcall _RENCAppendStatusBit
	sts _pairSelect,R16
	.dbline 168
; 		  	      UART0_transmit(pairSelect);
	xcall _UART0_transmit
	.dbline 170
; //Ali-Add End
; 			   }
	xjmp L38
L45:
	.dbline 171
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L47
X22:
	.dbline 172
; 			   {
	.dbline 173
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L52
X23:
	lds R24,_mute
	cpi R24,1
	breq L52
X24:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L49
X25:
	lds R24,_mode
	cpi R24,2
	brne L49
X26:
L52:
	.dbline 174
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L38
L49:
	.dbline 176
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 177
; 			   }
	xjmp L38
L47:
	.dbline 178
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L53
X27:
	.dbline 179
; 			   {
	.dbline 180
; 			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L58
X28:
	lds R24,_mute
	cpi R24,1
	breq L58
X29:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L55
X30:
	lds R24,_mode
	cpi R24,2
	brne L55
X31:
L58:
	.dbline 181
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L38
L55:
	.dbline 183
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 184
; 			   }
	xjmp L38
L53:
	.dbline 185
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L59
X32:
	.dbline 186
; 			   {
	.dbline 187
; 			      UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 188
; 			   }
	xjmp L38
L59:
	.dbline 189
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L61
X33:
	.dbline 190
; 			   {
	.dbline 192
; //Ali-Rem			      UART0_transmit(source);
; 			      UART0_transmit(SDI12); //Ali-Add
	ldi R16,4
	xcall _UART0_transmit
	.dbline 193
; 			   }
	xjmp L38
L61:
	.dbline 194
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L63
X34:
	.dbline 195
; 			   {
	.dbline 196
; 			      UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 197
; 			   }
	xjmp L38
L63:
	.dbline 198
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L65
X35:
	.dbline 199
; 			   {
	.dbline 200
; 			      UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 201
; 			   }
	xjmp L38
L65:
	.dbline 203
; 			   else
; 			   {
	.dbline 204
; 			      uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 205
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 206
; 			   }
	.dbline 207
; 			break;
	xjmp L38
L67:
	.dbline 209
; 		    case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L68
X36:
	.dbline 210
; 			   {
	.dbline 211
; 			      UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 212
; 			   }
	xjmp L38
L68:
	.dbline 213
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L70
X37:
	.dbline 214
; 			   {
	.dbline 215
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 216
; 			   }
	xjmp L38
L70:
	.dbline 217
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L72
X38:
	.dbline 218
; 			   {
	.dbline 219
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 220
; 			   }
	xjmp L38
L72:
	.dbline 221
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L74
X39:
	.dbline 222
; 			   {
	.dbline 223
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 224
; 			   }
	xjmp L38
L74:
	.dbline 225
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L76
X40:
	.dbline 226
; 			   {
	.dbline 227
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 228
; 			   }
	xjmp L38
L76:
	.dbline 229
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L78
X41:
	.dbline 230
; 			   {
	.dbline 231
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 232
; 			   }
	xjmp L38
L78:
	.dbline 233
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L80
X42:
	.dbline 234
; 			   {
	.dbline 235
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 236
; 			   }
	xjmp L38
L80:
	.dbline 237
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L82
X43:
	.dbline 238
; 			   {
	.dbline 239
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 240
; 			   }
	xjmp L38
L82:
	.dbline 241
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L84
X44:
	.dbline 242
; 			   {
	.dbline 243
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 244
; 			   }
	xjmp L38
L84:
	.dbline 245
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L86
X45:
	.dbline 246
; 			   {
	.dbline 247
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 248
; 			   }
	xjmp L38
L86:
	.dbline 249
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L88
X46:
	.dbline 250
; 			   {
	.dbline 251
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 252
; 			   }
	xjmp L38
L88:
	.dbline 253
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L90
X47:
	.dbline 254
; 			   {
	.dbline 255
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 256
; 			   }
	xjmp L38
L90:
	.dbline 257
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L92
X48:
	.dbline 258
; 			   {
	.dbline 259
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 260
; 			   }
	xjmp L38
L92:
	.dbline 261
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L94
X49:
	.dbline 262
; 			   {
	.dbline 263
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 264
; 			   }
	xjmp L38
L94:
	.dbline 265
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L96
X50:
	.dbline 266
; 			   {
	.dbline 267
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 268
; 			   }
	xjmp L38
L96:
	.dbline 269
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L98
X51:
	.dbline 270
; 			   {
	.dbline 271
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 272
; 			   }
	xjmp L38
L98:
	.dbline 273
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L100
X52:
	.dbline 274
; 			   {
	.dbline 275
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 276
; 			   }
	xjmp L38
L100:
	.dbline 277
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L102
X53:
	.dbline 278
; 			   {
	.dbline 279
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 280
; 			   }
	xjmp L38
L102:
	.dbline 281
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L104
X54:
	.dbline 282
; 			   {
	.dbline 283
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 284
; 			   }
	xjmp L38
L104:
	.dbline 285
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L106
X55:
	.dbline 286
; 			   {
	.dbline 287
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 288
; 			   }
	xjmp L38
L106:
	.dbline 289
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L108
X56:
	.dbline 290
; 			   {
	.dbline 291
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 292
; 			   }
	xjmp L38
L108:
	.dbline 293
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L110
X57:
	.dbline 294
; 			   {
	.dbline 295
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 296
; 			   }
	xjmp L38
L110:
	.dbline 297
; 			   else if (uart_tx_data0 == 22)
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L112
X58:
	.dbline 298
; 			   {
	.dbline 299
; 			   	  UART0_transmit(monitor_mode_output);
	lds R16,_monitor_mode_output
	xcall _UART0_transmit
	.dbline 300
; 			   }
	xjmp L38
L112:
	.dbline 301
; 			   else if (uart_tx_data0 == 23)
	lds R24,_uart_tx_data0
	cpi R24,23
	brne L114
X59:
	.dbline 302
; 			   {
	.dbline 303
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 304
; 			   }
	xjmp L38
L114:
	.dbline 306
; 			   else
; 			   {
	.dbline 307
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 308
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 309
; 			   }
	.dbline 310
; 			break;
	xjmp L38
L37:
	.dbline 313
; 		    default:			 // GENERAL COM
; 		   	   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L116
X60:
	.dbline 314
; 			   {
	.dbline 315
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 316
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 317
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 318
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 319
; 			   }
	xjmp L117
L116:
	.dbline 320
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L118
X61:
	.dbline 321
; 			   {
	.dbline 322
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 323
; 			   }
	xjmp L119
L118:
	.dbline 324
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L120
X62:
	.dbline 325
; 			   {
	.dbline 326
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 327
; 			   }
	xjmp L121
L120:
	.dbline 328
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L122
X63:
	.dbline 329
; 			   {
	.dbline 330
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 331
; 			   }
	xjmp L123
L122:
	.dbline 332
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L124
X64:
	.dbline 333
; 			   {
	.dbline 334
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 335
; 			   }
	xjmp L125
L124:
	.dbline 336
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L126
X65:
	.dbline 337
; 			   {
	.dbline 338
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 339
; 			   }
	xjmp L127
L126:
	.dbline 340
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L128
X66:
	.dbline 341
; 			   {
	.dbline 343
; //Ali-Rem			   	  UART0_transmit(source);
; 			   	  UART0_transmit(SDI12); //Ali-Add
	ldi R16,4
	xcall _UART0_transmit
	.dbline 344
; 			   }
	xjmp L129
L128:
	.dbline 345
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L130
X67:
	.dbline 346
; 			   {
	.dbline 347
; 			   	  UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 348
; 			   }
	xjmp L131
L130:
	.dbline 349
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L132
X68:
	.dbline 350
; 			   {
	.dbline 351
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 352
; 			   }
	xjmp L133
L132:
	.dbline 353
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L134
X69:
	.dbline 354
; 			   {
	.dbline 355
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L139
X70:
	lds R24,_mute
	cpi R24,1
	breq L139
X71:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L136
X72:
	lds R24,_mode
	cpi R24,2
	brne L136
X73:
L139:
	.dbline 356
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L135
L136:
	.dbline 358
; 				  else
; 				  	 UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 359
; 			   }
	xjmp L135
L134:
	.dbline 360
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L140
X74:
	.dbline 361
; 			   {
	.dbline 362
; 			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L145
X75:
	lds R24,_mute
	cpi R24,1
	breq L145
X76:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L142
X77:
	lds R24,_mode
	cpi R24,2
	brne L142
X78:
L145:
	.dbline 363
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L141
L142:
	.dbline 365
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 366
; 			   }
	xjmp L141
L140:
	.dbline 367
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L146
X79:
	.dbline 368
; 			   {
	.dbline 369
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L151
X80:
	lds R24,_mute
	cpi R24,1
	breq L151
X81:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L148
X82:
	lds R24,_mode
	cpi R24,2
	brne L148
X83:
L151:
	.dbline 370
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L147
L148:
	.dbline 372
; 				  else
; 				     UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 373
; 			   }
	xjmp L147
L146:
	.dbline 374
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L152
X84:
	.dbline 375
; 			   {
	.dbline 376
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 377
; 			   }
	xjmp L153
L152:
	.dbline 378
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L154
X85:
	.dbline 379
; 			   {
	.dbline 380
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 381
; 			   }
	xjmp L155
L154:
	.dbline 382
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L156
X86:
	.dbline 383
; 			   {
	.dbline 384
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 385
; 			   }
	xjmp L157
L156:
	.dbline 386
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L158
X87:
	.dbline 387
; 			   {
	.dbline 388
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 389
; 			   }
	xjmp L159
L158:
	.dbline 390
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L160
X88:
	.dbline 391
; 			   {
	.dbline 392
; 			   	  if (mode == DOLBY_MODE)
	lds R24,_mode
	cpi R24,1
	brne L162
X89:
	.dbline 393
; 				  {
	.dbline 394
; 				     temp = multi & BIT7;
	lds R20,_multi
	andi R20,128
	.dbline 395
; 					 temp = temp | NO1;
	ori R20,49
	.dbline 396
; 					 UART0_transmit(temp);
	mov R16,R20
	xcall _UART0_transmit
	.dbline 397
; 				  }
	xjmp L161
L162:
	.dbline 399
; 				  else
; 				     UART0_transmit(multi);	  // prologic is only used in PCM audio inputs
	lds R16,_multi
	xcall _UART0_transmit
	.dbline 400
; 				  }
	xjmp L161
L160:
	.dbline 401
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L164
X90:
	.dbline 402
; 			   {
	.dbline 403
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 404
; 			   }
	xjmp L165
L164:
	.dbline 405
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L166
X91:
	.dbline 406
; 			   {
	.dbline 407
; 			   	  UART0_transmit(mode_select);	
	lds R16,_mode_select
	xcall _UART0_transmit
	.dbline 408
; 			   }
	xjmp L167
L166:
	.dbline 409
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L168
X92:
	.dbline 410
; 			   {
	.dbline 411
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 412
; 			   }
	xjmp L169
L168:
	.dbline 413
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L170
X93:
	.dbline 414
; 			   {
	.dbline 415
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 416
; 			   }
	xjmp L171
L170:
	.dbline 417
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L172
X94:
	.dbline 418
; 			   {
	.dbline 419
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 420
; 			   }
	xjmp L173
L172:
	.dbline 422
; 			   else
; 			   {
	.dbline 423
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 424
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 425
; 			   }
L173:
L171:
L169:
L167:
L165:
L161:
L159:
L157:
L155:
L153:
L147:
L141:
L135:
L133:
L131:
L129:
L127:
L125:
L123:
L121:
L119:
L117:
	.dbline 426
; 		 }
L38:
	.dbline 427
; 	  }
L36:
	.dbline 428
;    }
L33:
	.dbline -2
L32:
	.dbline 0 ; func end
	adiw R28,2
	xjmp pop_xgsetF000
	.dbsym r temp 20 c
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 432
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 437
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L176
X98:
	.dbline 437
	.dbline 439
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L178
X99:
	.dbline 439
	.dbline 440
; 		   i = UDR0;
	in R10,0xc
	.dbline 441
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 442
; 		   }
	xjmp L179
L178:
	.dbline 443
; 		else{
	.dbline 444
; 			dummy = UDR0;
	in R12,0xc
	.dbline 446
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 447
; 			}
L179:
	.dbline 448
; 	}
L176:
	.dbline 449
;  return i;
	mov R16,R10
	.dbline -2
L175:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 453
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 454
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L181
X100:
	.dbline 454
	.dbline 455
; 	UDR0 = data;
	out 0xc,R16
	.dbline 456
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 458
; 	//com_counter0 = 0;
; 	}
L181:
	.dbline -2
L180:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 462
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 463
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 464
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 465
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L183:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 469
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 470
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L185
X101:
	.dbline 470
	.dbline 471
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 472
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 473
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L187
X102:
	.dbline 473
	.dbline 474
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 475
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 476
; 	   }
	xjmp L188
L187:
	.dbline 477
;  	else{
	.dbline 478
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 479
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 480
; 	   }
L188:
	.dbline 481
; 	}
L185:
	.dbline -2
L184:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;         index2 -> R10
;              i -> R20
;    data_buffer -> R16,R17
	.even
_UART0_translate::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 486
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 487
;    unsigned char index2=0;
	clr R10
	.dbline 488
;    unsigned char i = 0;
	clr R20
	.dbline 491
;    
;  
;    if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X177
	xjmp L190
X177:
X103:
	lds R2,_uart_sort_data0
	tst R2
	breq X178
	xjmp L190
X178:
X104:
	.dbline 492
;    {
	.dbline 493
;       com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 494
; 	  uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 495
; 	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	lds R2,_uart_received_POUND0
	tst R2
	brne L192
X105:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L192
X106:
	.dbline 496
; 	  {
	.dbline 498
; 	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		 uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 499
; 		 rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 500
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L194
X107:
	.dbline 501
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L191
L194:
	.dbline 503
; 		 else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 504
; 	  }
	xjmp L191
L192:
	.dbline 505
; 	  else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES))
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X179
	xjmp L196
X179:
X108:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X180
	xjmp L196
X180:
X109:
	.dbline 506
; 	  {
	.dbline 507
; 	     if (*(data_buffer + translate_index0) == DOLLAR)
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L198
X110:
	.dbline 508
; 		 {
	.dbline 510
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 511
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 512
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L200
X111:
	.dbline 513
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L200:
	.dbline 515
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 516
; 		 }
	xjmp L191
L198:
	.dbline 518
; 		 else
; 		 {
	.dbline 519
; 		    rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 520
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 521
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L202
X112:
	.dbline 522
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L202:
	.dbline 524
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 525
; 		 }
	.dbline 526
;       }
	xjmp L191
L196:
	.dbline 529
; 	
; 	  else
; 	  {
	.dbline 530
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L204
X113:
	.dbline 531
; 	   	    translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L204:
	.dbline 533
; 		 else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 534
; 	  }
	.dbline 535
;    }
	xjmp L191
L190:
	.dbline 537
;    else
;    {
	.dbline 538
;       if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X181
	xjmp L206
X181:
X114:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X182
	xjmp L206
X182:
X115:
	.dbline 539
; 	  {
	.dbline 540
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 541
; 	   	 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 542
; 	   	 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 543
; 	   	 if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT))
	lds R24,_rx_buffer
	cpi R24,65
	breq X183
	xjmp L208
X183:
X116:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X184
	xjmp L208
X184:
X117:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X185
	xjmp L208
X185:
X118:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X186
	xjmp L208
X186:
X119:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X187
	xjmp L208
X187:
X120:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X188
	xjmp L208
X188:
X121:
	.dbline 544
; 		 {  
	.dbline 545
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 546
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 547
; 			dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 548
; 			mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 549
; 			frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 550
; 			data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 551
; 			mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 552
; 			if (rx_buffer[13] == chX)
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X189
	xjmp L222
X189:
X122:
	.dbline 553
; 			{
	.dbline 554
; 			   extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 555
; 			   if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L226
X123:
	.dbline 556
; 			      dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L226:
	.dbline 557
; 			   if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L229
X124:
	.dbline 558
; 			      dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L229:
	.dbline 559
;                if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L232
X125:
	.dbline 560
; 				  centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L232:
	.dbline 561
; 			   if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L235
X126:
	.dbline 562
; 				  surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L235:
	.dbline 563
; 			   if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L238
X127:
	.dbline 564
; 				  rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L238:
	.dbline 569
; 			   //if (extended_bitstream_request_rec == chF)
; 			   //	begingain1 = rx_buffer[15];
; 			   //if (extended_bitstream_request_rec == chG)
; 			   //	endgain1 = rx_buffer[15];
; 			   if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L241
X128:
	.dbline 570
; 			      roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L241:
	.dbline 571
; 			   if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L244
X129:
	.dbline 572
; 			      samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L244:
	.dbline 573
; 			   if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L247
X130:
	.dbline 574
; 				  bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L247:
	.dbline 575
; 			   if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L250
X131:
	.dbline 576
; 				  ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L250:
	.dbline 577
;                if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L253
X132:
	.dbline 578
; 			      ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L253:
	.dbline 579
; 			   if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L256
X133:
	.dbline 580
; 				  stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L256:
	.dbline 581
; 			   if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L259
X134:
	.dbline 582
; 				  lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L259:
	.dbline 583
; 			   if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L262
X135:
	.dbline 584
; 				  lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L262:
	.dbline 585
; 			   if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L265
X136:
	.dbline 586
; 				  dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L265:
	.dbline 587
; 			   if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L268
X137:
	.dbline 588
; 				  dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L268:
	.dbline 589
; 			   if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L271
X138:
	.dbline 590
; 				  adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L271:
	.dbline 591
; 			   if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L274
X139:
	.dbline 592
; 				  dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L274:
	.dbline 593
; 			   if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L277
X140:
	.dbline 594
; 				  compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L277:
	.dbline 595
; 			   if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L280
X141:
	.dbline 596
; 				  originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L280:
	.dbline 597
;                if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L283
X142:
	.dbline 598
; 				  copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L283:
	.dbline 599
; 			   if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L286
X143:
	.dbline 600
; 				  dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L286:
	.dbline 601
; 			   if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L289
X144:
	.dbline 602
; 				  bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L289:
	.dbline 603
; 			   if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L292
X145:
	.dbline 604
; 			   	  lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L292:
	.dbline 605
; 			   if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L295
X146:
	.dbline 606
; 				  surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L295:
	.dbline 607
; 			   if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L298
X147:
	.dbline 608
; 				  surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L298:
	.dbline 611
; 				 			
;             //refresh = YES;
; 			}
L222:
	.dbline 612
; 			if (mode_select1 != mode)
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L301
X148:
	.dbline 613
; 			{
	.dbline 614
; 			   uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 615
; 			}
L301:
	.dbline 616
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L303
X149:
	.dbline 617
; 			{
	.dbline 618
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 619
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 620
; 		    }
L303:
	.dbline 621
; 			if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm))
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L305
X150:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L305
X151:
	.dbline 622
; 			{ // command3 is the program number
	.dbline 623
; 			   dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 624
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 625
; 			}
L305:
	.dbline 626
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L308
X152:
	.dbline 627
; 			{
	.dbline 628
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 629
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 630
; 			}
L308:
	.dbline 631
; 			if (mixlevel1 != mixlevel)
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L310
X153:
	.dbline 632
; 			{
	.dbline 633
; 			   mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 634
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 635
; 			}
L310:
	.dbline 636
; 			if (frame_rate1 != frame_rate)
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L312
X154:
	.dbline 637
; 			{
	.dbline 638
; 			   frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 639
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 640
; 			}
L312:
	.dbline 641
; 			if (data_rate1 != data_rate)
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L314
X155:
	.dbline 642
; 			{
	.dbline 643
; 			   data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 644
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 645
; 			}
L314:
	.dbline 646
; 			if (dolbybitstream1 != dolbybitstream)
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L316
X156:
	.dbline 647
; 			{
	.dbline 648
; 			   dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 649
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 650
; 			}
L316:
	.dbline 651
;    		    if (dolbysurround1 != dolbysurround)
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L318
X157:
	.dbline 652
; 			{
	.dbline 653
; 			   dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 654
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 655
; 			}
L318:
	.dbline 656
; 			if (centermix1 != centermix)
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L320
X158:
	.dbline 657
; 			{
	.dbline 658
; 			   centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 659
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 660
; 			}
L320:
	.dbline 661
; 			if (surroundmix1 != surroundmix)
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L322
X159:
	.dbline 662
; 			{
	.dbline 663
; 			   surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 664
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 665
; 		    }
L322:
	.dbline 666
; 			if (rfovermodulation1 != rfovermodulation)
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L324
X160:
	.dbline 667
; 			{
	.dbline 668
; 			   rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 669
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 670
; 			}
L324:
	.dbline 671
; 			if (begingain1 != begingain)
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L326
X161:
	.dbline 672
; 			{
	.dbline 673
; 			   begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 674
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 675
; 		    }
L326:
	.dbline 676
; 			if (endgain1 != endgain)
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L328
X162:
	.dbline 677
; 			{
	.dbline 678
; 			   endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 679
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 680
; 			}
L328:
	.dbline 681
; 			if (roomtype1 != roomtype)
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L330
X163:
	.dbline 682
; 			{
	.dbline 683
; 			   roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 684
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 685
; 			}
L330:
	.dbline 686
;             if (samplerate1 != samplerate)
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L332
X164:
	.dbline 687
; 			{
	.dbline 688
; 			   samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 689
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 690
; 			}
L332:
	.dbline 692
; 			  
; 			if (bitdepth1 != bitdepth)
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L334
X165:
	.dbline 693
; 			{
	.dbline 694
; 			   bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 695
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 696
; 			}	 	
L334:
	.dbline 698
; 			  
; 			if (copyright1 != copyright)
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L336
X166:
	.dbline 699
; 			{
	.dbline 700
; 			   copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 701
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 702
; 			}
L336:
	.dbline 704
; 				
; 			if (originalbitstream1 != originalbitstream)
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L341
X167:
	.dbline 705
; 			{
	.dbline 706
; 			   originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 707
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 708
; 			}
	xjmp L341
L340:
	.dbline 711
; 				 	 			 
; 			while (i < RX_BUFFER)
; 			{
	.dbline 712
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 713
; 			   i++;
	inc R20
	.dbline 714
; 		    }
L341:
	.dbline 710
	cpi R20,19
	brlo L340
X168:
	.dbline 715
; 		 }
	xjmp L207
L208:
	.dbline 717
; 	   
; 	     else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI))
	lds R24,_rx_buffer
	cpi R24,65
	breq X190
	xjmp L343
X190:
X169:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L343
X170:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L343
X171:
	.dbline 718
; 		 {  
	.dbline 719
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 720
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 721
; 			reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 722
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L350
X172:
	.dbline 723
; 			{
	.dbline 724
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 725
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 726
; 			}
L350:
	.dbline 727
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L355
X173:
	.dbline 728
; 			{
	.dbline 729
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 730
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 731
; 			}
	xjmp L355
L354:
	.dbline 734
; 			  
; 			while (i < RX_BUFFER)
; 			{
	.dbline 735
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 736
; 			   i++;
	inc R20
	.dbline 737
; 		    }
L355:
	.dbline 733
	cpi R20,19
	brlo L354
X174:
	.dbline 738
; 		 }
	xjmp L207
L343:
	.dbline 759
; 			  
; 	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
; 		   	  format1 = rx_buffer[1];
; 			  configuration1 = rx_buffer[3];
; 			  dialnorm1 = rx_buffer[6];
; 			  if (format1 != format){
; 			  	 format = format1;
; 				 refresh = YES;
; 				 }
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
; 			  	 dialnorm = dialnorm1;
; 				 refresh = YES;
; 			  	 }
; 			  if (configuration1 != configuration){
; 			  	 configuration = configuration1;
; 				 refresh = YES;
; 			  	 }
; 			  }*/
; 	    
;          else
; 		 {
	.dbline 760
; 		    uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 761
; 	   		uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 762
; 	   		uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 763
; 			rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L358
L357:
	.dbline 765
; 	    	while (i < RX_BUFFER)
; 			{
	.dbline 766
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 767
; 			   i++;
	inc R20
	.dbline 768
; 			}
L358:
	.dbline 764
	cpi R20,19
	brlo L357
X175:
	.dbline 769
; 		 }
	.dbline 770
; 	  }
	xjmp L207
L206:
	.dbline 772
; 		
; 	  else if (uart_received_POUND0 != YES)
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L360
X176:
	.dbline 773
; 	  {
	.dbline 774
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 775
; 	     uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 776
; 	     uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 777
; 	     rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 778
; 	  }
L360:
L207:
	.dbline 779
;    }
L191:
	.dbline -2
L189:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r index2 10 c
	.dbsym r i 20 c
	.dbsym r data_buffer 16 pc
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 783
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 784
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L363
X191:
	.dbline 785
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L364
L363:
	.dbline 786
; 	else{
	.dbline 787
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 788
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 791
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 792
; 	   }
L364:
	.dbline -2
L362:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 797
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 798
;    if (data_available1 == YES)
	lds R24,_data_available1
	cpi R24,1
	breq X202
	xjmp L366
X202:
X192:
	.dbline 799
;    {
	.dbline 800
;       if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L368
X193:
	.dbline 801
; 	     transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L369
L368:
	.dbline 803
; 	  else
; 	  {
	.dbline 804
; 	     transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 805
; 	     com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 806
; 	     if (uart_byte1 == 0)
	lds R2,_uart_byte1
	tst R2
	brne L370
X194:
	.dbline 807
; 		 {
	.dbline 809
; 	   	    //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	    UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 810
; 		    uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 811
; 		 }
	xjmp L371
L370:
	.dbline 813
; 	   
; 	     else if (uart_byte1 == 1)
	lds R24,_uart_byte1
	cpi R24,1
	breq X203
	xjmp L372
X203:
X195:
	.dbline 814
; 		 {
	.dbline 815
; 	   	    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L374
X196:
	.dbline 816
; 		  	   UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L375
L374:
	.dbline 818
; 		    else
; 		  	   UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L375:
	.dbline 825
; 		  
; 		    //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		    //		;
; 		  
; 		    //wait_ms(15);
; 		    //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	        uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 826
; 		    data_available1 = NO;
	sts _data_available1,R2
	.dbline 828
; 		  
; 		    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L376
X197:
	.dbline 829
; 			{
	.dbline 830
; 		  	   sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 831
; 		  	   if (sdi_check_counter == 10)
	cpi R24,10
	brne L378
X198:
	.dbline 832
; 			   {
	.dbline 833
; 			      sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 834
; 				  if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L380
X199:
	.dbline 835
; 				     audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L381
L380:
	.dbline 837
; 				  else
; 				  {
	.dbline 838
; 				     if (aes75_enabled)
	lds R2,_aes75_enabled
	tst R2
	breq L382
X200:
	.dbline 839
; 					    audio_source_max = AES75;
	ldi R24,1
	sts _audio_source_max,R24
	xjmp L383
L382:
	.dbline 841
; 					 else
; 						audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L383:
	.dbline 842
; 				  }
L381:
	.dbline 843
; 				  uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 844
; 				  sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 845
; 				  if (source > audio_source_max)
	lds R2,_audio_source_max
	clr R3
	lds R4,_source
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L384
X201:
	.dbline 846
; 				     source = audio_source_max;
	sts _source,R2
L384:
	.dbline 847
; 			   }	
L378:
	.dbline 848
; 		  	}
L376:
	.dbline 849
; 		 }
L372:
L371:
	.dbline 850
; 	  }
L369:
	.dbline 851
;    }
L366:
	.dbline -2
L365:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_receive _UART1_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART1_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 855
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 860
;    unsigned char i;
;    unsigned char dummy;
;  
;    /* wait for data to be recieved */
;    if ((UCSR1A & 0x80) != 0) 	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L387
X204:
	.dbline 861
;    {
	.dbline 863
;       /* get and return received data from buffer */
; 	  if ((UCSR1A & 0x1C) == 0)  //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L389
X205:
	.dbline 864
; 	  {
	.dbline 865
; 	     i = UDR1;
	lds R10,156
	.dbline 866
; 		 uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 868
; 		 //SIEMENS8_lcd_display(com_good);
; 		 com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 869
; 	  }
	xjmp L390
L389:
	.dbline 871
; 	  else
; 	  {
	.dbline 872
; 	     dummy = UDR1;
	lds R12,156
	.dbline 874
; 		 //SIEMENS8_lcd_display(error);
; 		 UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 875
; 	  }
L390:
	.dbline 876
;    }
L387:
	.dbline 877
;    	return i;
	mov R16,R10
	.dbline -2
L386:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 881
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 882
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L392
X206:
	.dbline 882
	.dbline 883
; 	UDR1 = data;
	sts 156,R16
	.dbline 885
; 	//uart_tx_data1++;
; 	}
L392:
	.dbline -2
L391:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 889
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 890
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 891
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 892
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L394:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	.dbline -1
	.dbline 896
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 897
;    if ((data_available1 == NO) && (sdi_check == 0))
	lds R2,_data_available1
	tst R2
	brne L396
X207:
	lds R2,_sdi_check
	tst R2
	brne L396
X208:
	.dbline 898
;    {
	.dbline 899
;       if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X256
	xjmp L397
X256:
X209:
	.dbline 900
; 	  {
	.dbline 901
;  	     data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 902
; 	     uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 904
; 
;    	     if ((data1 & 0xE0) != 0)
	mov R24,R16
	andi R24,224
	brne X257
	xjmp L397
X257:
X210:
	.dbline 905
; 		 {
	.dbline 906
; 		    sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 907
;  		    audio_source_max = SDI34;
	ldi R24,5
	sts _audio_source_max,R24
	.dbline 908
; 		    sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 909
; 		 }
	.dbline 910
; 	  }
	.dbline 911
;    }
	xjmp L397
L396:
	.dbline 913
;  
;    else if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X258
	xjmp L402
X258:
X211:
	.dbline 914
;    {
	.dbline 915
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 916
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 918
; 	  
; 	  if ((data1 & BIT6) == 0)
	sbrc R16,6
	rjmp L404
X212:
	.dbline 919
; 	  {
	.dbline 920
; 	     if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L406
X213:
	.dbline 921
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L406:
	.dbline 922
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 923
; 	  }
	xjmp L405
L404:
	.dbline 925
; 	  else
; 	  {
	.dbline 926
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L408
X214:
	.dbline 927
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L408:
	.dbline 928
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 929
; 	  }
L405:
	.dbline 931
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0)
	sbrc R16,1
	rjmp L410
X215:
	.dbline 932
; 	  {
	.dbline 933
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L412
X216:
	.dbline 934
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L412:
	.dbline 935
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 936
; 	  }
	xjmp L411
L410:
	.dbline 938
; 	  else
; 	  {
	.dbline 939
; 	     if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L414
X217:
	.dbline 940
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L414:
	.dbline 941
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 942
; 	  }
L411:
	.dbline 944
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0)
	sbrc R16,0
	rjmp L416
X218:
	.dbline 945
; 	  {
	.dbline 946
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L418
X219:
	.dbline 947
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L418:
	.dbline 948
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 949
; 	  }
	xjmp L403
L416:
	.dbline 951
; 	  else
; 	  {
	.dbline 952
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L420
X220:
	.dbline 953
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L420:
	.dbline 954
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 955
; 	  }
	.dbline 956
;    }
	xjmp L403
L402:
	.dbline 959
; 
;    else
;    {
	.dbline 960
;       sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 961
; 	  if (sdi_check != 0)
	lds R2,_sdi_check
	tst R2
	brne X259
	xjmp L422
X259:
X221:
	.dbline 962
; 	  {
	.dbline 964
;         
; 	     if ((mode == DOLBY_MODE) && (source == ASSIGNS))
	lds R24,_mode
	cpi R24,1
	breq X260
	xjmp L424
X260:
X222:
	lds R2,_source
	tst R2
	breq X261
	xjmp L424
X261:
X223:
	.dbline 965
; 		 {
	.dbline 966
; 	   	    if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L426
X224:
	lds R24,_assign_input
	cpi R24,49
	brne L426
X225:
	.dbline 967
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L426:
	.dbline 968
; 	        else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L428
X226:
	lds R24,_assign_input
	cpi R24,50
	brne L428
X227:
	.dbline 969
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L428:
	.dbline 970
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L430
X228:
	lds R24,_assign_input
	cpi R24,51
	brne L430
X229:
	.dbline 971
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L430:
	.dbline 972
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L432
X230:
	lds R24,_assign_input
	cpi R24,52
	brne L432
X231:
	.dbline 973
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L432:
	.dbline 975
; 	   
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L434
X232:
	lds R24,_assign_input
	cpi R24,49
	brne L434
X233:
	.dbline 976
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L434:
	.dbline 977
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L436
X234:
	lds R24,_assign_input
	cpi R24,50
	brne L436
X235:
	.dbline 978
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L436:
	.dbline 979
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L438
X236:
	lds R24,_assign_input
	cpi R24,51
	brne L438
X237:
	.dbline 980
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L438:
	.dbline 981
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	breq X262
	xjmp L423
X262:
X238:
	lds R24,_assign_input
	cpi R24,52
	breq X263
	xjmp L423
X263:
X239:
	.dbline 982
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 983
; 		 }
	xjmp L423
L424:
	.dbline 986
; 		  
; 	     else
; 		 {
	.dbline 987
; 	   	    if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L442
X240:
	lds R24,_input_number
	cpi R24,49
	brne L442
X241:
	.dbline 988
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L442:
	.dbline 989
; 	        else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L444
X242:
	lds R24,_input_number
	cpi R24,50
	brne L444
X243:
	.dbline 991
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L444:
	.dbline 992
; 	   	    else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L446
X244:
	lds R24,_input_number
	cpi R24,51
	brne L446
X245:
	.dbline 994
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L446:
	.dbline 995
; 	   	    else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L448
X246:
	lds R24,_input_number
	cpi R24,52
	brne L448
X247:
	.dbline 997
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L448:
	.dbline 999
; 	   
; 	   	    else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L450
X248:
	lds R24,_input_number
	cpi R24,49
	brne L450
X249:
	.dbline 1000
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L450:
	.dbline 1001
; 	   	    else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L452
X250:
	lds R24,_input_number
	cpi R24,50
	brne L452
X251:
	.dbline 1003
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L452:
	.dbline 1004
; 	   	    else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L454
X252:
	lds R24,_input_number
	cpi R24,51
	brne L454
X253:
	.dbline 1006
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L454:
	.dbline 1007
; 	   	    else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L423
X254:
	lds R24,_input_number
	cpi R24,52
	brne L423
X255:
	.dbline 1009
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 1010
; 		 }
	.dbline 1011
; 	  }
	xjmp L423
L422:
	.dbline 1013
;  	  else
; 	     sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L423:
	.dbline 1014
;    }
L403:
L397:
	.dbline -2
L395:
	.dbline 0 ; func end
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1018
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1019
;    if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L459
X264:
	.dbline 1020
;       com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L460
L459:
	.dbline 1022
;    else
;    {
	.dbline 1023
;       com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1024
; 	  data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1026
; 	  //SIEMENS8_lcd_display(no_com0);
;    }
L460:
	.dbline -2
L458:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128UART.c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_rx_buffer0::
	.blkb 65
	.dbsym e uart_rx_buffer0 _uart_rx_buffer0 A[65:65]c
; } 
