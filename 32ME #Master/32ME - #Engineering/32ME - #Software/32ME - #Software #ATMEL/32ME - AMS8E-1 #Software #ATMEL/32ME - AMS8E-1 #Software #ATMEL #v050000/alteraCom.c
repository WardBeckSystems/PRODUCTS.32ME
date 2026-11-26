#include "alteraCom.h"
static unsigned char madiChanNotActive[3];
extern unsigned char madiChanActive[];
/****************************************************************/
/*						This is for the ALTERA					*/
/****************************************************************/
void altera_init(void)
{
 PORTB |= 0x80;		  //ALTERA RESET
}
/*********************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
 PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
}
/********************************************************************
void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4)
{
 RESET_VECTOR = 0x0F;			   //assume no errors
 
 if (error1 == 0)				   //error has occurred if error1=0
 	RESET_VECTOR &= ~0x01;		   //altera0
 if (error2 == 0)				   //error has occurred if error2=0
 	RESET_VECTOR &= ~0x02;		   //altera1
 if (error3 == 0)				   //error has occurred if error3=0
 	RESET_VECTOR &= ~0x04;		   //altera2
 if (error4 == 0)				   //error has occurred if error4=0
 	RESET_VECTOR &= ~0x08;		   //altera3
}
/********************************************************************
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait_ms(100);
 wait_ms(100);
 ALTERA_IN_NORMAL_OPERATION();
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK();

unsigned char ALIGNMENT_CHECK(void)
{
 unsigned char i = 1;
 
 if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
 	i = 1;
	error_checker = 0;
	} 	 				 
 else if (error_checker != ERROR_COUNTER)
 	error_checker++;
 else
 	i = 0;					 // an error has occurred
	
 return i;
}
/*****************************************************************/
void LOAD_ALTERA(void)
{
 unsigned char index=0;
 unsigned char even=YES;
 
 while (index < ALTERA_BUFFER){
 	if (even == YES){
	   ALTERA_BUFFER_out[index] = 0x81;
	   even = NO;
	   index++;
	   }
	else{
	   ALTERA_BUFFER_out[index] = 0x7E;
	   even = YES;
	   index++;
	   }
	 }
}
/*****************************************************************/
void ALTERA_SORT(void)
{
 // 32 BITS (REG 1)	  		RESERVED
 ALTERA_BUFFER_out[0] = 0;
 ALTERA_BUFFER_out[1] = 0;
 ALTERA_BUFFER_out[2] = 0;
 ALTERA_BUFFER_out[3] = mode_select;
 
 // 32 BITS (REG 2)	  	  	RESERVED
 ALTERA_BUFFER_out[4] = 0;
 ALTERA_BUFFER_out[5] = 0;
 ALTERA_BUFFER_out[6] = 0;
 ALTERA_BUFFER_out[7] = multi_mode_active;
 
 // 32 BITS (REG 3)	  		RESERVED
 ALTERA_BUFFER_out[8] = 0;
 ALTERA_BUFFER_out[9] = 0;
 ALTERA_BUFFER_out[10] = 0;
 ALTERA_BUFFER_out[11] = multi_mode;
 
 // 32 BITS (REG 4)	  	  	RESERVED
 ALTERA_BUFFER_out[12] = 0;
 ALTERA_BUFFER_out[13] = 0;
 ALTERA_BUFFER_out[14] = 0;
 ALTERA_BUFFER_out[15] = input;
 
 // 32 BITS (REG 5)	  		RESERVED
 ALTERA_BUFFER_out[16] = 0;
 ALTERA_BUFFER_out[17] = 0;
 ALTERA_BUFFER_out[18] = 0;
 ALTERA_BUFFER_out[19] = preset_selector;
 
 // 32 BITS (REG 6)	  	  	RESERVED
 ALTERA_BUFFER_out[20] = 0;
 ALTERA_BUFFER_out[21] = 0;
 ALTERA_BUFFER_out[22] = 0;
 ALTERA_BUFFER_out[23] = stereo_mode_monitoring;
 
 // 32 BITS (REG 7)	  		MADI ACTIVE CHANNEL FLAG
 ALTERA_BUFFER_out[24] = 0x00;//reserved
 ALTERA_BUFFER_out[25] = 0x00;//reserved
 ALTERA_BUFFER_out[26] = ~madiChanActive[1];//madiChanNotActive[1];
 ALTERA_BUFFER_out[27] = ~madiChanActive[0];//madiChanNotActive[0];
 
 // 32 BITS (REG 8)	  	  	RESERVED
 ALTERA_BUFFER_out[28] = 0;
 ALTERA_BUFFER_out[29] = 0;
 ALTERA_BUFFER_out[30] = 0;
 ALTERA_BUFFER_out[31] = 0;
 
 // 32 BITS (REG 9)	  		RESERVED
 ALTERA_BUFFER_out[32] = 0;
 ALTERA_BUFFER_out[33] = 0;
 ALTERA_BUFFER_out[34] = 0;
 ALTERA_BUFFER_out[35] = 0;
 
/*Ali-Rem Start
 // 32 BITS (REG 10)	  	RESERVED
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = 0;
//Ali-Rem End */
//Ali-Add Start 
 // 32 BITS (REG 10)	  	RESERVED
 
 /* plo added for testing
 if (pairSelectP != pairSelect)
 {
  	NOP();
 }
 pairSelectP = pairSelect;
 // end of plo added*/
 
 ALTERA_BUFFER_out[36] = 0;
 ALTERA_BUFFER_out[37] = 0;
 ALTERA_BUFFER_out[38] = 0;
 ALTERA_BUFFER_out[39] = pairSelect;
//Ali-Add End 
/*Ali-Rem Start
 // 32 BITS (REG 11)	  	OUTPUT MIX
 ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
 ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
 ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
 ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
//Ali-Rem End */
//Ali-Add Start
 // 32 BITS (REG 11)	  	OUTPUT MIX
 ALTERA_BUFFER_out[40] = volume_level;	// OUT 1 GAIN
 ALTERA_BUFFER_out[41] = volume_level;	// OUT 2 GAIN
 ALTERA_BUFFER_out[42] = volume_level;	// OUT 3 GAIN
 ALTERA_BUFFER_out[43] = volume_level;	// OUT 4 GAIN
//Ali-Add End 
 // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
 ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
 ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
 ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
 
 // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
 ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
 ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
 ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
 
 // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
 ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
 ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
 
 // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
 ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
 ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
 ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
 
 // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
 ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
 ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
 ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
  
 // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
 ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
 ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
 ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
 ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
 
 // 32 BITS (REG 18)   	 	RESERVED
 if (input_type == ANALOG)
 	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
 else
 	 ALTERA_BUFFER_out[68] = calibration_data; 
 ALTERA_BUFFER_out[69] = 0;	
 ALTERA_BUFFER_out[70] = 0; 
 ALTERA_BUFFER_out[71] = output4_settings; 
 
 // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
 // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
 // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
 // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
 ALTERA_BUFFER_out[72] = (output4_settings << 7) | ((mode_select & BIT0) << 6); // RESERVED
 ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
 ALTERA_BUFFER_out[74] = (analog_sdi_3_LSB << 7) | (analog_sdi_2 << 4) | (analog_sdi_1 << 1) | mode6_aes_or_analog_input_flag; 
 ALTERA_BUFFER_out[75] = dialnorm_settings | mute_speaker_flag | mode4_flag | mode4_non_input4_select | (solo_selection & (BIT1 | BIT0)); 
 
  // 32 BITS (REG 20)   	ROUTING CONTROL 1
 // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 monitoring on/off, bit 27 PLE enable, bits 26-24 Reference
 // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 only 1 input can be set)
 // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
 // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
 ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | monitorON | BIT3 | altera_reference_input;		
 ALTERA_BUFFER_out[77] = bypass4 | bypass3 | bypass2 | bypass1 | altera_audio_input;		
 ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
 ALTERA_BUFFER_out[79] = thirtyTwoMEAudioStatus; //altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		

}
/*****************************************************************/
void ALTERA_TRANSLATE_UART0(void)
{
 // volume adjustments for monitoring MODE1
 mode_select = mode;
 if (multi_mode_active)
 	mode_select = MODE2;
	
 mode4_flag = NO;
 mode6_aes_or_analog_input_flag = NO;
 analog_sdi_4 = 3;
 analog_sdi_3_MSB = 1;
 analog_sdi_3_LSB = 0;
 analog_sdi_2 = 1;
 analog_sdi_1 = 0;
 
 if (monitor == OFF){
 	monitorON = 0;
	mode2volume = 0;
	}
 else{
 	monitorON = 0x10;
	mode2volume = volume_level;
	}
 
 
 if (mode == MODE2){
 	//mode2volume = volume_level;
	
	if (audio_monitor == 0){
 	  if (input == NO1){
	  	 volume1L = FIXED_OUTPUT_GAIN;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = FIXED_OUTPUT_GAIN;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	   else if (input == NO2){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = FIXED_OUTPUT_GAIN;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = FIXED_OUTPUT_GAIN;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	  else if (input == NO3){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = FIXED_OUTPUT_GAIN;
	  	 volume6L = 0;
	  	 volume7L = 0;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = FIXED_OUTPUT_GAIN;
	  	 volume7R = 0;
	  	 volume8R = 0;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	  else if (input == NO4){
	  	 volume1L = 0;
	  	 volume2L = 0;
	  	 volume3L = 0;
	  	 volume4L = 0;
	  	 volume5L = 0;
	  	 volume6L = 0;
	  	 volume7L = FIXED_OUTPUT_GAIN;
	  	 volume8L = 0;
	  	 volume9L = 0;
	  	 volume10L = 0;
	
	  	 volume1R = 0;
	  	 volume2R = 0;
	  	 volume3R = 0;
	  	 volume4R = 0;
	  	 volume5R = 0;
	  	 volume6R = 0;
	  	 volume7R = 0;
	  	 volume8R = FIXED_OUTPUT_GAIN;
	  	 volume9R = 0;
	  	 volume10R = 0;
	  	 }
	 }
	else if (audio_monitor == chA){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume1L = FIXED_OUTPUT_GAIN;
	   	 	volume1R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume2L = FIXED_OUTPUT_GAIN;
	   	 	volume2R = FIXED_OUTPUT_GAIN;
		 	}
	   }
	 else if (audio_monitor == chB){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume3L = FIXED_OUTPUT_GAIN;
	   	 	volume3R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume4L = FIXED_OUTPUT_GAIN;
	   	 	volume4R = FIXED_OUTPUT_GAIN;
		 	}
		}
	    
  	else if (audio_monitor == chC){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume5L = FIXED_OUTPUT_GAIN;
	   	 	volume5R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume6L = FIXED_OUTPUT_GAIN;
	   	 	volume6R = FIXED_OUTPUT_GAIN;
		 	}
		}
	else if (audio_monitor == chD){
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   if (preset_selector == LEFT){
		 	volume7L = FIXED_OUTPUT_GAIN;
	   	 	volume7R = FIXED_OUTPUT_GAIN;
		 	}
	   else if (preset_selector == RIGHT){
		 	volume8L = FIXED_OUTPUT_GAIN;
	   	 	volume8R = FIXED_OUTPUT_GAIN;
		 	}
	    }
  }
   
 else{
   //mode2volume = volume_level;
   
   if (audio_monitor == 0){		 //LoRo
 	  
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	
	   monitor_individual_channels = NO;
	   if (preset_selector == LEFT){
	   	  //volume9L = volume_level;
	   	  //volume9R = volume_level;
		  volume9L = mode2volume;
		  volume9R = mode2volume;
	   	  }
	   else if (preset_selector == RIGHT){
	   	  //volume10L = volume_level;
	   	  //volume10R = volume_level;
		  volume10L = mode2volume;
		  volume10R = mode2volume;
	   	  }
	   else{
	      //volume9L = volume_level;
	      //volume10R = volume_level;
		  volume9L = mode2volume;
		  volume10R = mode2volume;
	   	  }
	}
	
  else if (audio_monitor == chA){
  	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
										   
 	if (preset_selector == LEFT_AND_RIGHT){
	   volume1L = volume_level;
	   volume2R = volume_level;

	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	
	else if (preset_selector == LEFT_PLUS_RIGHT){
	      if (volume_level < 6){
	   	  	 volume1L = volume_level;
	   	  	 volume2L = volume_level;
		  	 }
	   	  else{
	   	  	 volume1L = volume_level - 6;
	   	  	 volume2L = volume_level - 6;
		  	 }
	      
		  if (volume_level < 6){
	   	  	 volume1R = volume_level;
	   	  	 volume2R = volume_level;
		  	 }
	   
	      else{
	   	  	 volume1R = volume_level - 6;
	   	  	 volume2R = volume_level - 6;
		  	 }
		  
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	     
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	
	else if (preset_selector == LEFT){
	   volume1L = volume_level;
	   	 volume1R = volume_level;
		 
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	   volume2L = volume_level;
	      volume2R = volume_level;
	   
	   volume1L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	 }
	
  else if (audio_monitor == chB){
 	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume3L = volume_level;
	     volume4R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	     if (volume_level < 6){
	   	  volume3L = volume_level;
	   	  volume4L = volume_level;
		  }
	   else{
	   	  volume3L = volume_level - 6;
	   	  volume4L = volume_level - 6;
		  }       
	   if (volume_level < 6){
	   	  volume3R = volume_level;
	   	  volume4R = volume_level;
		  }
	   else{
	   	  volume3R = volume_level - 6;
	   	  volume4R = volume_level - 6;
		  }
	   
	   volume1L = 0;
	   volume2L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	    volume3L = volume_level;
	     volume3R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	     volume4L = volume_level;
	      volume4R = volume_level;
	     
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	}
  else if (audio_monitor == chC){
 	if (mode == MODE1)
	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume5L = volume_level;
	      volume6R = volume_level;
	     
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	     if (volume_level < 6){
	   	    volume5L = volume_level;
	   	  	volume6L = volume_level;
		  	}
	     else{
	   	    volume5L = volume_level - 6;
	   	  	volume6L = volume_level - 6;
		  	}
	     if (volume_level < 6){
	   	    volume5R = volume_level;
	   	  	volume6R = volume_level;
		  	}
	     else{
	        volume5R = volume_level - 6;
	   	  	volume6R = volume_level - 6;
		    }
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	     volume5L = volume_level;
	     volume5R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	    volume6L = volume_level;
	     volume6R = volume_level;
	   
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume7L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume7R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
    }
  else if (audio_monitor == chD){
 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
	
	if (preset_selector == LEFT_AND_RIGHT){
	     volume7L = volume_level;
	     volume8R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT_PLUS_RIGHT){
	    if (volume_level < 6){
	   	  	 volume7L = volume_level;
	   	  	 volume8L = volume_level;
		  	 }
	      else{
	   	     volume7L = volume_level - 6;
	   	  	 volume8L = volume_level - 6;
		  	 }
	      if (volume_level < 6){
	   	     volume7R = volume_level;
	   	     volume8R = volume_level;
		  	 }
	      else{
	   	  	 volume7R = volume_level - 6;
	   	  	 volume8R = volume_level - 6;
		  	 }
		
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == LEFT){
	       volume7L = volume_level;
	      volume7R = volume_level;
	     	  
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume8L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume8R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	else if (preset_selector == RIGHT){
	     	 volume8L = volume_level;
	     volume8R = volume_level;
	    
	   volume1L = 0;
	   volume2L = 0;
	   volume3L = 0;
	   volume4L = 0;
	   volume5L = 0;
	   volume6L = 0;
	   volume7L = 0;
	   volume9L = 0;
	   volume10L = 0;
	
	   volume1R = 0;
	   volume2R = 0;
	   volume3R = 0;
	   volume4R = 0;
	   volume5R = 0;
	   volume6R = 0;
	   volume7R = 0;
	   volume9R = 0;
	   volume10R = 0;
	   }
	 }
  }

 // calibration setup
 CALIBRATION_SETUP();
 
 // input selector for CAT552
 if (mode == MODE1){
 	if (input == NO1)				 
 	   altera_audio_input = 0x01;
 	else if (input == NO2)
  	   altera_audio_input = 0x02;
 	else if (input == NO3)
 	   altera_audio_input = 0x04;
 	else if (input == NO4)
 	   altera_audio_input = 0x08;
	}
 
 else if (mode == MODE2){
 	altera_audio_input = 0;
	RAW_bitstream_format = 255;
	}
 
  // SRC bypass mode
 if (mode == MODE2){
 	bypass4 = 0;
	bypass3 = 0;
	bypass2 = 0;
	bypass1 = 0;
	}
 
 else if (mode == MODE1){
 	bypass4 = 0x80;
	bypass3 = 0x40;
	bypass2 = 0x20;
	bypass1 = 0x10;
	}
 
 	
 // reference selector
 if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
    altera_reference_input = RMCK5;		// RMCK = 101
 else
 	altera_reference_input = RMCK6;		// RMCK = 110

// monitor output selector, either L/R output or Speaker output
 if (monitor_output == SPEAKER)
 	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
 else
 	monitor_select = 0;
 
 if (mode == MODE1)
 	monitor_select = 0;			// do not allow for the speaker outputs from aes1

 if (mode == MODE2)
 	monitor_select = 0;			// do not allow for the speaker outputs from aes1
 	
 // Pro Logic enabled
 // in build 2 check if previously in pro logic if not reset 552
 // when initially in prologic
 PLE = 0;
	if (pPLEenable == YES){
	   PORTE &= ~0x04;	  // reset the DOLBY card
	   wait_us(500);
	   PORTE |= 0x04;
	   }
	
    monitor_select = 0;			// do not allow for the speaker outputs from aes1
	
	pPLEenable = NO;
	
 // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
 //if (speaker == OFF)
 	//speakerON = 0;
 //else
 	//speakerON = 0x10;
 
/* if (monitor == OFF){
 	monitorON = 0;
	//mode2volume = 0;
 else{
 	monitorON = 0x10;
	//mode2volume = 0;
	}
*/
	
 // Speaker on or off
 if (speaker_enabled == NO)
 	mute_speaker_flag |= BIT4;
 else
    mute_speaker_flag &= ~BIT4;
	
 // Outputs variable or fixed
 if (output == FIXED){
 	output1 = FIXED_OUTPUT_GAIN;
	output2 = FIXED_OUTPUT_GAIN;
	output3 = FIXED_OUTPUT_GAIN;
	output4 = FIXED_OUTPUT_GAIN;
	}
 else if (output == VARIABLE){
 	   output1 = volume_level;
 	   output2 = volume_level;
 	   output3 = volume_level;
 	   output4 = volume_level;
	}
 
 // Voice Over enabled
 VoiceoverEnable = 0;
 swap = 0;
 DimEnable = UNITY_DIM_GAIN;
	  
 // dialnorm enabled
 if (dialnorm_enabled == YES)
 	//dialnorm_settings = (0xFF) & (BIT5);
	//dialnorm_settings = BIT5;
	dialnorm_settings = 0;
 else
 	 //dialnorm_settings = (0xFF) & (BIT7 | BIT6 | BIT5);
	 dialnorm_settings = 0xE0;
	 			
 // source type selector for AES inputs
 if (mode == MODE1){
 	CS8416_write4(0x01,0x14); // send to address 1
	if (monitor_individual_channels == YES){
	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	   output1 = 0;
 	   output2 = 0;
 	   output3 = 0;
 	   output4 = 0;
 	   }
	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
 	   altera_aes4_input = 0x0E;
	   altera_aes3_input_MSB = 0x01;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x28;
	   altera_aes1_input = 0x04;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
 	   altera_aes4_input = 0x06;
	   altera_aes3_input_MSB = 0x00;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x08;
	   altera_aes1_input = 0x00;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;		 
	   	  altera_aes2_input = 0x08;			 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x00;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   }
	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
 	   demuxselect = 0x20;
	   demux12select = 0x00;
	   //altera_audio_input = 0x01;
	   
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;		 
	   	  altera_aes2_input = 0x08;			 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x00;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   }
    else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   if (input == NO1)				 
 	   	  altera_audio_input = 0x01;
 	   else if (input == NO2)
  	   		altera_audio_input = 0x02;
 	   else if (input == NO3)
 	   		altera_audio_input = 0x04;
 	   else if (input == NO4)
 	   		altera_audio_input = 0x08;
	
	   
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;	   		 //AES4
		  altera_aes3_input_MSB = 0x00;		 //AES3
		  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;	   		 //AES2
		  altera_aes1_input = 0x00;			 //AES1
		  }
	   else{
	   	  altera_aes4_input = 0x02;			 //AES2
		  altera_aes3_input_MSB = 0x00;		 //AES1
		  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x18;	   		 //AES4
		  altera_aes1_input = 0x02;			 //AES3
		  }*/
	   
	   } 	
	}
  else if (mode == MODE2){
 	CS8416_write4(0x01,0x14); // send to address 1
	if ((input_type == AES75) || (input_type == SET1_AES75)){
 	   altera_aes4_input = 0x0E;
	   altera_aes3_input_MSB = 0x01;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x28;
	   altera_aes1_input = 0x04;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == AES110) || (input_type == SET1_AES110)){
 	   altera_aes4_input = 0x06;
	   altera_aes3_input_MSB = 0x00;
	   altera_aes3_input_LSB = 0x80;
	   altera_aes2_input = 0x08;
	   altera_aes1_input = 0x00;
	   demuxselect = 0;
	   demux12select = 0;
	   }
    else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   }
	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
 	   demuxselect = 0x20;
	   demux12select = 0x00;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   }
    else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
 	   demuxselect = 0x20;
	   demux12select = 0x40;
	   //altera_audio_input = 0x01;
	   altera_audio_input = 0;
	   /*if ((input == NO1) || (input == NO2)){
	   	  altera_aes4_input = 0x06;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x80;
	   	  altera_aes2_input = 0x08;
	   	  altera_aes1_input = 0x00;
	   	  }
	   else{
	   	  altera_aes4_input = 0x00;
	   	  altera_aes3_input_MSB = 0x00;
	   	  altera_aes3_input_LSB = 0x40;
	   	  altera_aes2_input = 0x10;
	   	  altera_aes1_input = 0x03;
	   	  }*/
	   } 	
	}  
}
/*****************************************************************/
// This is a multi byte write routine to the ALTERA that also reads
// data at the same time from the ALTERA.

void ALTERA_read_write(void)
{
 unsigned char index = 0;
 
 ALTERA_FSYNCH_HIGH;
 
 while (index < ALTERA_BUFFER){
 	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
 	   index++;
	   }
}
/*****************************************************************/
// Call this routine to write data to the ALTERA one bit at a time.
// The number of bit shifted in are limited by constant BIT_COUNTER.
// MSB is shifted out first.
// e.g. write_data(DIP_SWITCHES);
 
unsigned char ALTERA_read_write_data(unsigned char data_out)
{
 unsigned char i, data_in = 0;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
 {
  if ((data_out & 0x80) == 0)
  	 ALTERA_WRITE_LOW;		   	  // send 0 for data
  else
  	 ALTERA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place
  
  ALTERA_CLOCK_HIGH;
  
  data_in = data_in << 1;	 	  // left shift 1 place
  
  if ((DATA_READ) != 0)
  	 data_in |= 0x01;  	 		  // received 1 for data
  else
  	 data_in &= ~0x01;			  // received 0 for data
  
  ALTERA_CLOCK_LOW;
  
  ALTERA_FSYNCH_LOW;
  
   }

 return data_in;
}

/****************************************************************/
/* Desc: Routine writes parallel control data to the Altera
/*
/*
/*
/****************************************************************/
void alteraWriteParallelControlData(unsigned int data)
{
 	 if (data == 0)
	 {
	  	PORTC &= 0xF7;
		test = 0; 
	 }
	 else
	 {
	 	 PORTC|= 0X08;
		 test = 1;
	 }
	 
	 // test for changes in state for 32 channel group select
	 if (test != ptest)
	 {
	  	NOP();
	 }
	 
	 ptest = test;
}





/******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/