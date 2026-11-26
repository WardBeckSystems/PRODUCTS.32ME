	.module UARTAt128.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
_uart_rx_index0::
	.blkb 1
	.area idata
	.byte 64
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_rx_index0 _uart_rx_index0 c
_uart_tx_index0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_tx_index0 _uart_tx_index0 c
_uart_received0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_received0 _uart_received0 c
_rx_index_temp0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e rx_index_temp0 _rx_index_temp0 c
_uart_sort_data0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_sort_data0 _uart_sort_data0 c
_uart_new_data_sorted0::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_new_data_sorted0 _uart_new_data_sorted0 c
_data_available0::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e data_available0 _data_available0 c
_uart_byte0::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_byte0 _uart_byte0 c
_uart_byte0_next::
	.blkb 1
	.area idata
	.byte 5
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_byte0_next _uart_byte0_next c
_uart_received_dollar::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e uart_received_dollar _uart_received_dollar c
_debugPairSelect::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbsym e debugPairSelect _debugPairSelect c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 11
; #include "UARTAt128.h"
; 
; unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
; unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
; unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
; unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
; unsigned char debugPairSelect = 0;
; 
; void uart0_init(void)
; {
	.dbline 12
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 13
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 14
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 15
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 16
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 18
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 20
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 21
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
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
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
	.dbline 27
;  
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 28
;   uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 29
;   WDR();
	wdr
	.dbline 31
;   
;   uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 32
;   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L3
X0:
	.dbline 32
	.dbline 33
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 34
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 35
; 	   }
	xjmp L4
L3:
	.dbline 36
;  	else{
	.dbline 37
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 38
; 	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	lds R2,_uart_rx_data0
	std z+0,R2
	.dbline 39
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
	.dbline 44
; 
; }
; 
; void UART0_disable(void)
; {
	.dbline 45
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
	.dbline 49
; }
; 
; void UART0_enable(void)
; {
	.dbline 50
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
	.dbline 60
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
	.dbline 61
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 62
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 63
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 64
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 65
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 66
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
	.dbline 77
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
	.dbline 78
;    if (communication_refresh == YES)
	lds R24,_communication_refresh
	cpi R24,1
	breq X13
	xjmp L9
X13:
X1:
	.dbline 79
;    {
	.dbline 80
;       communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 81
; 	  data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 82
; 	  if (communication_mode == VOLUME_SCREEN)
	lds R24,_communication_mode
	cpi R24,10
	brne L11
X2:
	.dbline 83
; 	  {
	.dbline 84
; 	     uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 85
; 	  }	   
	xjmp L12
L11:
	.dbline 86
; 	  else if (communication_mode == INFORMATION_SCREEN)
	lds R2,_communication_mode
	tst R2
	brne L13
X3:
	.dbline 87
; 	  {
	.dbline 88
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
	.dbline 91
; 		 {
;             case CONFIGURATION:
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 92
; 		    break;
	xjmp L14
L19:
	.dbline 94
;  		    case DIALNORM:
; 		       command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 95
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 96
; 		    break; 		
	xjmp L14
L20:
	.dbline 98
;  		    case MIXLEVEL:
;  		       command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 99
; 		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 100
; 		    break; 
	xjmp L14
L15:
	.dbline 102
;  		    default: 	   
;  		       uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 103
; 		 }
	.dbline 104
; 	  }
	xjmp L14
L13:
	.dbline 105
; 	  else if (communication_mode == SOURCE_SCREEN)
	lds R24,_communication_mode
	cpi R24,1
	brne L22
X8:
	.dbline 106
; 	  {
	.dbline 107
; 	     uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 108
;       }
	xjmp L23
L22:
	.dbline 109
; 	  else if (communication_mode == FAVOURITE_SCREEN)
	lds R24,_communication_mode
	cpi R24,255
	brne L24
X9:
	.dbline 110
; 	  {
	.dbline 111
; 	     uart_byte0_next = FAVOURITE_COM;
	ldi R24,2
	sts _uart_byte0_next,R24
	.dbline 112
; 	  }
	xjmp L25
L24:
	.dbline 113
; 	  else if (communication_mode == LEFT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,11
	brne L26
X10:
	.dbline 114
; 	  {
	.dbline 115
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 116
; 	  }
	xjmp L27
L26:
	.dbline 117
; 	  else if (communication_mode == RIGHT_MIX_SCREEN)
	lds R24,_communication_mode
	cpi R24,12
	brne L28
X11:
	.dbline 118
; 	  {
	.dbline 119
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 120
; 	  }
	xjmp L29
L28:
	.dbline 121
; 	  else if (communication_mode == SETUP_SCREEN)
	lds R24,_communication_mode
	cpi R24,101
	brne L30
X12:
	.dbline 122
; 	  {
	.dbline 123
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 124
; 	  }
	xjmp L31
L30:
	.dbline 126
; 	  else
; 	  {
	.dbline 127
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 128
; 	  }
L31:
L29:
L27:
L25:
L23:
L14:
L12:
	.dbline 129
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
	sbiw R28,1
	.dbline -1
	.dbline 133
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 134
;    unsigned char temp =0;
	clr R20
	.dbline 136
;  
;    if (data_available0 == YES)
	lds R24,_data_available0
	cpi R24,1
	breq X95
	xjmp L33
X95:
X14:
	.dbline 137
;    {
	.dbline 138
;       if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L35
X15:
	.dbline 139
; 	     transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L36
L35:
	.dbline 141
; 	  else
; 	  {
	.dbline 142
; 	     transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 144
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
	.dbline 147
; 		 {
; 	   	    case VOLUME_COM:		  	// F command transmission
; 			   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L41
X19:
	.dbline 148
; 			   {
	.dbline 149
; 			      volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 150
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 151
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 152
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 153
; 			   }
	xjmp L38
L41:
	.dbline 154
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L43
X20:
	.dbline 155
; 			   {
	.dbline 156
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 157
; 			   }
	xjmp L38
L43:
	.dbline 158
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L45
X21:
	.dbline 159
; 			   {
	.dbline 168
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
	.dbline 169
; 		  	      debugPairSelect = pairSelect; // plo plo plo debug purposes
	mov R2,R16
	sts _debugPairSelect,R2
	.dbline 170
; 				  UART0_transmit(pairSelect);
	xcall _UART0_transmit
	.dbline 172
; //Ali-Add End
; 			   }
	xjmp L38
L45:
	.dbline 173
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L47
X22:
	.dbline 174
; 			   {
	.dbline 175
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
	.dbline 176
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L38
L49:
	.dbline 178
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 179
; 			   }
	xjmp L38
L47:
	.dbline 180
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L53
X27:
	.dbline 181
; 			   {
	.dbline 182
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
	.dbline 183
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L38
L55:
	.dbline 185
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 186
; 			   }
	xjmp L38
L53:
	.dbline 187
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L59
X32:
	.dbline 188
; 			   {
	.dbline 189
; 			      UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 190
; 			   }
	xjmp L38
L59:
	.dbline 191
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L61
X33:
	.dbline 192
; 			   {
	.dbline 194
; //Ali-Rem			      UART0_transmit(source);
; 			      UART0_transmit(SDI12); //Ali-Add
	ldi R16,4
	xcall _UART0_transmit
	.dbline 195
; 			   }
	xjmp L38
L61:
	.dbline 196
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L63
X34:
	.dbline 197
; 			   {
	.dbline 198
; 			      UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 199
; 			   }
	xjmp L38
L63:
	.dbline 200
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L65
X35:
	.dbline 201
; 			   {
	.dbline 202
; 			      UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 203
; 			   }
	xjmp L38
L65:
	.dbline 205
; 			   else
; 			   {
	.dbline 206
; 			      uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 207
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 208
; 			   }
	.dbline 209
; 			break;
	xjmp L38
L67:
	.dbline 211
; 		    case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L68
X36:
	.dbline 212
; 			   {
	.dbline 213
; 			      UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 214
; 			   }
	xjmp L38
L68:
	.dbline 215
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L70
X37:
	.dbline 216
; 			   {
	.dbline 217
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 218
; 			   }
	xjmp L38
L70:
	.dbline 219
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L72
X38:
	.dbline 220
; 			   {
	.dbline 221
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 222
; 			   }
	xjmp L38
L72:
	.dbline 223
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L74
X39:
	.dbline 224
; 			   {
	.dbline 225
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 226
; 			   }
	xjmp L38
L74:
	.dbline 227
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L76
X40:
	.dbline 228
; 			   {
	.dbline 229
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 230
; 			   }
	xjmp L38
L76:
	.dbline 231
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L78
X41:
	.dbline 232
; 			   {
	.dbline 233
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 234
; 			   }
	xjmp L38
L78:
	.dbline 235
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L80
X42:
	.dbline 236
; 			   {
	.dbline 237
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 238
; 			   }
	xjmp L38
L80:
	.dbline 239
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L82
X43:
	.dbline 240
; 			   {
	.dbline 241
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 242
; 			   }
	xjmp L38
L82:
	.dbline 243
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L84
X44:
	.dbline 244
; 			   {
	.dbline 245
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 246
; 			   }
	xjmp L38
L84:
	.dbline 247
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L86
X45:
	.dbline 248
; 			   {
	.dbline 249
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 250
; 			   }
	xjmp L38
L86:
	.dbline 251
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L88
X46:
	.dbline 252
; 			   {
	.dbline 253
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 254
; 			   }
	xjmp L38
L88:
	.dbline 255
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L90
X47:
	.dbline 256
; 			   {
	.dbline 257
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 258
; 			   }
	xjmp L38
L90:
	.dbline 259
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L92
X48:
	.dbline 260
; 			   {
	.dbline 261
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 262
; 			   }
	xjmp L38
L92:
	.dbline 263
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L94
X49:
	.dbline 264
; 			   {
	.dbline 265
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 266
; 			   }
	xjmp L38
L94:
	.dbline 267
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L96
X50:
	.dbline 268
; 			   {
	.dbline 269
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 270
; 			   }
	xjmp L38
L96:
	.dbline 271
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L98
X51:
	.dbline 272
; 			   {
	.dbline 273
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 274
; 			   }
	xjmp L38
L98:
	.dbline 275
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L100
X52:
	.dbline 276
; 			   {
	.dbline 277
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 278
; 			   }
	xjmp L38
L100:
	.dbline 279
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L102
X53:
	.dbline 280
; 			   {
	.dbline 281
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 282
; 			   }
	xjmp L38
L102:
	.dbline 283
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L104
X54:
	.dbline 284
; 			   {
	.dbline 285
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 286
; 			   }
	xjmp L38
L104:
	.dbline 287
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L106
X55:
	.dbline 288
; 			   {
	.dbline 289
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 290
; 			   }
	xjmp L38
L106:
	.dbline 291
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L108
X56:
	.dbline 292
; 			   {
	.dbline 293
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 294
; 			   }
	xjmp L38
L108:
	.dbline 295
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L110
X57:
	.dbline 296
; 			   {
	.dbline 297
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 298
; 			   }
	xjmp L38
L110:
	.dbline 299
; 			   else if (uart_tx_data0 == 22)
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L112
X58:
	.dbline 300
; 			   {
	.dbline 301
; 			   	  UART0_transmit(monitor_mode_output);
	lds R16,_monitor_mode_output
	xcall _UART0_transmit
	.dbline 302
; 			   }
	xjmp L38
L112:
	.dbline 303
; 			   else if (uart_tx_data0 == 23)
	lds R24,_uart_tx_data0
	cpi R24,23
	brne L114
X59:
	.dbline 304
; 			   {
	.dbline 305
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 306
; 			   }
	xjmp L38
L114:
	.dbline 308
; 			   else
; 			   {
	.dbline 309
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 310
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 311
; 			   }
	.dbline 312
; 			break;
	xjmp L38
L37:
	.dbline 315
; 		    default:			 // GENERAL COM
; 		   	   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0)
	lds R2,_uart_tx_data0
	tst R2
	brne L116
X60:
	.dbline 316
; 			   {
	.dbline 317
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 318
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 319
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 320
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 321
; 			   }
	xjmp L117
L116:
	.dbline 322
; 			   else if (uart_tx_data0 == 1)
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L118
X61:
	.dbline 323
; 			   {
	.dbline 324
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 325
; 			   }
	xjmp L119
L118:
	.dbline 326
; 			   else if (uart_tx_data0 == 2)
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L120
X62:
	.dbline 327
; 			   {
	.dbline 328
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 329
; 			   }
	xjmp L121
L120:
	.dbline 330
; 			   else if (uart_tx_data0 == 3)
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L122
X63:
	.dbline 331
; 			   {
	.dbline 332
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 333
; 			   }
	xjmp L123
L122:
	.dbline 334
; 			   else if (uart_tx_data0 == 4)
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L124
X64:
	.dbline 335
; 			   {
	.dbline 336
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 337
; 			   }
	xjmp L125
L124:
	.dbline 338
; 			   else if (uart_tx_data0 == 5)
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L126
X65:
	.dbline 339
; 			   {
	.dbline 340
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 341
; 			   }
	xjmp L127
L126:
	.dbline 342
; 			   else if (uart_tx_data0 == 6)
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L128
X66:
	.dbline 343
; 			   {
	.dbline 345
; //Ali-Rem			   	  UART0_transmit(source);
; 			   	  UART0_transmit(SDI12); //Ali-Add
	ldi R16,4
	xcall _UART0_transmit
	.dbline 346
; 			   }
	xjmp L129
L128:
	.dbline 347
; 			   else if (uart_tx_data0 == 7)
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L130
X67:
	.dbline 348
; 			   {
	.dbline 349
; 			   	  UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 350
; 			   }
	xjmp L131
L130:
	.dbline 351
; 			   else if (uart_tx_data0 == 8)
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L132
X68:
	.dbline 352
; 			   {
	.dbline 353
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 354
; 			   }
	xjmp L133
L132:
	.dbline 355
; 			   else if (uart_tx_data0 == 9)
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L134
X69:
	.dbline 356
; 			   {
	.dbline 357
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
	.dbline 358
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L135
L136:
	.dbline 360
; 				  else
; 				  	 UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 361
; 			   }
	xjmp L135
L134:
	.dbline 362
; 			   else if (uart_tx_data0 == 10)
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L140
X74:
	.dbline 363
; 			   {
	.dbline 364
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
	.dbline 365
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L141
L142:
	.dbline 367
; 				  else
; 				  	 UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 368
; 			   }
	xjmp L141
L140:
	.dbline 369
; 			   else if (uart_tx_data0 == 11)
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L146
X79:
	.dbline 370
; 			   {
	.dbline 371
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
	.dbline 372
; 				     UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L147
L148:
	.dbline 374
; 				  else
; 				     UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 375
; 			   }
	xjmp L147
L146:
	.dbline 376
; 			   else if (uart_tx_data0 == 12)
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L152
X84:
	.dbline 377
; 			   {
	.dbline 378
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 379
; 			   }
	xjmp L153
L152:
	.dbline 380
; 			   else if (uart_tx_data0 == 13)
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L154
X85:
	.dbline 381
; 			   {
	.dbline 382
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 383
; 			   }
	xjmp L155
L154:
	.dbline 384
; 			   else if (uart_tx_data0 == 14)
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L156
X86:
	.dbline 385
; 			   {
	.dbline 386
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 387
; 			   }
	xjmp L157
L156:
	.dbline 388
; 			   else if (uart_tx_data0 == 15)
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L158
X87:
	.dbline 389
; 			   {
	.dbline 390
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 391
; 			   }
	xjmp L159
L158:
	.dbline 392
; 			   else if (uart_tx_data0 == 16)
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L160
X88:
	.dbline 393
; 			   {
	.dbline 394
; 			   	  if (mode == DOLBY_MODE)
	lds R24,_mode
	cpi R24,1
	brne L162
X89:
	.dbline 395
; 				  {
	.dbline 396
; 				     temp = multi & BIT7;
	lds R20,_multi
	andi R20,128
	.dbline 397
; 					 temp = temp | NO1;
	ori R20,49
	.dbline 398
; 					 UART0_transmit(temp);
	mov R16,R20
	xcall _UART0_transmit
	.dbline 399
; 				  }
	xjmp L161
L162:
	.dbline 401
; 				  else
; 				     UART0_transmit(multi);	  // prologic is only used in PCM audio inputs
	lds R16,_multi
	xcall _UART0_transmit
	.dbline 402
; 				  }
	xjmp L161
L160:
	.dbline 403
; 			   else if (uart_tx_data0 == 17)
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L164
X90:
	.dbline 404
; 			   {
	.dbline 405
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 406
; 			   }
	xjmp L165
L164:
	.dbline 407
; 			   else if (uart_tx_data0 == 18)
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L166
X91:
	.dbline 408
; 			   {
	.dbline 409
; 			   	  UART0_transmit(mode_select);	
	lds R16,_mode_select
	xcall _UART0_transmit
	.dbline 410
; 			   }
	xjmp L167
L166:
	.dbline 411
; 			   else if (uart_tx_data0 == 19)
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L168
X92:
	.dbline 412
; 			   {
	.dbline 413
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 414
; 			   }
	xjmp L169
L168:
	.dbline 415
; 			   else if (uart_tx_data0 == 20)
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L170
X93:
	.dbline 416
; 			   {
	.dbline 417
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 418
; 			   }
	xjmp L171
L170:
	.dbline 419
; 			   else if (uart_tx_data0 == 21)
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L172
X94:
	.dbline 420
; 			   {
	.dbline 421
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 422
; 			   }
	xjmp L173
L172:
	.dbline 424
; 			   else
; 			   {
	.dbline 425
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 426
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 427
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
	.dbline 428
; 		 }
L38:
	.dbline 429
; 	  }
L36:
	.dbline 430
;    }
L33:
	.dbline -2
L32:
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
	.dbline 434
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 439
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L176
X98:
	.dbline 439
	.dbline 441
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L178
X99:
	.dbline 441
	.dbline 442
; 		   i = UDR0;
	in R10,0xc
	.dbline 443
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 444
; 		   }
	xjmp L179
L178:
	.dbline 445
; 		else{
	.dbline 446
; 			dummy = UDR0;
	in R12,0xc
	.dbline 448
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 449
; 			}
L179:
	.dbline 450
; 	}
L176:
	.dbline 451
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
	.dbline 455
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 456
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L181
X100:
	.dbline 456
	.dbline 457
; 	UDR0 = data;
	out 0xc,R16
	.dbline 458
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 460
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
	.dbline 464
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 465
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 466
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 467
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
	.dbline 471
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 472
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L185
X101:
	.dbline 472
	.dbline 473
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 474
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 475
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L187
X102:
	.dbline 475
	.dbline 476
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 477
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 478
; 	   }
	xjmp L188
L187:
	.dbline 479
;  	else{
	.dbline 480
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 481
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 482
; 	   }
L188:
	.dbline 483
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
	.dbline 488
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 489
;    unsigned char index2=0;
	clr R10
	.dbline 490
;    unsigned char i = 0;
	clr R20
	.dbline 493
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
	.dbline 494
;    {
	.dbline 495
;       com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 496
; 	  uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 497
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
	.dbline 498
; 	  {
	.dbline 500
; 	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 		 uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 501
; 		 rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 502
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L194
X107:
	.dbline 503
; 		   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L191
L194:
	.dbline 505
; 		 else
; 		   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 506
; 	  }
	xjmp L191
L192:
	.dbline 507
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
	.dbline 508
; 	  {
	.dbline 509
; 	     if (*(data_buffer + translate_index0) == DOLLAR)
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L198
X110:
	.dbline 510
; 		 {
	.dbline 512
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 513
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 514
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L200
X111:
	.dbline 515
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L200:
	.dbline 517
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 518
; 		 }
	xjmp L191
L198:
	.dbline 520
; 		 else
; 		 {
	.dbline 521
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
	.dbline 522
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 523
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L202
X112:
	.dbline 524
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L202:
	.dbline 526
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 527
; 		 }
	.dbline 528
;       }
	xjmp L191
L196:
	.dbline 531
; 	
; 	  else
; 	  {
	.dbline 532
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L204
X113:
	.dbline 533
; 	   	    translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L191
L204:
	.dbline 535
; 		 else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 536
; 	  }
	.dbline 537
;    }
	xjmp L191
L190:
	.dbline 539
;    else
;    {
	.dbline 540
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
	.dbline 541
; 	  {
	.dbline 542
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 543
; 	   	 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 544
; 	   	 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 545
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
	.dbline 546
; 		 {  
	.dbline 547
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 548
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 549
; 			dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 550
; 			mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 551
; 			frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 552
; 			data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 553
; 			mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 554
; 			if (rx_buffer[13] == chX)
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X189
	xjmp L222
X189:
X122:
	.dbline 555
; 			{
	.dbline 556
; 			   extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 557
; 			   if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L226
X123:
	.dbline 558
; 			      dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L226:
	.dbline 559
; 			   if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L229
X124:
	.dbline 560
; 			      dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L229:
	.dbline 561
;                if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L232
X125:
	.dbline 562
; 				  centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L232:
	.dbline 563
; 			   if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L235
X126:
	.dbline 564
; 				  surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L235:
	.dbline 565
; 			   if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L238
X127:
	.dbline 566
; 				  rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L238:
	.dbline 571
; 			   //if (extended_bitstream_request_rec == chF)
; 			   //	begingain1 = rx_buffer[15];
; 			   //if (extended_bitstream_request_rec == chG)
; 			   //	endgain1 = rx_buffer[15];
; 			   if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L241
X128:
	.dbline 572
; 			      roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L241:
	.dbline 573
; 			   if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L244
X129:
	.dbline 574
; 			      samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L244:
	.dbline 575
; 			   if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L247
X130:
	.dbline 576
; 				  bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L247:
	.dbline 577
; 			   if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L250
X131:
	.dbline 578
; 				  ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L250:
	.dbline 579
;                if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L253
X132:
	.dbline 580
; 			      ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L253:
	.dbline 581
; 			   if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L256
X133:
	.dbline 582
; 				  stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L256:
	.dbline 583
; 			   if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L259
X134:
	.dbline 584
; 				  lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L259:
	.dbline 585
; 			   if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L262
X135:
	.dbline 586
; 				  lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L262:
	.dbline 587
; 			   if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L265
X136:
	.dbline 588
; 				  dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L265:
	.dbline 589
; 			   if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L268
X137:
	.dbline 590
; 				  dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L268:
	.dbline 591
; 			   if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L271
X138:
	.dbline 592
; 				  adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L271:
	.dbline 593
; 			   if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L274
X139:
	.dbline 594
; 				  dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L274:
	.dbline 595
; 			   if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L277
X140:
	.dbline 596
; 				  compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L277:
	.dbline 597
; 			   if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L280
X141:
	.dbline 598
; 				  originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L280:
	.dbline 599
;                if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L283
X142:
	.dbline 600
; 				  copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L283:
	.dbline 601
; 			   if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L286
X143:
	.dbline 602
; 				  dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L286:
	.dbline 603
; 			   if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L289
X144:
	.dbline 604
; 				  bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L289:
	.dbline 605
; 			   if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L292
X145:
	.dbline 606
; 			   	  lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L292:
	.dbline 607
; 			   if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L295
X146:
	.dbline 608
; 				  surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L295:
	.dbline 609
; 			   if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L298
X147:
	.dbline 610
; 				  surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L298:
	.dbline 613
; 				 			
;             //refresh = YES;
; 			}
L222:
	.dbline 614
; 			if (mode_select1 != mode)
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L301
X148:
	.dbline 615
; 			{
	.dbline 616
; 			   uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 617
; 			}
L301:
	.dbline 618
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L303
X149:
	.dbline 619
; 			{
	.dbline 620
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 621
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 622
; 		    }
L303:
	.dbline 623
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
	.dbline 624
; 			{ // command3 is the program number
	.dbline 625
; 			   dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 626
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 627
; 			}
L305:
	.dbline 628
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L308
X152:
	.dbline 629
; 			{
	.dbline 630
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 631
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 632
; 			}
L308:
	.dbline 633
; 			if (mixlevel1 != mixlevel)
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L310
X153:
	.dbline 634
; 			{
	.dbline 635
; 			   mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 636
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 637
; 			}
L310:
	.dbline 638
; 			if (frame_rate1 != frame_rate)
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L312
X154:
	.dbline 639
; 			{
	.dbline 640
; 			   frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 641
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 642
; 			}
L312:
	.dbline 643
; 			if (data_rate1 != data_rate)
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L314
X155:
	.dbline 644
; 			{
	.dbline 645
; 			   data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 646
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 647
; 			}
L314:
	.dbline 648
; 			if (dolbybitstream1 != dolbybitstream)
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L316
X156:
	.dbline 649
; 			{
	.dbline 650
; 			   dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 651
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 652
; 			}
L316:
	.dbline 653
;    		    if (dolbysurround1 != dolbysurround)
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L318
X157:
	.dbline 654
; 			{
	.dbline 655
; 			   dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 656
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 657
; 			}
L318:
	.dbline 658
; 			if (centermix1 != centermix)
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L320
X158:
	.dbline 659
; 			{
	.dbline 660
; 			   centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 661
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 662
; 			}
L320:
	.dbline 663
; 			if (surroundmix1 != surroundmix)
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L322
X159:
	.dbline 664
; 			{
	.dbline 665
; 			   surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 666
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 667
; 		    }
L322:
	.dbline 668
; 			if (rfovermodulation1 != rfovermodulation)
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L324
X160:
	.dbline 669
; 			{
	.dbline 670
; 			   rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 671
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 672
; 			}
L324:
	.dbline 673
; 			if (begingain1 != begingain)
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L326
X161:
	.dbline 674
; 			{
	.dbline 675
; 			   begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 676
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 677
; 		    }
L326:
	.dbline 678
; 			if (endgain1 != endgain)
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L328
X162:
	.dbline 679
; 			{
	.dbline 680
; 			   endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 681
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 682
; 			}
L328:
	.dbline 683
; 			if (roomtype1 != roomtype)
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L330
X163:
	.dbline 684
; 			{
	.dbline 685
; 			   roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 686
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 687
; 			}
L330:
	.dbline 688
;             if (samplerate1 != samplerate)
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L332
X164:
	.dbline 689
; 			{
	.dbline 690
; 			   samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 691
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 692
; 			}
L332:
	.dbline 694
; 			  
; 			if (bitdepth1 != bitdepth)
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L334
X165:
	.dbline 695
; 			{
	.dbline 696
; 			   bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 697
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 698
; 			}	 	
L334:
	.dbline 700
; 			  
; 			if (copyright1 != copyright)
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L336
X166:
	.dbline 701
; 			{
	.dbline 702
; 			   copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 703
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 704
; 			}
L336:
	.dbline 706
; 				
; 			if (originalbitstream1 != originalbitstream)
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L341
X167:
	.dbline 707
; 			{
	.dbline 708
; 			   originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 709
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 710
; 			}
	xjmp L341
L340:
	.dbline 713
; 				 	 			 
; 			while (i < RX_BUFFER)
; 			{
	.dbline 714
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 715
; 			   i++;
	inc R20
	.dbline 716
; 		    }
L341:
	.dbline 712
	cpi R20,19
	brlo L340
X168:
	.dbline 717
; 		 }
	xjmp L207
L208:
	.dbline 719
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
	.dbline 720
; 		 {  
	.dbline 721
; 		    format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 722
; 			configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 723
; 			reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 724
; 			if (format1 != format)
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L350
X172:
	.dbline 725
; 			{
	.dbline 726
; 			   format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 727
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 728
; 			}
L350:
	.dbline 729
; 			if (configuration1 != configuration)
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L355
X173:
	.dbline 730
; 			{
	.dbline 731
; 			   configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 732
; 			   refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 733
; 			}
	xjmp L355
L354:
	.dbline 736
; 			  
; 			while (i < RX_BUFFER)
; 			{
	.dbline 737
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 738
; 			   i++;
	inc R20
	.dbline 739
; 		    }
L355:
	.dbline 735
	cpi R20,19
	brlo L354
X174:
	.dbline 740
; 		 }
	xjmp L207
L343:
	.dbline 761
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
	.dbline 762
; 		    uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 763
; 	   		uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 764
; 	   		uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 765
; 			rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L358
L357:
	.dbline 767
; 	    	while (i < RX_BUFFER)
; 			{
	.dbline 768
; 			   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 769
; 			   i++;
	inc R20
	.dbline 770
; 			}
L358:
	.dbline 766
	cpi R20,19
	brlo L357
X175:
	.dbline 771
; 		 }
	.dbline 772
; 	  }
	xjmp L207
L206:
	.dbline 774
; 		
; 	  else if (uart_received_POUND0 != YES)
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L360
X176:
	.dbline 775
; 	  {
	.dbline 776
; 	     uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 777
; 	     uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 778
; 	     uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 779
; 	     rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 780
; 	  }
L360:
L207:
	.dbline 781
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
	.dbline 785
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 786
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L363
X191:
	.dbline 787
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L364
L363:
	.dbline 788
; 	else{
	.dbline 789
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 790
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 793
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 794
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
	.dbline 799
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 800
;    if (data_available1 == YES)
	lds R24,_data_available1
	cpi R24,1
	breq X202
	xjmp L366
X202:
X192:
	.dbline 801
;    {
	.dbline 802
;       if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L368
X193:
	.dbline 803
; 	     transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L369
L368:
	.dbline 805
; 	  else
; 	  {
	.dbline 806
; 	     transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 807
; 	     com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 808
; 	     if (uart_byte1 == 0)
	lds R2,_uart_byte1
	tst R2
	brne L370
X194:
	.dbline 809
; 		 {
	.dbline 811
; 	   	    //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	    UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 812
; 		    uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 813
; 		 }
	xjmp L371
L370:
	.dbline 815
; 	   
; 	     else if (uart_byte1 == 1)
	lds R24,_uart_byte1
	cpi R24,1
	breq X203
	xjmp L372
X203:
X195:
	.dbline 816
; 		 {
	.dbline 817
; 	   	    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L374
X196:
	.dbline 818
; 		  	   UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L375
L374:
	.dbline 820
; 		    else
; 		  	   UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L375:
	.dbline 827
; 		  
; 		    //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		    //		;
; 		  
; 		    //wait_ms(15);
; 		    //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	        uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 828
; 		    data_available1 = NO;
	sts _data_available1,R2
	.dbline 830
; 		  
; 		    if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L376
X197:
	.dbline 831
; 			{
	.dbline 832
; 		  	   sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 833
; 		  	   if (sdi_check_counter == 10)
	cpi R24,10
	brne L378
X198:
	.dbline 834
; 			   {
	.dbline 835
; 			      sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 836
; 				  if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L380
X199:
	.dbline 837
; 				     audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L381
L380:
	.dbline 839
; 				  else
; 				  {
	.dbline 840
; 				     if (aes75_enabled)
	lds R2,_aes75_enabled
	tst R2
	breq L382
X200:
	.dbline 841
; 					    audio_source_max = AES75;
	ldi R24,1
	sts _audio_source_max,R24
	xjmp L383
L382:
	.dbline 843
; 					 else
; 						audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L383:
	.dbline 844
; 				  }
L381:
	.dbline 845
; 				  uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 846
; 				  sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 847
; 				  if (source > audio_source_max)
	lds R2,_audio_source_max
	clr R3
	lds R4,_source
	clr R5
	cp R2,R4
	cpc R3,R5
	brge L384
X201:
	.dbline 848
; 				     source = audio_source_max;
	sts _source,R2
L384:
	.dbline 849
; 			   }	
L378:
	.dbline 850
; 		  	}
L376:
	.dbline 851
; 		 }
L372:
L371:
	.dbline 852
; 	  }
L369:
	.dbline 853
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
	.dbline 857
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 862
;    unsigned char i;
;    unsigned char dummy;
;  
;    /* wait for data to be recieved */
;    if ((UCSR1A & 0x80) != 0) 	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L387
X204:
	.dbline 863
;    {
	.dbline 865
;       /* get and return received data from buffer */
; 	  if ((UCSR1A & 0x1C) == 0)  //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L389
X205:
	.dbline 866
; 	  {
	.dbline 867
; 	     i = UDR1;
	lds R10,156
	.dbline 868
; 		 uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 870
; 		 //SIEMENS8_lcd_display(com_good);
; 		 com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 871
; 	  }
	xjmp L390
L389:
	.dbline 873
; 	  else
; 	  {
	.dbline 874
; 	     dummy = UDR1;
	lds R12,156
	.dbline 876
; 		 //SIEMENS8_lcd_display(error);
; 		 UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 877
; 	  }
L390:
	.dbline 878
;    }
L387:
	.dbline 879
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
	.dbline 883
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 884
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L392
X206:
	.dbline 884
	.dbline 885
; 	UDR1 = data;
	sts 156,R16
	.dbline 887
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
	.dbline 891
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 892
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 893
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 894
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
	.dbline 898
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 899
;    if ((data_available1 == NO) && (sdi_check == 0))
	lds R2,_data_available1
	tst R2
	brne L396
X207:
	lds R2,_sdi_check
	tst R2
	brne L396
X208:
	.dbline 900
;    {
	.dbline 901
;       if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X256
	xjmp L397
X256:
X209:
	.dbline 902
; 	  {
	.dbline 903
;  	     data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 904
; 	     uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 906
; 
;    	     if ((data1 & 0xE0) != 0)
	mov R24,R16
	andi R24,224
	brne X257
	xjmp L397
X257:
X210:
	.dbline 907
; 		 {
	.dbline 908
; 		    sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 909
;  		    audio_source_max = SDI34;
	ldi R24,5
	sts _audio_source_max,R24
	.dbline 910
; 		    sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 911
; 		 }
	.dbline 912
; 	  }
	.dbline 913
;    }
	xjmp L397
L396:
	.dbline 915
;  
;    else if (uart_received1 != 0)
	lds R2,_uart_received1
	tst R2
	brne X258
	xjmp L402
X258:
X211:
	.dbline 916
;    {
	.dbline 917
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 918
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 920
; 	  
; 	  if ((data1 & BIT6) == 0)
	sbrc R16,6
	rjmp L404
X212:
	.dbline 921
; 	  {
	.dbline 922
; 	     if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L406
X213:
	.dbline 923
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L406:
	.dbline 924
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 925
; 	  }
	xjmp L405
L404:
	.dbline 927
; 	  else
; 	  {
	.dbline 928
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L408
X214:
	.dbline 929
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L408:
	.dbline 930
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 931
; 	  }
L405:
	.dbline 933
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0)
	sbrc R16,1
	rjmp L410
X215:
	.dbline 934
; 	  {
	.dbline 935
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L412
X216:
	.dbline 936
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L412:
	.dbline 937
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 938
; 	  }
	xjmp L411
L410:
	.dbline 940
; 	  else
; 	  {
	.dbline 941
; 	     if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L414
X217:
	.dbline 942
; 		    refresh = YES;
	ldi R24,1
	sts _refresh,R24
L414:
	.dbline 943
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 944
; 	  }
L411:
	.dbline 946
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0)
	sbrc R16,0
	rjmp L416
X218:
	.dbline 947
; 	  {
	.dbline 948
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L418
X219:
	.dbline 949
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L418:
	.dbline 950
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 951
; 	  }
	xjmp L403
L416:
	.dbline 953
; 	  else
; 	  {
	.dbline 954
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L420
X220:
	.dbline 955
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L420:
	.dbline 956
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 957
; 	  }
	.dbline 958
;    }
	xjmp L403
L402:
	.dbline 961
; 
;    else
;    {
	.dbline 962
;       sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 963
; 	  if (sdi_check != 0)
	lds R2,_sdi_check
	tst R2
	brne X259
	xjmp L422
X259:
X221:
	.dbline 964
; 	  {
	.dbline 966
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
	.dbline 967
; 		 {
	.dbline 968
; 	   	    if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L426
X224:
	lds R24,_assign_input
	cpi R24,49
	brne L426
X225:
	.dbline 969
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L426:
	.dbline 970
; 	        else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L428
X226:
	lds R24,_assign_input
	cpi R24,50
	brne L428
X227:
	.dbline 971
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L428:
	.dbline 972
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L430
X228:
	lds R24,_assign_input
	cpi R24,51
	brne L430
X229:
	.dbline 973
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L430:
	.dbline 974
; 	   	    else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L432
X230:
	lds R24,_assign_input
	cpi R24,52
	brne L432
X231:
	.dbline 975
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L432:
	.dbline 977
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
	.dbline 978
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L434:
	.dbline 979
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L436
X234:
	lds R24,_assign_input
	cpi R24,50
	brne L436
X235:
	.dbline 980
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L436:
	.dbline 981
; 	   	    else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L438
X236:
	lds R24,_assign_input
	cpi R24,51
	brne L438
X237:
	.dbline 982
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L438:
	.dbline 983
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
	.dbline 984
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 985
; 		 }
	xjmp L423
L424:
	.dbline 988
; 		  
; 	     else
; 		 {
	.dbline 989
; 	   	    if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L442
X240:
	lds R24,_input_number
	cpi R24,49
	brne L442
X241:
	.dbline 990
; 	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L442:
	.dbline 991
; 	        else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L444
X242:
	lds R24,_input_number
	cpi R24,50
	brne L444
X243:
	.dbline 993
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L444:
	.dbline 994
; 	   	    else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L446
X244:
	lds R24,_input_number
	cpi R24,51
	brne L446
X245:
	.dbline 996
; 	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L446:
	.dbline 997
; 	   	    else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L448
X246:
	lds R24,_input_number
	cpi R24,52
	brne L448
X247:
	.dbline 999
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L423
L448:
	.dbline 1001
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
	.dbline 1002
; 	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L450:
	.dbline 1003
; 	   	    else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L452
X250:
	lds R24,_input_number
	cpi R24,50
	brne L452
X251:
	.dbline 1005
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L452:
	.dbline 1006
; 	   	    else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L454
X252:
	lds R24,_input_number
	cpi R24,51
	brne L454
X253:
	.dbline 1008
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L423
L454:
	.dbline 1009
; 	   	    else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L423
X254:
	lds R24,_input_number
	cpi R24,52
	brne L423
X255:
	.dbline 1011
; 	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	.dbline 1012
; 		 }
	.dbline 1013
; 	  }
	xjmp L423
L422:
	.dbline 1015
;  	  else
; 	     sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L423:
	.dbline 1016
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
	.dbline 1020
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1021
;    if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L459
X264:
	.dbline 1022
;       com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L460
L459:
	.dbline 1024
;    else
;    {
	.dbline 1025
;       com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1026
; 	  data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1028
; 	  //SIEMENS8_lcd_display(no_com0);
;    }
L460:
	.dbline -2
L458:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\UARTAt128.c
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
