#include "UARTAt128.h"

unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char data_available0 = YES, uart_byte0 = SETUP_COM, uart_byte0_next = SETUP_COM, uart_received_dollar = YES;
unsigned char debugPairSelect = 0;
extern unsigned char thirtyTwoMEAudioStatus;

void uart0_init(void)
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
/* nov 20 plo
#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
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

}*/

void UART0_disable(void)
{
 UCSR0B &= ~0x80;
}

void UART0_enable(void)
{
 UCSR0B |= 0x80;
}
/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
 
}

/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
   if (communication_refresh == YES)
   {
      communication_refresh = NO;
	  data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	  if (communication_mode == VOLUME_SCREEN)
	  {
	     uart_byte0_next = VOLUME_COM;	   
	  }	   
	  else if (communication_mode == INFORMATION_SCREEN)
	  {
	     switch (display)
		 {
            case CONFIGURATION:
 		       uart_byte0_next = GENERAL_COM;	
		    break;
 		    case DIALNORM:
		       command3 = 0x30 + dialnorm_pgm;	
		       uart_byte0_next = GENERAL_COM;	
		    break; 		
 		    case MIXLEVEL:
 		       command3 = 0x30 + mixlevel_pgm;	
		       uart_byte0_next = GENERAL_COM;	
		    break; 
 		    default: 	   
 		       uart_byte0_next = GENERAL_COM;	
		 }
	  }
	  else if (communication_mode == SOURCE_SCREEN)
	  {
	     uart_byte0_next = GENERAL_COM;
      }
	  else if (communication_mode == FAVOURITE_SCREEN)
	  {
	     uart_byte0_next = FAVOURITE_COM;
	  }
	  else if (communication_mode == LEFT_MIX_SCREEN)
	  {
		 uart_byte0_next = LEFT_MIX_COM;
	  }
	  else if (communication_mode == RIGHT_MIX_SCREEN)
	  {
		 uart_byte0_next = RIGHT_MIX_COM;
	  }
	  else if (communication_mode == SETUP_SCREEN)
	  {
		 uart_byte0_next = SETUP_COM;
	  }
	  else
	  {
		 uart_byte0_next = GENERAL_COM;
	  }
   }
}
/***************************************************************/
void UART0_transmit_counter(void)
{
   unsigned char temp =0;
 
   if (data_available0 == YES)
   {
      if (transmit_counter0 != Transmit_Counter)
	     transmit_counter0++;
	  else
	  {
	     transmit_counter0 = 0;	   //start the transmit counter
	     //uart_received0 = 0;		   //reset uart received flag
	     switch(uart_byte0)
		 {
	   	    case VOLUME_COM:		  	// F command transmission
			   if (uart_tx_data0 == 0)
			   {
			      volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chF);
			   }
			   else if (uart_tx_data0 == 2)
			   {
/* Ali-Rem Start
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				     UART0_transmit(volume_hundreds1);
//Ali-Rem End */
//Ali-Add Start
		  	   	  
				  pairSelect = RENCAppendStatusBit(7, thirtyTwoSelect, pairSelect);
		  	      debugPairSelect = pairSelect; // plo plo plo debug purposes
				  UART0_transmit(pairSelect);
//Ali-Add End
			   }
			   else if (uart_tx_data0 == 3)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_tens1);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
			   }
			   else if (uart_tx_data0 == 5)
			   {
			      UART0_transmit(chE);
			   }
			   else if (uart_tx_data0 == 6)
			   {
//Ali-Rem		  UART0_transmit(source);
			      
// PLO REM		  UART0_transmit(SDI12); //Ali-Add
				  
				  thirtyTwoMEAudioStatus = 0x05; // testing purposes.
				  UART0_transmit(thirtyTwoMEAudioStatus);
			
			   }
			   else if (uart_tx_data0 == 7)
			   {
			      UART0_transmit(input_number);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			      UART0_transmit(DOLLAR);
			   }
			   else
			   {
			      uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
			break;
		    case SETUP_COM:	 		   // setup command transmission
		  	   if (uart_tx_data0 == 0)
			   {
			      UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chL);
			   }
			   else if (uart_tx_data0 == 2)
			   {
			   	  UART0_transmit(dim_hundreds);
			   }
			   else if (uart_tx_data0 == 3)
			   {
			   	  UART0_transmit(dim_tens);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  UART0_transmit(dim_ones);
			   }
			   else if (uart_tx_data0 == 5)
			   {
			   	  UART0_transmit(chM);
			   }
			   else if (uart_tx_data0 == 6)
			   {
			   	  UART0_transmit(setup_screen_mode);
			   }
			   else if (uart_tx_data0 == 7)
			   {
			   	  UART0_transmit(chO);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			   	  UART0_transmit(output);
			   }
			   else if (uart_tx_data0 == 9)
			   {
			   	  UART0_transmit(chI);
			   }
			   else if (uart_tx_data0 == 10)
			   {
			   	  UART0_transmit(reference + 0x30);
			   }
			   else if (uart_tx_data0 == 11)
			   {
			   	  UART0_transmit(chS);
			   }
			   else if (uart_tx_data0 == 12)
			   {
			   	  UART0_transmit(speaker);
			   }
			   else if (uart_tx_data0 == 13)
			   {
			   	  UART0_transmit(chN);
			   }
			   else if (uart_tx_data0 == 14)
			   {
			   	  UART0_transmit(monitor_output);
			   }
			   else if (uart_tx_data0 == 15)
			   {
			   	  UART0_transmit(chY);
			   }
			   else if (uart_tx_data0 == 16)
			   {
			   	  UART0_transmit(cal_tens);
			   }
			   else if (uart_tx_data0 == 17)
			   {
			   	  UART0_transmit(cal_ones);
			   }
			   else if (uart_tx_data0 == 18)
			   {
			   	  UART0_transmit(chQ);
			   }
			   else if (uart_tx_data0 == 19)
			   {
			   	  UART0_transmit(dialnorm_settings);
			   }
			   else if (uart_tx_data0 == 20)
			   {
			      UART0_transmit(chZ);
			   }
			   else if (uart_tx_data0 == 21)
			   {
			      UART0_transmit(output4_settings);
			   }
			   else if (uart_tx_data0 == 22)
			   {
			   	  UART0_transmit(monitor_mode_output);
			   }
			   else if (uart_tx_data0 == 23)
			   {
			   	  UART0_transmit(DOLLAR);
			   }
			   else
			   {
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
			break;
		    default:			 // GENERAL COM
		   	   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0)
			   {
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
			   }
			   else if (uart_tx_data0 == 1)
			   {
			   	  UART0_transmit(chA);
			   }
			   else if (uart_tx_data0 == 2)
			   {
			   	  UART0_transmit(chB);
			   }
			   else if (uart_tx_data0 == 3)
			   {
			   	  UART0_transmit(chC);
			   }
			   else if (uart_tx_data0 == 4)
			   {
			   	  UART0_transmit(command3);	  // program number
			   }
			   else if (uart_tx_data0 == 5)
			   {
			   	  UART0_transmit(chE);
			   }
			   else if (uart_tx_data0 == 6)
			   {
//Ali-Rem			   	  UART0_transmit(source);
			   	  UART0_transmit(SDI12); //Ali-Add
			   }
			   else if (uart_tx_data0 == 7)
			   {
			   	  UART0_transmit(input_number);
			   }
			   else if (uart_tx_data0 == 8)
			   {
			   	  UART0_transmit(chF);
			   }
			   else if (uart_tx_data0 == 9)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				  	 UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_hundreds1);
			   }
			   else if (uart_tx_data0 == 10)
			   {
			   	  if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				  	 UART0_transmit(volume_tens1);
			   }
			   else if (uart_tx_data0 == 11)
			   {
			      if ((ramp_volume_level == YES) || (mute == YES) || ((format > PCM) && (mode == NORMAL_OPERATION))) 
				     UART0_transmit(chF);
				  else
				     UART0_transmit(volume_ones1);
			   }
			   else if (uart_tx_data0 == 12)
			   {
			   	  UART0_transmit(chG);
			   }
			   else if (uart_tx_data0 == 13)
			   {
			   	  UART0_transmit(preset);
			   }
			   else if (uart_tx_data0 == 14)
			   {
			   	  UART0_transmit(preset_selector);
			   }
			   else if (uart_tx_data0 == 15)
			   {
			   	  UART0_transmit(chP);
			   }
			   else if (uart_tx_data0 == 16)
			   {
			   	  if (mode == DOLBY_MODE)
				  {
				     temp = multi & BIT7;
					 temp = temp | NO1;
					 UART0_transmit(temp);
				  }
				  else
				     UART0_transmit(multi);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 17)
			   {
			   	  UART0_transmit(chM);
			   }
			   else if (uart_tx_data0 == 18)
			   {
			   	  UART0_transmit(mode_select);	
			   }
			   else if (uart_tx_data0 == 19)
			   {
			   	  UART0_transmit(chX);
			   }
			   else if (uart_tx_data0 == 20)
			   {
			   	  UART0_transmit(extended_bitstream_request);
			   }
			   else if (uart_tx_data0 == 21)
			   {
			   	  UART0_transmit(DOLLAR);
			   }
			   else
			   {
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
			   }
		 }
	  }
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
			//SIEMENS8_lcd_display(error);
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	//com_counter0 = 0;
	}
}
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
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

/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
   unsigned char index2=0;
   unsigned char i = 0;
   
 
   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO))
   {
      com_counter0 = 0;
	  uart_new_data_sorted0--;
	  if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND))
	  {
	     //POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
		 uart_received_POUND0 = YES;
		 rx_index_temp0 = 0;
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
      if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES))
	  {
	     uart_received_POUND0 = NO;
	   	 uart_received_DOLLAR0 = NO;
	   	 uart_sort_data0 = NO;
	   	 if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT))
		 {  
		    format1 = rx_buffer[1];
			configuration1 = rx_buffer[3];
			dialnorm1 = rx_buffer[6];
			mixlevel1 = rx_buffer[8];
			frame_rate1 = rx_buffer[10];
			data_rate1 = rx_buffer[12];
			mode_select1 = rx_buffer[17];
			if (rx_buffer[13] == chX)
			{
			   extended_bitstream_request_rec = rx_buffer[14];
			   if (extended_bitstream_request_rec == chA)
			      dolbybitstream1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chB)
			      dolbysurround1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chC)
				  centermix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chD)
				  surroundmix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chE)
				  rfovermodulation1 = rx_buffer[15];
			   //if (extended_bitstream_request_rec == chF)
			   //	begingain1 = rx_buffer[15];
			   //if (extended_bitstream_request_rec == chG)
			   //	endgain1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chH)
			      roomtype1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chI)
			      samplerate1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chJ)
				  bitdepth1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chK)
				  ltrtsurround1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chL)
			      ltrtcenter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chM)
				  stereodownmix1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chN)
				  lorocenter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chO)
				  lorosurround1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chP)
				  dolbysurroundex1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chQ)
				  dolbyheadphone1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chR)
				  adconverter1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chS)
				  dynamicrange1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chT)
				  compression1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chU)
				  originalbitstream1 = rx_buffer[15];
               if (extended_bitstream_request_rec == chV)
				  copyright1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chW)
				  dchighpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chX)
				  bandwidthlowpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chY)
			   	  lfelowpass1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chZ)
				  surround3dbattn1 = rx_buffer[15];
			   if (extended_bitstream_request_rec == chF)
				  surround90phase1 = rx_buffer[15];
				 			
            //refresh = YES;
			}
			if (mode_select1 != mode)
			{
			   uart_byte0 = SETUP_COM;
			}
			if (format1 != format)
			{
			   format = format1;
			   refresh = YES;
		    }
			if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm))
			{ // command3 is the program number
			   dialnorm = dialnorm1;
			   refresh = YES;
			}
			if (configuration1 != configuration)
			{
			   configuration = configuration1;
			   refresh = YES;
			}
			if (mixlevel1 != mixlevel)
			{
			   mixlevel = mixlevel1;
			   refresh = YES;
			}
			if (frame_rate1 != frame_rate)
			{
			   frame_rate = frame_rate1;
			   refresh = YES;
			}
			if (data_rate1 != data_rate)
			{
			   data_rate = data_rate1;
			   refresh = YES;
			}
			if (dolbybitstream1 != dolbybitstream)
			{
			   dolbybitstream = dolbybitstream1;
			   refresh = YES;
			}
   		    if (dolbysurround1 != dolbysurround)
			{
			   dolbysurround = dolbysurround1;
			   refresh = YES;
			}
			if (centermix1 != centermix)
			{
			   centermix = centermix1;
			   refresh = YES;
			}
			if (surroundmix1 != surroundmix)
			{
			   surroundmix = surroundmix1;
			   refresh = YES;
		    }
			if (rfovermodulation1 != rfovermodulation)
			{
			   rfovermodulation = rfovermodulation1;
			   refresh = YES;
			}
			if (begingain1 != begingain)
			{
			   begingain = begingain1;
			   refresh = YES;
		    }
			if (endgain1 != endgain)
			{
			   endgain = endgain1;
			   refresh = YES;
			}
			if (roomtype1 != roomtype)
			{
			   roomtype = roomtype1;
			   refresh = YES;
			}
            if (samplerate1 != samplerate)
			{
			   samplerate = samplerate1;
			   refresh = YES;
			}
			  
			if (bitdepth1 != bitdepth)
			{
			   bitdepth = bitdepth1;
			   refresh = YES;
			}	 	
			  
			if (copyright1 != copyright)
			{
			   copyright = copyright1;
			   refresh = YES;
			}
				
			if (originalbitstream1 != originalbitstream)
			{
			   originalbitstream = originalbitstream1;
			   refresh = YES;
			}
				 	 			 
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
		    }
		 }
	   
	     else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI))
		 {  
		    format1 = rx_buffer[1];
			configuration1 = rx_buffer[3];
			reference_lock = rx_buffer[5] - 0x30;
			if (format1 != format)
			{
			   format = format1;
			   refresh = YES;
			}
			if (configuration1 != configuration)
			{
			   configuration = configuration1;
			   refresh = YES;
			}
			  
			while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
		    }
		 }
			  
	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }*/
	    
         else
		 {
		    uart_received_POUND0 = NO;
	   		uart_received_DOLLAR0 = NO;
	   		uart_sort_data0 = NO;
			rx_index_temp0 = 0;
	    	while (i < RX_BUFFER)
			{
			   rx_buffer[i] = 0;
			   i++;
			}
		 }
	  }
		
	  else if (uart_received_POUND0 != YES)
	  {
	     uart_received_POUND0 = NO;
	     uart_received_DOLLAR0 = NO;
	     uart_sort_data0 = NO;
	     rx_index_temp0 = 0;
	  }
   }
}
/***************************************************************/
void UART0_com_check(void)
{
 	if (com_counter0 != Communication_Counter)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   information_refresh = YES;
	   //uart_tx_data0 = 0;
	   //uart_received_DOLLAR0 = YES;
	   SIEMENS8_lcd_display(no_com0);
	   }
} 

/***************************************************************/
void UART1_transmit_counter(void)
{
   if (data_available1 == YES)
   {
      if (transmit_counter1 != Transmit_Counter)
	     transmit_counter1++;
	  else
	  {
	     transmit_counter1 = 0;	   //start the transmit counter
	     com_counter1 = 0;
	     if (uart_byte1 == 0)
		 {
	   	    //PORTD |= 0x10; 	   	   // turn on transmit mode
	   	    UART1_transmit(sdi_data_out1);
		    uart_byte1 = 1;
		 }
	   
	     else if (uart_byte1 == 1)
		 {
	   	    if (sdi_check == 0)
		  	   UART1_transmit(SDI_BOARD_AVAILABLE);
		    else
		  	   UART1_transmit(sdi_data_out2);
		  
		    //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
		    //		;
		  
		    //wait_ms(15);
		    //PORTD &= ~0x10; 	   	   // turn off transmit mode
	        uart_byte1 = 0;
		    data_available1 = NO;
		  
		    if (sdi_check == 0)
			{
		  	   sdi_check_counter++;
		  	   if (sdi_check_counter == 10)
			   {
			      sdi_check = 1;
				  if (analog_available == YES)
				     audio_source_max = ANALOG;
				  else
				  {
				     if (aes75_enabled)
					    audio_source_max = AES75;
					 else
						audio_source_max = AES110;
				  }
				  uart_byte1 = 3;
				  sdi_available = NO;
				  if (source > audio_source_max)
				     source = audio_source_max;
			   }	
		  	}
		 }
	  }
   }
}
/****************************************************************/
unsigned char UART1_receive(void)
{
   unsigned char i;
   unsigned char dummy;
 
   /* wait for data to be recieved */
   if ((UCSR1A & 0x80) != 0) 	//RXC0 is bit 7
   {
      /* get and return received data from buffer */
	  if ((UCSR1A & 0x1C) == 0)  //Checking for Parity, Framing and Buffer Errors
	  {
	     i = UDR1;
		 uart_received1++;
		 //SIEMENS8_lcd_display(com_good);
		 com_counter1 = 0;
	  }
	  else
	  {
	     dummy = UDR1;
		 //SIEMENS8_lcd_display(error);
		 UART1_RX_RESET();			//restart UART0 receiver
	  }
   }
   	return i;
}
/****************************************************************/
void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	//uart_tx_data1++;
	}
}
/****************************************************************/
void UART1_RX_RESET(void)
{
 UCSR1B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR1B |= 0x10;			//enable RXEN
}		
/*************************************************************/
void UART1_translate(unsigned char data1)
{
   if ((data_available1 == NO) && (sdi_check == 0))
   {
      if (uart_received1 != 0)
	  {
 	     data_available1 = YES;
	     uart_received1 = 0;

   	     if ((data1 & 0xE0) != 0)
		 {
		    sdi_check = 1;	 // sdi board is available
 		    audio_source_max = SDI34;
		    sdi_available = YES;
		 }
	  }
   }
 
   else if (uart_received1 != 0)
   {
      data_available1 = YES;
	  uart_received1 = 0;
	  
	  if ((data1 & BIT6) == 0)
	  {
	     if (HD_SD == SD)
		    refresh = YES;
		 HD_SD = HD;
	  }
	  else
	  {
	   	 if (HD_SD == HD)
		 	refresh = YES;
		 HD_SD = SD;
	  }
	   
	  if ((data1 & SDI_CARRIER_MASK) == 0)
	  {
	   	 if (sdi_carrier_lock == NO)
		 	refresh = YES;
		 sdi_carrier_lock = YES;
	  }
	  else
	  {
	     if (sdi_carrier_lock == YES)
		    refresh = YES;
		 sdi_carrier_lock = NO;
	  }
	   
	  if ((data1 & SDI_AUDIO_MASK) == 0)
	  {
	  	 if (sdi_audio_lock == NO)
		 	refresh = YES;
	   	 sdi_audio_lock = YES;
	  }
	  else
	  {
	   	 if (sdi_audio_lock == YES)
		 	refresh = YES;
		 sdi_audio_lock = NO;
	  }
   }

   else
   {
      sdi_data_out2 = 0x70; 
	  if (sdi_check != 0)
	  {
        
	     if ((mode == DOLBY_MODE) && (source == ASSIGNS))
		 {
	   	    if ((assign_source == SDI12) && (assign_input == NO1))
	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	        else if ((assign_source == SDI12) && (assign_input == NO2))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((assign_source == SDI12) && (assign_input == NO3))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((assign_source == SDI12) && (assign_input == NO4))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	    else if ((assign_source == SDI34) && (assign_input == NO1))
	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO2))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO3))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((assign_source == SDI34) && (assign_input == NO4))
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
		 }
		  
	     else
		 {
	   	    if ((source == SDI12) && (input_number == NO1))
	   	  	   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	        else if ((source == SDI12) && (input_number == NO2))
	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((source == SDI12) && (input_number == NO3))
	   	  	   //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	    else if ((source == SDI12) && (input_number == NO4))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	    else if ((source == SDI34) && (input_number == NO1))
	   	       sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO2))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO3))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	    else if ((source == SDI34) && (input_number == NO4))
	   	       //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			   sdi_data_out1 = 0xF0 | SDI_SOURCE5;
		 }
	  }
 	  else
	     sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
   }
}
/***************************************************************/
void UART1_com_check(void)
{
   if (com_counter1 != Communication_Counter)
      com_counter1++;
   else
   {
      com_counter1 = 0;	   //start the com counter
	  data_available1 = YES;
	  //SIEMENS8_lcd_display(no_com0);
   }
} 