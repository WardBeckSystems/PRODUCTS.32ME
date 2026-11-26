	.module UARTAt128.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 64
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_received0 _uart_received0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_data_available0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e data_available0 _data_available0 c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received_dollar::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e uart_received_dollar _uart_received_dollar c
_debugPairSelect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbsym e debugPairSelect _debugPairSelect c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 12
; #include "UARTAt128.h"
; 
; unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
; unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
; unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
; unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
; unsigned char debugPairSelect = 0;
; extern unsigned char thirtyTwoMEAudioStatus;
; 
; void uart0_init(void)
; {
	.dbline 13
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 14
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 15
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 16
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 17
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 19
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 21
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 22
;  PORTF &= ~0x04; //set U16 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 45
;  
; }
; /* nov 20 plo
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
;   uart_rx_data0 = UDR0;
;   WDR();
;   
;   uart_new_data_sorted0++;
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
;  	   uart_rx_index0 = 0;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
;  	else{
;  	   uart_rx_index0++;
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
; 	   }
; 
; }*/
; 
; void UART0_disable(void)
; {
	.dbline 46
;  UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 50
; }
; 
; void UART0_enable(void)
; {
	.dbline 51
;  UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 61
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
	.dbline 62
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 63
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 64
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 65
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 66
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 67
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 78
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
	.dbline 79
;    if (communication_refresh == YES)
	lds R24,_communication_refresh
	cpi R24,1
	breq X12
	xjmp L6
X12:
X0:
	.dbline 80
;    {
	.dbline 81
;       communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 82
; 	  data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 83
; 	  if (communication_mode == VOLUME_SCREEN)
	lds R24,_communication_mode
	cpi R24,10
	brne L8
X1:
	.dbline 84
; 	  {
	.dbline 85
; 	     uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 86
; 	  }	   
	xjmp L9
L8:
	.dbline 87
; 	  else if (communication_mode == INFORMATION_SCREEN)
	lds R2,_communication_mode
	tst R2
	brne L10
X2:
	.dbline 88
; 	  {
	.dbline 89
; 	     switch (display)
	lds R16,_display
	clr R17
	cpi R16,0
	cpc R16,R17
	breq L15
X3:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L16
X4:
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L12
X5:
L18:
	cpi R16,11
	ldi R30,0
	cpc R17,R30
	breq L17
X6:
	xjmp L12
L15:
	.dbline 92
; 		 {
;             case CONFIGURATION:
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 93
; 		    break;
	xjmp L11
L16:
	.dbline 95
;  		    case DIALNORM:
; 		       command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 96
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 97
; 		    break; 		
	xjmp L11
L17:
	.dbline 99
;  		    case MIXLEVEL:
;  		       command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 100
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 101
; 		    break; 
	xjmp L11
L12:
	.dbline 103
;  		    default: 	   
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 104
; 		 }
	.dbline 105
; 	  }
	xjmp L11
L10:
	.dbline 106
; 	  else if (communication_mode == SOURCE_SCREEN)
	lds R24,_communication_mode
	cpi R24,1
	brne L19
X7:
	.dbline 107
; 	  {
	.dbline 108
; 	     uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 109
;       }
	xjmp L20
L19:
	.dbline 110
; 	  else if (communication_mode == FAVOURITE_SCREEN)
	lds R24,_communication_mode
	cpi R24,255
	brne L21
X8:
	.dbline 111
; 	  {
	.dbline 112
; 	     uart_byte0_next = FAVOURITE_COM;
	ldi R24,2
	sts _uart_byte0_next,R24
	.dbline 113
; 	  }
	xjmp L22
L21:
	.dbline 114
; 	  else if (communication_mode == LEFT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,11
	brne L23
X9:
	.dbline 115
; 	  {
	.dbline 116
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 117
; 	  }
	xjmp L24
L23:
	.dbline 118
; 	  else if (communication_mode == RIGHT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,12
	brne L25
X10:
	.dbline 119
; 	  {
	.dbline 120
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 121
; 	  }
	xjmp L26
L25:
	.dbline 122
; 	  else if (communication_mode == SETUP_SCREEN)
	lds R24,_communication_mode
	cpi R24,101
	brne L27
X11:
	.dbline 123
; 	  {
	.dbline 124
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 125
; 	  }
	xjmp L28
L27:
	.dbline 127
; 	  else
; 	  {
	.dbline 128
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 129
; 	  }
L28:
L26:
L24:
L22:
L20:
L11:
L9:
	.dbline 130
;    }
L6:
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
;           temp -> R20
	.even
_UART0_transmit_counter::
	xcall push_xgsetF000
	sbiw R28,1
	.dbline -1
	.dbline 134
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 135
;    unsigned char temp =0;
	clr R20
	.dbline 137
;  
;    if (data_available0 == YES)
	lds R24,_data_available0
	cpi R24,1
	breq X94
	xjmp L30
X94:
X13:
	.dbline 138
;    {
	.dbline 139
;       if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L32
X14:
	.dbline 140
; 	     transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L33
L32:
	.dbline 142
; 	  else
; 	  {
	.dbline 143
; 	     transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 145
; 	     //uart_received0 = 0;		   //reset uart received flag
; 	     switch(uart_byte0)
	lds R22,_uart_byte0
	clr R23
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L37
X15:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brge X95
	xjmp L34
X95:
X16:
L171:
	cpi R22,5
	ldi R30,0
	cpc R23,R30
	brne X96
	xjmp L64
X96:
X17:
	xjmp L34
L37:
	.dbline 148
; 		 {
; 	   	    case VOLUME_COM:		  	// F command transmission
; 			   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L38
X18:
	.dbline 149
; 			   {
	.dbline 150
; 			      volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 151
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 152
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 153
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 154
; 			   }
	xjmp L35
L38:
	.dbline 155
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L40
X19:
	.dbline 156
; 			   {
	.dbline 157
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 158
; 			   }
	xjmp L35
L40:
	.dbline 159
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L42
X20:
	.dbline 160
; 			   {
	.dbline 169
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
	std y+0,R2
	lds R18,_thirtyTwoSelect
	lds R19,_thirtyTwoSelect+1
	ldi R16,7
	ldi R17,0
	xcall _RENCAppendStatusBit
	sts _pairSelect,R16
	.dbline 170
; 		  	      debugPairSelect = pairSelect; // plo plo plo debug purposes
	mov R2,R16
	sts _debugPairSelect,R2
	.dbline 171
; 				  UART0_transmit(pairSelect);
	xcall _UART0_transmit
	.dbline 173
; //Ali-Add End
; 			   }
	xjmp L35
L42:
	.dbline 174
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L44
X21:
	.dbline 175
; 			   {
	.dbline 176
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L49
X22:
	lds R24,_mute
	cpi R24,1
	breq L49
X23:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L46
X24:
	lds R24,_mode
	cpi R24,2
	brne L46
X25:
L49:
	.dbline 177
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L35
L46:
	.dbline 179
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 180
; 			   }
	xjmp L35
L44:
	.dbline 181
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L50
X26:
	.dbline 182
; 			   {
	.dbline 183
; 			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L55
X27:
	lds R24,_mute
	cpi R24,1
	breq L55
X28:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L52
X29:
	lds R24,_mode
	cpi R24,2
	brne L52
X30:
L55:
	.dbline 184
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L35
L52:
	.dbline 186
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 187
; 			   }
	xjmp L35
L50:
	.dbline 188
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L56
X31:
	.dbline 189
; 			   {
	.dbline 190
; 			      UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 191
; 			   }
	xjmp L35
L56:
	.dbline 192
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L58
X32:
	.dbline 193
; 			   {
	.dbline 198
; //Ali-Rem		  UART0_transmit(source);
; 			      
; // PLO REM		  UART0_transmit(SDI12); //Ali-Add
; 				  
; 				  thirtyTwoMEAudioStatus = 0x05; // testing purposes.
	ldi R24,5
	sts _thirtyTwoMEAudioStatus,R24
	.dbline 199
; 				  UART0_transmit(thirtyTwoMEAudioStatus);
	mov R16,R24
	xcall _UART0_transmit
	.dbline 201
; 			
; 			   }
	xjmp L35
L58:
	.dbline 202
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L60
X33:
	.dbline 203
; 			   {
	.dbline 204
; 			      UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 205
; 			   }
	xjmp L35
L60:
	.dbline 206
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L62
X34:
	.dbline 207
; 			   {
	.dbline 208
; 			      UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 209
; 			   }
	xjmp L35
L62:
	.dbline 211
; 			   else
; 			   {
	.dbline 212
; 			      uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 213
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 214
; 			   }
	.dbline 215
; 			break;
	xjmp L35
L64:
	.dbline 217
; 		    case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L65
X35:
	.dbline 218
; 			   {
	.dbline 219
; 			      UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 220
; 			   }
	xjmp L35
L65:
	.dbline 221
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L67
X36:
	.dbline 222
; 			   {
	.dbline 223
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 224
; 			   }
	xjmp L35
L67:
	.dbline 225
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L69
X37:
	.dbline 226
; 			   {
	.dbline 227
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 228
; 			   }
	xjmp L35
L69:
	.dbline 229
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L71
X38:
	.dbline 230
; 			   {
	.dbline 231
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 232
; 			   }
	xjmp L35
L71:
	.dbline 233
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L73
X39:
	.dbline 234
; 			   {
	.dbline 235
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 236
; 			   }
	xjmp L35
L73:
	.dbline 237
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L75
X40:
	.dbline 238
; 			   {
	.dbline 239
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 240
; 			   }
	xjmp L35
L75:
	.dbline 241
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L77
X41:
	.dbline 242
; 			   {
	.dbline 243
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 244
; 			   }
	xjmp L35
L77:
	.dbline 245
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L79
X42:
	.dbline 246
; 			   {
	.dbline 247
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 248
; 			   }
	xjmp L35
L79:
	.dbline 249
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L81
X43:
	.dbline 250
; 			   {
	.dbline 251
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 252
; 			   }
	xjmp L35
L81:
	.dbline 253
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L83
X44:
	.dbline 254
; 			   {
	.dbline 255
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 256
; 			   }
	xjmp L35
L83:
	.dbline 257
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L85
X45:
	.dbline 258
; 			   {
	.dbline 259
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 260
; 			   }
	xjmp L35
L85:
	.dbline 261
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L87
X46:
	.dbline 262
; 			   {
	.dbline 263
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 264
; 			   }
	xjmp L35
L87:
	.dbline 265
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L89
X47:
	.dbline 266
; 			   {
	.dbline 267
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 268
; 			   }
	xjmp L35
L89:
	.dbline 269
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L91
X48:
	.dbline 270
; 			   {
	.dbline 271
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 272
; 			   }
	xjmp L35
L91:
	.dbline 273
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L93
X49:
	.dbline 274
; 			   {
	.dbline 275
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 276
; 			   }
	xjmp L35
L93:
	.dbline 277
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L95
X50:
	.dbline 278
; 			   {
	.dbline 279
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 280
; 			   }
	xjmp L35
L95:
	.dbline 281
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L97
X51:
	.dbline 282
; 			   {
	.dbline 283
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 284
; 			   }
	xjmp L35
L97:
	.dbline 285
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L99
X52:
	.dbline 286
; 			   {
	.dbline 287
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 288
; 			   }
	xjmp L35
L99:
	.dbline 289
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L101
X53:
	.dbline 290
; 			   {
	.dbline 291
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 292
; 			   }
	xjmp L35
L101:
	.dbline 293
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L103
X54:
	.dbline 294
; 			   {
	.dbline 295
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 296
; 			   }
	xjmp L35
L103:
	.dbline 297
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L105
X55:
	.dbline 298
; 			   {
	.dbline 299
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 300
; 			   }
	xjmp L35
L105:
	.dbline 301
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L107
X56:
	.dbline 302
; 			   {
	.dbline 303
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 304
; 			   }
	xjmp L35
L107:
	.dbline 305
; 			   else if (uart_tx_data0 == 22)
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L109
X57:
	.dbline 306
; 			   {
	.dbline 307
; 			   	  UART0_transmit(monitor_mode_output);
	lds R16,_monitor_mode_output
	xcall _UART0_transmit
	.dbline 308
; 			   }
	xjmp L35
L109:
	.dbline 309
; 			   else if (uart_tx_data0 == 23)
	lds R24,_uart_tx_data0
	cpi R24,23
	brne L111
X58:
	.dbline 310
; 			   {
	.dbline 311
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 312
; 			   }
	xjmp L35
L111:
	.dbline 314
; 			   else
; 			   {
	.dbline 315
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 316
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 317
; 			   }
	.dbline 318
; 			break;
	xjmp L35
L34:
	.dbline 321
; 		    default:			 // GENERAL COM
; 		   	   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L113
X59:
	.dbline 322
; 			   {
	.dbline 323
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 324
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 325
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 326
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 327
; 			   }
	xjmp L114
L113:
	.dbline 328
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L115
X60:
	.dbline 329
; 			   {
	.dbline 330
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 331
; 			   }
	xjmp L116
L115:
	.dbline 332
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L117
X61:
	.dbline 333
; 			   {
	.dbline 334
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 335
; 			   }
	xjmp L118
L117:
	.dbline 336
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L119
X62:
	.dbline 337
; 			   {
	.dbline 338
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 339
; 			   }
	xjmp L120
L119:
	.dbline 340
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L121
X63:
	.dbline 341
; 			   {
	.dbline 342
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 343
; 			   }
	xjmp L122
L121:
	.dbline 344
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L123
X64:
	.dbline 345
; 			   {
	.dbline 346
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 347
; 			   }
	xjmp L124
L123:
	.dbline 348
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L125
X65:
	.dbline 349
; 			   {
	.dbline 351
; //Ali-Rem			   	  UART0_transmit(source);
; 			   	  UART0_transmit(SDI12); //Ali-Add
	ldi R16,4
	xcall _UART0_transmit
	.dbline 352
; 			   }
	xjmp L126
L125:
	.dbline 353
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L127
X66:
	.dbline 354
; 			   {
	.dbline 355
; 			   	  UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 356
; 			   }
	xjmp L128
L127:
	.dbline 357
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L129
X67:
	.dbline 358
; 			   {
	.dbline 359
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 360
; 			   }
	xjmp L130
L129:
	.dbline 361
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L131
X68:
	.dbline 362
; 			   {
	.dbline 363
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L136
X69:
	lds R24,_mute
	cpi R24,1
	breq L136
X70:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L133
X71:
	lds R24,_mode
	cpi R24,2
	brne L133
X72:
L136:
	.dbline 364
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L132
L133:
	.dbline 366
; 				  else
; 				  	 UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 367
; 			   }
	xjmp L132
L131:
	.dbline 368
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L137
X73:
	.dbline 369
; 			   {
	.dbline 370
; 			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L142
X74:
	lds R24,_mute
	cpi R24,1
	breq L142
X75:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L139
X76:
	lds R24,_mode
	cpi R24,2
	brne L139
X77:
L142:
	.dbline 371
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L138
L139:
	.dbline 373
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 374
; 			   }
	xjmp L138
L137:
	.dbline 375
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L143
X78:
	.dbline 376
; 			   {
	.dbline 377
; 			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
	lds R24,_ramp_volume_level
	cpi R24,1
	breq L148
X79:
	lds R24,_mute
	cpi R24,1
	breq L148
X80:
	ldi R24,1
	lds R2,_format
	cp R24,R2
	brsh L145
X81:
	lds R24,_mode
	cpi R24,2
	brne L145
X82:
L148:
	.dbline 378
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L144
L145:
	.dbline 380
; 				  else
; 				     UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 381
; 			   }
	xjmp L144
L143:
	.dbline 382
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L149
X83:
	.dbline 383
; 			   {
	.dbline 384
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 385
; 			   }
	xjmp L150
L149:
	.dbline 386
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L151
X84:
	.dbline 387
; 			   {
	.dbline 388
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 389
; 			   }
	xjmp L152
L151:
	.dbline 390
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L153
X85:
	.dbline 391
; 			   {
	.dbline 392
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 393
; 			   }
	xjmp L154
L153:
	.dbline 394
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L155
X86:
	.dbline 395
; 			   {
	.dbline 396
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 397
; 			   }
	xjmp L156
L155:
	.dbline 398
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L157
X87:
	.dbline 399
; 			   {
	.dbline 400
; 			   	  if (mode == DOLBY_MODE)
	lds R24,_mode
	cpi R24,1
	brne L159
X88:
	.dbline 401
; 				  {
	.dbline 402
; 				     temp = multi & BIT7;
	lds R20,_multi
	andi R20,128
	.dbline 403
; 					 temp = temp | NO1;
	ori R20,49
	.dbline 404
; 					 UART0_transmit(temp);
	mov R16,R20
	xcall _UART0_transmit
	.dbline 405
; 				  }
	xjmp L158
L159:
	.dbline 407
; 				  else
; 				     UART0_transmit(multi);	  // prologic is only used in PCM audio inputs
	lds R16,_multi
	xcall _UART0_transmit
	.dbline 408
; 				  }
	xjmp L158
L157:
	.dbline 409
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L161
X89:
	.dbline 410
; 			   {
	.dbline 411
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 412
; 			   }
	xjmp L162
L161:
	.dbline 413
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L163
X90:
	.dbline 414
; 			   {
	.dbline 415
; 			   	  UART0_transmit(mode_select);	
	lds R16,_mode_select
	xcall _UART0_transmit
	.dbline 416
; 			   }
	xjmp L164
L163:
	.dbline 417
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L165
X91:
	.dbline 418
; 			   {
	.dbline 419
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 420
; 			   }
	xjmp L166
L165:
	.dbline 421
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L167
X92:
	.dbline 422
; 			   {
	.dbline 423
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 424
; 			   }
	xjmp L168
L167:
	.dbline 425
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L169
X93:
	.dbline 426
; 			   {
	.dbline 427
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 428
; 			   }
	xjmp L170
L169:
	.dbline 430
; 			   else
; 			   {
	.dbline 431
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 432
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 433
; 			   }
L170:
L168:
L166:
L164:
L162:
L158:
L156:
L154:
L152:
L150:
L144:
L138:
L132:
L130:
L128:
L126:
L124:
L122:
L120:
L118:
L116:
L114:
	.dbline 434
; 		 }
L35:
	.dbline 435
; 	  }
L33:
	.dbline 436
;    }
L30:
	.dbline -2
L29:
	.dbline 0 ; func end
	adiw R28,1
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
	.dbline 440
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 445
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L173
X97:
	.dbline 445
	.dbline 447
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L175
X98:
	.dbline 447
	.dbline 448
; 		   i = UDR0;
	in R10,0xc
	.dbline 449
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 450
; 		   }
	xjmp L176
L175:
	.dbline 451
; 		else{
	.dbline 452
; 			dummy = UDR0;
	in R12,0xc
	.dbline 454
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 455
; 			}
L176:
	.dbline 456
; 	}
L173:
	.dbline 457
;  return i;
	mov R16,R10
	.dbline -2
L172:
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
	.dbline 461
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 462
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L178
X99:
	.dbline 462
	.dbline 463
; 	UDR0 = data;
	out 0xc,R16
	.dbline 464
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 466
; 	//com_counter0 = 0;
; 	}
L178:
	.dbline -2
L177:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 470
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 471
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 472
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 473
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L180:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 477
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 478
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L182
X100:
	.dbline 478
	.dbline 479
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 480
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 481
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L184
X101:
	.dbline 481
	.dbline 482
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 483
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 484
; 	   }
	xjmp L185
L184:
	.dbline 485
;  	else{
	.dbline 486
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 487
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 488
; 	   }
L185:
	.dbline 489
; 	}
L182:
	.dbline -2
L181:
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
	.dbline 494
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 495
;    unsigned char index2=0;
	clr R10
	.dbline 496
;    unsigned char i = 0;
	clr R20
	.dbline 499
;    
;  
;    if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X176
	xjmp L187
X176:
X102:
	lds R2,_uart_sort_data0
	tst R2
	breq X177
	xjmp L187
X177:
X103:
	.dbline 500
;    {
	.dbline 501
;       com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 502
; 	  uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 503
; 	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	lds R2,_uart_received_POUND0
	tst R2
	brne L189
X104:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L189
X105:
	.dbline 504
; 	  {
	.dbline 506
; 	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		 uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 507
; 		 rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 508
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L191
X106:
	.dbline 509
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L188
L191:
	.dbline 511
; 		 else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 512
; 	  }
	xjmp L188
L189:
	.dbline 513
; 	  else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES))
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X178
	xjmp L193
X178:
X107:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X179
	xjmp L193
X179:
X108:
	.dbline 514
; 	  {
	.dbline 515
; 	     if (*(data_buffer + translate_index0) == DOLLAR)
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L195
X109:
	.dbline 516
; 		 {
	.dbline 518
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 519
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 520
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L197
X110:
	.dbline 521
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L188
L197:
	.dbline 523
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 524
; 		 }
	xjmp L188
L195:
	.dbline 526
; 		 else
; 		 {
	.dbline 527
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
	.dbline 528
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 529
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L199
X111:
	.dbline 530
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L188
L199:
	.dbline 532
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 533
; 		 }
	.dbline 534
;       }
	xjmp L188
L193:
	.dbline 537
; 	
; 	  else
; 	  {
	.dbline 538
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L201
X112:
	.dbline 539
; 	   	    translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L188
L201:
	.dbline 541
; 		 else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 542
; 	  }
	.dbline 543
;    }
	xjmp L188
L187:
	.dbline 545
;    else
;    {
	.dbline 546
;       if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X180
	xjmp L203
X180:
X113:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X181
	xjmp L203
X181:
X114:
	.dbline 547
; 	  {
	.dbline 548
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 549
; 	   	 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 550
; 	   	 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 551
; 	   	 if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT))
	lds R24,_rx_buffer
	cpi R24,65
	breq X182
	xjmp L205
X182:
X115:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X183
	xjmp L205
X183:
X116:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X184
	xjmp L205
X184:
X117:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X185
	xjmp L205
X185:
X118:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X186
	xjmp L205
X186:
X119:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X187
	xjmp L205
X187:
X120:
	.dbline 552
; 		 {  
	.dbline 553
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 554
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 555
; 			dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 556
; 			mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 557
; 			frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 558
; 			data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 559
; 			mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 560
; 			if (rx_buffer[13] == chX)
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X188
	xjmp L219
X188:
X121:
	.dbline 561
; 			{
	.dbline 562
; 			   extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 563
; 			   if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L223
X122:
	.dbline 564
; 			      dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L223:
	.dbline 565
; 			   if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L226
X123:
	.dbline 566
; 			      dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L226:
	.dbline 567
;                if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L229
X124:
	.dbline 568
; 				  centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L229:
	.dbline 569
; 			   if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L232
X125:
	.dbline 570
; 				  surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L232:
	.dbline 571
; 			   if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L235
X126:
	.dbline 572
; 				  rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L235:
	.dbline 577
; 			   //if (extended_bitstream_request_rec == chF)
; 			   //	begingain1 = rx_buffer[15];
; 			   //if (extended_bitstream_request_rec == chG)
; 			   //	endgain1 = rx_buffer[15];
; 			   if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L238
X127:
	.dbline 578
; 			      roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L238:
	.dbline 579
; 			   if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L241
X128:
	.dbline 580
; 			      samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L241:
	.dbline 581
; 			   if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L244
X129:
	.dbline 582
; 				  bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L244:
	.dbline 583
; 			   if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L247
X130:
	.dbline 584
; 				  ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L247:
	.dbline 585
;                if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L250
X131:
	.dbline 586
; 			      ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L250:
	.dbline 587
; 			   if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L253
X132:
	.dbline 588
; 				  stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L253:
	.dbline 589
; 			   if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L256
X133:
	.dbline 590
; 				  lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L256:
	.dbline 591
; 			   if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L259
X134:
	.dbline 592
; 				  lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L259:
	.dbline 593
; 			   if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L262
X135:
	.dbline 594
; 				  dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L262:
	.dbline 595
; 			   if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L265
X136:
	.dbline 596
; 				  dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L265:
	.dbline 597
; 			   if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L268
X137:
	.dbline 598
; 				  adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L268:
	.dbline 599
; 			   if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L271
X138:
	.dbline 600
; 				  dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L271:
	.dbline 601
; 			   if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L274
X139:
	.dbline 602
; 				  compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L274:
	.dbline 603
; 			   if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L277
X140:
	.dbline 604
; 				  originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L277:
	.dbline 605
;                if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L280
X141:
	.dbline 606
; 				  copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L280:
	.dbline 607
; 			   if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L283
X142:
	.dbline 608
; 				  dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L283:
	.dbline 609
; 			   if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L286
X143:
	.dbline 610
; 				  bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L286:
	.dbline 611
; 			   if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L289
X144:
	.dbline 612
; 			   	  lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L289:
	.dbline 613
; 			   if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L292
X145:
	.dbline 614
; 				  surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L292:
	.dbline 615
; 			   if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L295
X146:
	.dbline 616
; 				  surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L295:
	.dbline 619
; 				 			
;             //refresh = YES;
; 			}
L219:
	.dbline 620
; 			if (mode_select1 != mode)
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L298
X147:
	.dbline 621
; 			{
	.dbline 622
; 			   uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 623
; 			}
L298:
	.dbline 624
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L300
X148:
	.dbline 625
; 			{
	.dbline 626
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 627
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 628
; 		    }
L300:
	.dbline 629
; 			if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm))
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L302
X149:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L302
X150:
	.dbline 630
; 			{ // command3 is the program number
	.dbline 631
; 			   dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 632
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 633
; 			}
L302:
	.dbline 634
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L305
X151:
	.dbline 635
; 			{
	.dbline 636
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 637
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 638
; 			}
L305:
	.dbline 639
; 			if (mixlevel1 != mixlevel)
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L307
X152:
	.dbline 640
; 			{
	.dbline 641
; 			   mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 642
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 643
; 			}
L307:
	.dbline 644
; 			if (frame_rate1 != frame_rate)
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L309
X153:
	.dbline 645
; 			{
	.dbline 646
; 			   frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 647
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 648
; 			}
L309:
	.dbline 649
; 			if (data_rate1 != data_rate)
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L311
X154:
	.dbline 650
; 			{
	.dbline 651
; 			   data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 652
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 653
; 			}
L311:
	.dbline 654
; 			if (dolbybitstream1 != dolbybitstream)
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L313
X155:
	.dbline 655
; 			{
	.dbline 656
; 			   dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 657
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 658
; 			}
L313:
	.dbline 659
;    		    if (dolbysurround1 != dolbysurround)
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L315
X156:
	.dbline 660
; 			{
	.dbline 661
; 			   dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 662
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 663
; 			}
L315:
	.dbline 664
; 			if (centermix1 != centermix)
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L317
X157:
	.dbline 665
; 			{
	.dbline 666
; 			   centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 667
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 668
; 			}
L317:
	.dbline 669
; 			if (surroundmix1 != surroundmix)
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L319
X158:
	.dbline 670
; 			{
	.dbline 671
; 			   surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 672
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 673
; 		    }
L319:
	.dbline 674
; 			if (rfovermodulation1 != rfovermodulation)
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L321
X159:
	.dbline 675
; 			{
	.dbline 676
; 			   rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 677
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 678
; 			}
L321:
	.dbline 679
; 			if (begingain1 != begingain)
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L323
X160:
	.dbline 680
; 			{
	.dbline 681
; 			   begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 682
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 683
; 		    }
L323:
	.dbline 684
; 			if (endgain1 != endgain)
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L325
X161:
	.dbline 685
; 			{
	.dbline 686
; 			   endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 687
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 688
; 			}
L325:
	.dbline 689
; 			if (roomtype1 != roomtype)
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L327
X162:
	.dbline 690
; 			{
	.dbline 691
; 			   roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 692
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 693
; 			}
L327:
	.dbline 694
;             if (samplerate1 != samplerate)
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L329
X163:
	.dbline 695
; 			{
	.dbline 696
; 			   samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 697
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 698
; 			}
L329:
	.dbline 700
; 			  
; 			if (bitdepth1 != bitdepth)
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L331
X164:
	.dbline 701
; 			{
	.dbline 702
; 			   bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 703
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 704
; 			}	 	
L331:
	.dbline 706
; 			  
; 			if (copyright1 != copyright)
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L333
X165:
	.dbline 707
; 			{
	.dbline 708
; 			   copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 709
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 710
; 			}
L333:
	.dbline 712
; 				
; 			if (originalbitstream1 != originalbitstream)
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L338
X166:
	.dbline 713
; 			{
	.dbline 714
; 			   originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 715
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 716
; 			}
	xjmp L338
L337:
	.dbline 719
; 				 	 			 
; 			while (i < RX_BUFFER)
; 			{
	.dbline 720
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 721
; 			   i++;
	inc R20
	.dbline 722
; 		    }
L338:
	.dbline 718
	cpi R20,19
	brlo L337
X167:
	.dbline 723
; 		 }
	xjmp L204
L205:
	.dbline 725
; 	   
; 	     else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI))
	lds R24,_rx_buffer
	cpi R24,65
	breq X189
	xjmp L340
X189:
X168:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L340
X169:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L340
X170:
	.dbline 726
; 		 {  
	.dbline 727
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 728
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 729
; 			reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 730
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L347
X171:
	.dbline 731
; 			{
	.dbline 732
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 733
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 734
; 			}
L347:
	.dbline 735
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L352
X172:
	.dbline 736
; 			{
	.dbline 737
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 738
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 739
; 			}
	xjmp L352
L351:
	.dbline 742
; 			  
; 			while (i < RX_BUFFER)
; 			{
	.dbline 743
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 744
; 			   i++;
	inc R20
	.dbline 745
; 		    }
L352:
	.dbline 741
	cpi R20,19
	brlo L351
X173:
	.dbline 746
; 		 }
	xjmp L204
L340:
	.dbline 767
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
	.dbline 768
; 		    uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 769
; 	   		uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 770
; 	   		uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 771
; 			rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L355
L354:
	.dbline 773
; 	    	while (i < RX_BUFFER)
; 			{
	.dbline 774
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 775
; 			   i++;
	inc R20
	.dbline 776
; 			}
L355:
	.dbline 772
	cpi R20,19
	brlo L354
X174:
	.dbline 777
; 		 }
	.dbline 778
; 	  }
	xjmp L204
L203:
	.dbline 780
; 		
; 	  else if (uart_received_POUND0 != YES)
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L357
X175:
	.dbline 781
; 	  {
	.dbline 782
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 783
; 	     uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 784
; 	     uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 785
; 	     rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 786
; 	  }
L357:
L204:
	.dbline 787
;    }
L188:
	.dbline -2
L186:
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
	.dbline 791
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 792
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L360
X190:
	.dbline 793
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L361
L360:
	.dbline 794
; 	else{
	.dbline 795
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 796
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 799
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 800
; 	   }
L361:
	.dbline -2
L359:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 805
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 806
;    if (data_available1 == YES)
	lds R24,_data_available1
	cpi R24,1
	breq X201
	xjmp L363
X201:
X191:
	.dbline 807
;    {
	.dbline 808
;       if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L365
X192:
	.dbline 809
; 	     transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L366
L365:
	.dbline 811
; 	  else
; 	  {
	.dbline 812
; 	     transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 813
; 	     com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 814
; 	     if (uart_byte1 == 0)
	lds R2,_uart_byte1
	tst R2
	brne L367
X193:
	.dbline 815
; 		 {
	.dbline 817
; 	   	    //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	    UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 818
; 		    uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 819
; 		 }
	xjmp L368
L367:
	.dbline 821
; 	   
; 	     else if (uart_byte1 == 1)
	lds R24,_uart_byte1
	cpi R24,1
	breq X202
	xjmp L369
X202:
X194:
	.dbline 822
; 		 {
	.dbline 823
; 	   	    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L371
X195:
	.dbline 824
; 		  	   UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L372
L371:
	.dbline 826
; 		    else
; 		  	   UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L372:
	.dbline 833
; 		  
; 		    //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		    //		;
; 		  
; 		    //wait_ms(15);
; 		    //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	        uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 834
; 		    data_available1 = NO;
	sts _data_available1,R2
	.dbline 836
; 		  
; 		    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L373
X196:
	.dbline 837
; 			{
	.dbline 838
; 		  	   sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 839
; 		  	   if (sdi_check_counter == 10)
	cpi R24,10
	brne L375
X197:
	.dbline 840
; 			   {
	.dbline 841
; 			      sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 842
; 				  if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L377
X198:
	.dbline 843
; 				     audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L378
L377:
	.dbline 845
; 				  else
; 				  {
	.dbline 846
; 				     if (aes75_enabled)
	lds R2,_aes75_enabled
	tst R2
	breq L379
X199:
	.dbline 847
; 					    audio_source_max = AES75;
	ldi R24,1
	sts _audio_source_max,R24
	xjmp L380
L379:
	.dbline 849
; 					 else
; 						audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L380:
	.dbline 850
; 				  }
L378:
	.dbline 851
; 				  uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 852
; 				  sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 853
; 				  if (source > audio_source_max)
	lds R2,_audio_source_max
	clr R3
	lds R4,_source
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L381
X200:
	.dbline 854
; 				     source = audio_source_max;
	sts _source,R2
L381:
	.dbline 855
; 			   }	
L375:
	.dbline 856
; 		  	}
L373:
	.dbline 857
; 		 }
L369:
L368:
	.dbline 858
; 	  }
L366:
	.dbline 859
;    }
L363:
	.dbline -2
L362:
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
	.dbline 863
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 868
;    unsigned char i;
;    unsigned char dummy;
;  
;    /* wait for data to be recieved */
;    if ((UCSR1A & 0x80) != 0) 	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L384
X203:
	.dbline 869
;    {
	.dbline 871
;       /* get and return received data from buffer */
; 	  if ((UCSR1A & 0x1C) == 0)  //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L386
X204:
	.dbline 872
; 	  {
	.dbline 873
; 	     i = UDR1;
	lds R10,156
	.dbline 874
; 		 uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 876
; 		 //SIEMENS8_lcd_display(com_good);
; 		 com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 877
; 	  }
	xjmp L387
L386:
	.dbline 879
; 	  else
; 	  {
	.dbline 880
; 	     dummy = UDR1;
	lds R12,156
	.dbline 882
; 		 //SIEMENS8_lcd_display(error);
; 		 UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 883
; 	  }
L387:
	.dbline 884
;    }
L384:
	.dbline 885
;    	return i;
	mov R16,R10
	.dbline -2
L383:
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
	.dbline 889
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 890
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L389
X205:
	.dbline 890
	.dbline 891
; 	UDR1 = data;
	sts 156,R16
	.dbline 893
; 	//uart_tx_data1++;
; 	}
L389:
	.dbline -2
L388:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 897
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 898
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 899
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 900
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L391:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	.dbline -1
	.dbline 904
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 905
;    if ((data_available1 == NO) && (sdi_check == 0))
	lds R2,_data_available1
	tst R2
	brne L393
X206:
	lds R2,_sdi_check
	tst R2
	brne L393
X207:
	.dbline 906
;    {
	.dbline 907
;       if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X255
	xjmp L394
X255:
X208:
	.dbline 908
; 	  {
	.dbline 909
;  	     data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 910
; 	     uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 912
; 
;    	     if ((data1 & 0xE0) != 0)
	mov R24,R16
	andi R24,224
	brne X256
	xjmp L394
X256:
X209:
	.dbline 913
; 		 {
	.dbline 914
; 		    sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 915
;  		    audio_source_max = SDI34;
	ldi R24,5
	sts _audio_source_max,R24
	.dbline 916
; 		    sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 917
; 		 }
	.dbline 918
; 	  }
	.dbline 919
;    }
	xjmp L394
L393:
	.dbline 921
;  
;    else if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X257
	xjmp L399
X257:
X210:
	.dbline 922
;    {
	.dbline 923
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 924
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 926
; 	  
; 	  if ((data1 & BIT6) == 0)
	sbrc R16,6
	rjmp L401
X211:
	.dbline 927
; 	  {
	.dbline 928
; 	     if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L403
X212:
	.dbline 929
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L403:
	.dbline 930
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 931
; 	  }
	xjmp L402
L401:
	.dbline 933
; 	  else
; 	  {
	.dbline 934
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L405
X213:
	.dbline 935
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L405:
	.dbline 936
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 937
; 	  }
L402:
	.dbline 939
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0)
	sbrc R16,1
	rjmp L407
X214:
	.dbline 940
; 	  {
	.dbline 941
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L409
X215:
	.dbline 942
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L409:
	.dbline 943
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 944
; 	  }
	xjmp L408
L407:
	.dbline 946
; 	  else
; 	  {
	.dbline 947
; 	     if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L411
X216:
	.dbline 948
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L411:
	.dbline 949
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 950
; 	  }
L408:
	.dbline 952
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0)
	sbrc R16,0
	rjmp L413
X217:
	.dbline 953
; 	  {
	.dbline 954
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L415
X218:
	.dbline 955
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L415:
	.dbline 956
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 957
; 	  }
	xjmp L400
L413:
	.dbline 959
; 	  else
; 	  {
	.dbline 960
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L417
X219:
	.dbline 961
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L417:
	.dbline 962
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 963
; 	  }
	.dbline 964
;    }
	xjmp L400
L399:
	.dbline 967
; 
;    else
;    {
	.dbline 968
;       sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 969
; 	  if (sdi_check != 0)
	lds R2,_sdi_check
	tst R2
	brne X258
	xjmp L419
X258:
X220:
	.dbline 970
; 	  {
	.dbline 972
;         
; 	     if ((mode == DOLBY_MODE) && (source == ASSIGNS))
	lds R24,_mode
	cpi R24,1
	breq X259
	xjmp L421
X259:
X221:
	lds R2,_source
	tst R2
	breq X260
	xjmp L421
X260:
X222:
	.dbline 973
; 		 {
	.dbline 974
; 	   	    if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L423
X223:
	lds R24,_assign_input
	cpi R24,49
	brne L423
X224:
	.dbline 975
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L423:
	.dbline 976
; 	        else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L425
X225:
	lds R24,_assign_input
	cpi R24,50
	brne L425
X226:
	.dbline 977
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L425:
	.dbline 978
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L427
X227:
	lds R24,_assign_input
	cpi R24,51
	brne L427
X228:
	.dbline 979
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L427:
	.dbline 980
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L429
X229:
	lds R24,_assign_input
	cpi R24,52
	brne L429
X230:
	.dbline 981
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L429:
	.dbline 983
; 	   
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L431
X231:
	lds R24,_assign_input
	cpi R24,49
	brne L431
X232:
	.dbline 984
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L431:
	.dbline 985
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L433
X233:
	lds R24,_assign_input
	cpi R24,50
	brne L433
X234:
	.dbline 986
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L433:
	.dbline 987
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L435
X235:
	lds R24,_assign_input
	cpi R24,51
	brne L435
X236:
	.dbline 988
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L435:
	.dbline 989
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	breq X261
	xjmp L420
X261:
X237:
	lds R24,_assign_input
	cpi R24,52
	breq X262
	xjmp L420
X262:
X238:
	.dbline 990
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 991
; 		 }
	xjmp L420
L421:
	.dbline 994
; 		  
; 	     else
; 		 {
	.dbline 995
; 	   	    if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L439
X239:
	lds R24,_input_number
	cpi R24,49
	brne L439
X240:
	.dbline 996
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L439:
	.dbline 997
; 	        else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L441
X241:
	lds R24,_input_number
	cpi R24,50
	brne L441
X242:
	.dbline 999
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L441:
	.dbline 1000
; 	   	    else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L443
X243:
	lds R24,_input_number
	cpi R24,51
	brne L443
X244:
	.dbline 1002
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L443:
	.dbline 1003
; 	   	    else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L445
X245:
	lds R24,_input_number
	cpi R24,52
	brne L445
X246:
	.dbline 1005
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L420
L445:
	.dbline 1007
; 	   
; 	   	    else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L447
X247:
	lds R24,_input_number
	cpi R24,49
	brne L447
X248:
	.dbline 1008
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L447:
	.dbline 1009
; 	   	    else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L449
X249:
	lds R24,_input_number
	cpi R24,50
	brne L449
X250:
	.dbline 1011
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L449:
	.dbline 1012
; 	   	    else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L451
X251:
	lds R24,_input_number
	cpi R24,51
	brne L451
X252:
	.dbline 1014
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L420
L451:
	.dbline 1015
; 	   	    else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L420
X253:
	lds R24,_input_number
	cpi R24,52
	brne L420
X254:
	.dbline 1017
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 1018
; 		 }
	.dbline 1019
; 	  }
	xjmp L420
L419:
	.dbline 1021
;  	  else
; 	     sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L420:
	.dbline 1022
;    }
L400:
L394:
	.dbline -2
L392:
	.dbline 0 ; func end
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1026
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1027
;    if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L456
X263:
	.dbline 1028
;       com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L457
L456:
	.dbline 1030
;    else
;    {
	.dbline 1031
;       com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1032
; 	  data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1034
; 	  //SIEMENS8_lcd_display(no_com0);
;    }
L457:
	.dbline -2
L455:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\UARTAt128.c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
_uart_tx_data0::
	.blkb 1
	.dbsym e uart_tx_data0 _uart_tx_data0 c
_uart_rx_buffer0::
	.blkb 65
	.dbsym e uart_rx_buffer0 _uart_rx_buffer0 A[65:65]c
_time:
	.blkb 1
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-5\WORKING\CCBE2012PinMap\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; } 
