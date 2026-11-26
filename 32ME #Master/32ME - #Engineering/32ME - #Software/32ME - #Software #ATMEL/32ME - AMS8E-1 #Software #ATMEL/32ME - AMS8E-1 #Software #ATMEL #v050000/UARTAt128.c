/******************************************************************************/
/**  Desc:  UART subroutines for AMS8E-1 Iss3								 **/
/**   Rev:	Created June 25, 2012 - Peter Lo	  	  	   					 **/
/**
/******************************************************************************/

#include "UARTAt128.h"

unsigned char information_refresh = NO, data_available0 = NO, transmit_counter0;
unsigned char uart_received0 = 0;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0;
unsigned char uart_tx_data0, uart_rx_data0;
unsigned char tx_send_data0 = 0, rx_index0 = UART_TRANSMIT_BUFFER, rx_index_temp0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE], uart_byte0 = 0, uart_byte0_next = 0;

unsigned char uart_received1 = 0;
unsigned char uart_rx_buffer1[UART_RECEIVE_BUFFER1_SIZE];//, uart_tx_buffer0[UART_TRANSMIT_BUFFER];
unsigned char uart_rx_index1 = UART_RECEIVE_BUFFER1, uart_tx_index1 = 0;
unsigned char uart_tx_data1 = 0, uart_rx_data1;
unsigned char tx_send_data1 = 0, rx_index1 = UART_TRANSMIT_BUFFER, rx_index_temp1 = 0;
unsigned char uart_sort_data1 = 0, uart_new_data_sorted1 = 0;
unsigned char uart_received_POUND1 = NO, uart_received_DOLLAR1 = NO;
unsigned char translate_index1 = 0;
unsigned char rx_buffer1[RX_BUFFER_SIZE], uart_byte1 = 0, uart_byte1_next = 0;

// Global debug variables
unsigned char debugPairSelectRxd2=0, debugPairSelectRxd = 0, nextState = 0, currentState = 0, debugPairSelector=0, pdebugPairSelector=0, debugCounter = 0;
unsigned char debugRxBuffer[255];
unsigned char thirtyTwoMEAudioStatus = 0;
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

 PORTF |= 0x08; 	 //set U10 to be TX
 PORTF &= ~0x04; 	 //set U8 to be RX
}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
 	 uart_rx_data0 = UDR0;
 
  	 uart_new_data_sorted0++;
  	 if (uart_rx_index0 == UART_RECEIVE_BUFFER)
  	 {
 	  	uart_rx_index0 = 0;
	 	uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	 }
	 else
	 {
 	    uart_rx_index0++;
	    uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	 }
	 
	 //========= debug to check for channel selector ================//
	 debugRxBuffer[uart_rx_index0] = uart_rx_data0;
	 
	 currentState = nextState;
	 switch (currentState)
	 {
	  		case WAITSTATE:
				 debugCounter = 10; // clear value
				 if (uart_rx_data0 == POUND)
				 {
				  	nextState = FRAMECHARSTART;
				 }
				 else
				 {
				 	 nextState = WAITSTATE;
				 }
			break;
			
			case FRAMECHARSTART:
				 if (uart_rx_data0 == chF)
				 {
				  	nextState = VOLLEVHUNDREDS;
				 }
				 else
				 {
				  	 nextState = WAITSTATE;
				 }
			break;
			
			case VOLBYTE:
				 nextState = VOLLEVHUNDREDS;
				 debugPairSelector = uart_rx_data0; // store selector value for recall
			break;
			
			case VOLLEVHUNDREDS:
				 nextState = VOLLEVTENS;
			break;
			
			case VOLLEVTENS:
				 nextState = VOLLEVONES;
			break;
			
			case VOLLEVONES:
				 if (uart_rx_data0 == chE)
				 {
				  	nextState = SOURCEINFOBYTE;
				 }
				 else
				 {
				  	//nextState = WAITSTATE; temp plo removed for debug
					debugCounter--;
					if (debugCounter == 0)
					{
					   NOP();
					}
				 }
			break;
			
			case SOURCEINFOBYTE:
				 nextState = SOURCETYPE;
			break;
			
			case SOURCETYPE:
				 nextState = SOURCENUMBER;
			break;
			
			case SOURCENUMBER:
				 if (uart_rx_data0 == DOLLAR)
				 {
				  	nextState = FRAMECHAREND;
				 }
				 else
				 {
				  	 nextState = WAITSTATE;
				 }
			break;
			
			case FRAMECHAREND: 
				 if (uart_rx_data0 == POUND)
				 {
				  	nextState = FRAMECHARSTART;
				 }
				 else
				 {
				  	 nextState = WAITSTATE;
				 }
				 
				 
				 if (pdebugPairSelector != debugPairSelector)
				 {
				  	NOP();
				 }
				 
				 pdebugPairSelector = debugPairSelector;
	 		break;
			
	 } // end switch(currentState)
	 //========= debug end ================//  
	   
}

void UART0_disable(void)
{
  UCSR0B &= ~0x80;
}

void UART0_enable(void)
{
  UCSR0B |= 0x80;
}
/***************************************************************/
//UART1 initialisation
// desired baud rate:38400
// actual baud rate:38400 (0.0%)
// char size: 8 bit
// parity: Disabled
void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x07; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x98;
 
 PORTD |= 0x20; 	 //set U10 to be TX
 PORTD &= ~0x10; 	 //set U8 to be RX
 
}

#pragma interrupt_handler uart1_rx_isr:31
void uart1_rx_isr(void)
{
  uart_rx_data1 = UDR1;
//  if (uart_rx_data1 == chP)
//  	 bootloader = YES;
}

/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
/*************************************************************/
void UART1_translate(void)
{
 if (bootloader == YES){
 	SPI_disable();
	UART0_disable();
	//asm("jmp 0x1F800");
	
	while (uart_tx_data1 == 0){
		WDR();
		UART1_transmit(0x0D);
		}
	
	//asm("jmp loader");
	//asm("jmp 0x1f000");
	
	}
}
/****************************************************************/
void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	uart_tx_data1++;
	}
}
/***************************************************************/
void UART0_setup(void)
{
 NOP();
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   if (uart_tx_data0 == 0){
	   	  UART0_transmit(POUND);
		  }
	   else if (uart_tx_data0 == 1){
		  UART0_transmit(chA);
		  }
	   else if (uart_tx_data0 == 2){
		  UART0_transmit(Dformat);
		  }
	   else if (uart_tx_data0 == 3){
	   	  UART0_transmit(chB);
		  }
	   else if (uart_tx_data0 == 4){
	   	  UART0_transmit(configuration);
		  }
	   else if (uart_tx_data0 == 5){
	   	  UART0_transmit(chC);	  
		  }
	   else if (uart_tx_data0 == 6){
	   	  UART0_transmit(ProgramNumber);
		  }
	   else if (uart_tx_data0 == 7){
	   	  UART0_transmit(dialnorm);
		  }
	   else if (uart_tx_data0 == 8){
	   	  UART0_transmit(chD);
		  }
	   else if (uart_tx_data0 == 9){
	   	  UART0_transmit(mixlevel);
		  }
	   else if (uart_tx_data0 == 10){
	   	  UART0_transmit(chR);
		  }
	   else if (uart_tx_data0 == 11){
	   	  UART0_transmit(frame_rate);
		  }
	   else if (uart_tx_data0 == 12){
	   	  UART0_transmit(chT);
		  }
	   else if (uart_tx_data0 == 13){
	   	  UART0_transmit(data_rate);
		  }
	   else if (uart_tx_data0 == 14){
	   	  UART0_transmit(chX);
	   	  }
	   else if (uart_tx_data0 == 15){
	   	  UART0_transmit(extended_bitstream_request);
		  }
	   else if (uart_tx_data0 == 16){
	   	  if (extended_bitstream_request == chA)
		  	 UART0_transmit(dolby_bitstream_mode);
		  else if (extended_bitstream_request == chB)
		  	 UART0_transmit(dolby_surround_mode);
		  else if (extended_bitstream_request == chC)
		  	 UART0_transmit(center_mixlevel);
		  else if (extended_bitstream_request == chD)
		  	 UART0_transmit(surround_mixlevel);
		  else if (extended_bitstream_request == chE)
		  	 UART0_transmit(rf_overmodulation);
		  //else if (extended_bitstream_request == chF)
		  //	 UART0_transmit(begin_gain);
		  //else if (extended_bitstream_request == chG)
		  //	 UART0_transmit(end_gain);
		  else if (extended_bitstream_request == chH)
		  	 UART0_transmit(room_type);
		  else if (extended_bitstream_request == chI)
		  	 UART0_transmit(dolby_samplerate);
		  else if (extended_bitstream_request == chJ)
		  	 UART0_transmit(bit_depth);
		  
		  else if (extended_bitstream_request == chK)
		  	 UART0_transmit(DD_lt_rt_surround_mix);
		  else if (extended_bitstream_request == chL)
		  	 UART0_transmit(DD_lt_rt_center_mix);
		  else if (extended_bitstream_request == chM)
		  	 UART0_transmit(DD_stereo_downmix);
		  else if (extended_bitstream_request == chN)
		  	 UART0_transmit(DD_lo_ro_center_mix);
		  else if (extended_bitstream_request == chO)
		  	 UART0_transmit(DD_lo_ro_surround_mix);
		  
		  else if (extended_bitstream_request == chP)
		  	 UART0_transmit(dolby_surround_ex);
		  else if (extended_bitstream_request == chQ)
		  	 UART0_transmit(dolby_headphone);
		  else if (extended_bitstream_request == chR)
		  	 UART0_transmit(ad_converter);
		  else if (extended_bitstream_request == chS)
		  	 UART0_transmit(dynamic_range_gain);
		  else if (extended_bitstream_request == chT)
		  	 UART0_transmit(compression_gain);
		  else if (extended_bitstream_request == chU)
		  	 UART0_transmit(original_bitstream);
		  else if (extended_bitstream_request == chV)
		  	 UART0_transmit(copyright);
		  else if (extended_bitstream_request == chW)
		  	 UART0_transmit(DC_highpass_filter);
		  else if (extended_bitstream_request == chX)
		  	 UART0_transmit(bandwidth_lowpass_filter);
		  else if (extended_bitstream_request == chY)
		  	 UART0_transmit(LFE_lowpass_filter);
		  else if (extended_bitstream_request == chZ)
		  	 UART0_transmit(surround_3db_attn);
		  else if (extended_bitstream_request == chF)
		  	 UART0_transmit(surround_90_phase_shift);
	   	 
		  else if (uart_tx_data0 == 17){
		  	 UART0_transmit(chK);
			 }
		  else if (uart_tx_data0 == 18){
		  	 UART0_transmit(analog_available);
			 }
		  else
		  	 UART0_transmit(NOT_AVAILABLE);
		  }
	   else if (uart_tx_data0 == 17){
	   	  UART0_transmit(chM);
		  }
	   else if (uart_tx_data0 == 18){
	      //UART0_transmit(mode_select);
		  UART0_transmit(mode);
		  }
	   else if (uart_tx_data0 == 19){
	   	  UART0_transmit(DOLLAR);
		  }
	   //else if (uart_tx_data0 == 9){
	   else
	   	  uart_tx_data0 = 0;
		  //}
	   }
}
/****************************************************************/
unsigned char UART0_receive(void)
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
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
}		
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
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

void UART0TranslateV2(unsigned char *data_buffer)
{
 	 

}

/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
   unsigned char index2=0;
   unsigned char i = 0;
   unsigned char data_temp;
    
   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
   {
      uart_new_data_sorted0--;
	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	  {
	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		 uart_received_POUND0 = YES;
		 rx_index_temp0 = 0;
		 //rx_buffer[7] = 0;  	   // erase content in rx_buffer in case of small data packet
		 if (translate_index0 == UART_RECEIVE_BUFFER)
		    translate_index0 = 0;
		 else
		    translate_index0++;
      }

	  else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES))
	  {
	     if (*(data_buffer + translate_index0) == DOLLAR)
		 {
		    //DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
		 else
		 {
		    rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			// plo added debuggin
			if (rx_index_temp0 == 1)
			{
			   debugPairSelectRxd2 = rx_buffer[rx_index_temp0] & 0x7F;
			   NOP();
			}
			// plo end of added debugging
			
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
		 }
      }
	
	  else
	  {
	     if (translate_index0 == UART_RECEIVE_BUFFER)
	   	    translate_index0 = 0;
		 else
	   		translate_index0++;
	  }
   }
    
  
   else
   {
      // if dollar and pound has been received then begin to process data
  	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	  {
	     /************************************************************/
	     // check if A command reception
  		 if ((rx_buffer[0] == chA) && (rx_buffer[1] == chB) && (rx_buffer[2] == chC) && (rx_buffer[4] == chE) && (rx_buffer[7] == chF) && (rx_buffer[11] == chG) && (rx_buffer[14] == chP) && (rx_buffer[16] == chM) && (rx_buffer[18] == chX) && (rx_index_temp0 == 20))
		 {
		    ProgramNumber = rx_buffer[3];
		    input_type = rx_buffer[5];
		    if (input_type != pinput_type)
			{
			   SAVE_DATA(SOURCE_ADDRESS, input_type);
			   WDR();
			   pinput_type = input_type;
			   dolby_reset = YES;
			   dolby_error_check_complete = NO;
			   multi_reset = YES;
			}
  	        if (input != rx_buffer[6])
			{
			   dolby_reset = YES;
			   dolby_error_check_complete = NO;
			}
			input = rx_buffer[6];
/* Ali-Rem Start        
			if ((rx_buffer[8] < VOL_HUND_MAX) && (rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[8]*100 + rx_buffer[9]*10 + rx_buffer[10];
			   monitor = YES;
			}
//Ali-Rem End */
//Ali-Add Start
			if ((rx_buffer[9] < VOL_TENS_MAX) && (rx_buffer[10] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[9]*10 + rx_buffer[10];
			   //pairSelect = rx_buffer[8];
			   monitor = YES;
			}
//Ali-Add End
/*Ali-Rem Start
 			else if ((rx_buffer[8] == chF) && (rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			{
			   monitor = NO;
			   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//ali-Rem End */
//Ali-Add Start		
 			else if ((rx_buffer[9] == chF) && (rx_buffer[10] == chF))
			{
			   monitor = NO;
			   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//Ali-Add End
		 	audio_monitor = rx_buffer[12];
			 
			preset_index = NO_PRESET;
			if (mode == MODE2)
			{
			   if (preset_index != current_preset)
			      save_data = YES;
			   else
				  save_data = NO;
			 
			   save_preset = current_preset;	   // save current previous preset parameters
			   current_preset = preset_index;
			}
		
			preset_selector = rx_buffer[13];
			multi_mode = rx_buffer[15] & 0x0F;
			multi_mode_active = (rx_buffer[15] & BIT7) >> 7;
			mode = rx_buffer[17];
		    uart_sort_data0 = NO;
			extended_bitstream_request = rx_buffer[19];
			preset_gain_receive = NO;
	 		 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
			 
			if (setup_mode == YES)
			{
			   //mode = setup_temp_mode;		  //change mode to mode from User
			   SAVE_MODE_IN_EEPROM();
			   setup_mode = NO;
			}
		 }

	     /***********************************************************/
	     // check if F command reception
  	     else if ((rx_buffer[0] == chF) && (rx_buffer[4] == chE) && (rx_index_temp0 == 7))
		 {
/*Ali-Rem Start
		    if ((rx_buffer[1] < VOL_HUND_MAX) && (rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
			   monitor = YES;
			}
			else if ((rx_buffer[1] == chF) && (rx_buffer[2] == chF) && (rx_buffer[3] == chF))
			{
			   monitor = NO;
  	    	   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//Ali-Rem End */
//Ali-Add Start				  
		    if ((rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX))
			{
			   volume_level = rx_buffer[2]*10 + rx_buffer[3];
			   pairSelect = rx_buffer[1] & 0x7F; // pair select - mask bit 7 which is the 1st 32 / 2nd 32 channel group select bit 
			   thirtyTwoGroupSelect = rx_buffer[1] & 0x80; // 1st 32 or 2nd 32 channel selector  status is bit 7
			   thirtyTwoMEAudioStatus = rx_buffer[5];
			   
			   debugPairSelectRxd = pairSelect;
			   monitor = YES;
			   AMS8Check32Or64Select (thirtyTwoGroupSelect);
			}
			else if ((rx_buffer[2] == chF) && (rx_buffer[3] == chF))
			{
			   monitor = NO;
  	    	   //if (output == VARIABLE)
			   if ((output == VARIABLE) || ((mode == MODE1) && (multi_mode_active == NO)))
			      volume_level = 0;
			}
//Ali-Add End
// plo removed input_type = rx_buffer[5];
			
			input_type = SDI12; 		   	  // added by Peter Nov 16, 2012
			thirtyTwoMEAudioStatus = rx_buffer[5]; // added by Peter Nov 16, 2012
			
			if (input_type != pinput_type)
			{
			   SAVE_DATA(SOURCE_ADDRESS, input_type);
			   WDR();
			   pinput_type = input_type;
			   dolby_reset = YES;
			   multi_reset = YES;
			}
			if (input != rx_buffer[6])
			   dolby_reset = YES;
			input = rx_buffer[6];
        
			uart_sort_data0 = NO;
			index2 = 0;
			 
			SPI_disable();	   // if volume change disable metadata reads
			 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
		 		 
		 /**********************************************************/
	     // check for L M O S command reception
         else if ((rx_buffer[0] == chL) && (rx_buffer[4] == chM) && (rx_buffer[6] == chO) && (rx_buffer[8] == chI) && (rx_buffer[10] == chS) && (rx_buffer[12] == chN) && (rx_buffer[14] == chY) && (rx_buffer[17] == chQ) && (rx_buffer[19] == chZ) && (rx_index_temp0 == 22))
		 {
		    setup_mode = YES;
			dim = rx_buffer[1]*100 + rx_buffer[2]*10 + rx_buffer[3];
			//setup_temp_mode = rx_buffer[5];
			output = rx_buffer[7];
			reference = rx_buffer[9] - 0x30;
			speaker_enabled = rx_buffer[11];
			monitor_output = rx_buffer[13];
			if ((rx_buffer[15] < 10) && (rx_buffer[16] < 10))
			   calibration = (rx_buffer[15]*10) + rx_buffer[16];
			if (rx_buffer[18] != dialnorm_enabled)
			   dolby_reset = YES;
			dialnorm_enabled = rx_buffer[18];
			output4_settings = rx_buffer[20];
			stereo_mode_monitoring = rx_buffer[21];
			uart_sort_data0 = NO;
			index2 = 0;
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
	
	     else
		 {
		    uart_received_POUND0 = NO;
		 	uart_received_DOLLAR0 = NO;
		 	uart_sort_data0 = NO;
		 }
	  }
	  else if (uart_received_POUND0 != YES)
	  {
	     uart_received_POUND0 = NO;
	   	 uart_received_DOLLAR0 = NO;
	   	 uart_sort_data0 = NO;
	  }
   }
   
   NOP();
}
