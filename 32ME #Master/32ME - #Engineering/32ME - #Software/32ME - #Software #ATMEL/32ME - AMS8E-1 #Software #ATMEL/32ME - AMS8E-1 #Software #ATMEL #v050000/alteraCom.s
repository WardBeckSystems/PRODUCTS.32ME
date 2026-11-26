	.module alteraCom.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\alteraCom.c
	.dbfunc e altera_init _altera_init fV
	.even
_altera_init::
	.dbline -1
	.dbline 8
; #include "alteraCom.h"
; static unsigned char madiChanNotActive[3];
; extern unsigned char madiChanActive[];
; /****************************************************************/
; /*						This is for the ALTERA					*/
; /****************************************************************/
; void altera_init(void)
; {
	.dbline 9
;  PORTB |= 0x80;		  //ALTERA RESET
	sbi 0x18,7
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_NORMAL_OPERATION _ALTERA_IN_NORMAL_OPERATION fV
	.even
_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 13
; }
; /*********************************************************************/
; void ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 14
;  PORTB &= ~0x80;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
	cbi 0x18,7
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_IN_RESET _ALTERA_IN_RESET fV
	.even
_ALTERA_IN_RESET::
	.dbline -1
	.dbline 17
;  }
; void ALTERA_IN_RESET(void)
; {
	.dbline 18
;  PORTB |= 0x80;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
	sbi 0x18,7
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_DETECTED_ALTERA_IN_NORMAL_OPERATION _CD_DETECTED_ALTERA_IN_NORMAL_OPERATION fV
	.even
_CD_DETECTED_ALTERA_IN_NORMAL_OPERATION::
	.dbline -1
	.dbline 21
; }
; void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
; {
	.dbline 22
;  PORTB |= 0x20;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
	sbi 0x18,5
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CD_NOT_DETECTED_ALTERA_IN_RESET _CD_NOT_DETECTED_ALTERA_IN_RESET fV
	.even
_CD_NOT_DETECTED_ALTERA_IN_RESET::
	.dbline -1
	.dbline 25
; }
; void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
; {
	.dbline 26
;  PORTB &= ~0x20;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
	cbi 0x18,5
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e RESET_VECTOR_init _RESET_VECTOR_init fV
	.even
_RESET_VECTOR_init::
	.dbline -1
	.dbline 29
; }
; void RESET_VECTOR_init(void)
; {
	.dbline 30
;  PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
	in R24,0x15
	andi R24,240
	out 0x15,R24
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e CONFIGURE_ALTERA _CONFIGURE_ALTERA fV
	.even
_CONFIGURE_ALTERA::
	.dbline -1
	.dbline 60
; }
; /********************************************************************
; void TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4)
; {
;  RESET_VECTOR = 0x0F;			   //assume no errors
;  
;  if (error1 == 0)				   //error has occurred if error1=0
;  	RESET_VECTOR &= ~0x01;		   //altera0
;  if (error2 == 0)				   //error has occurred if error2=0
;  	RESET_VECTOR &= ~0x02;		   //altera1
;  if (error3 == 0)				   //error has occurred if error3=0
;  	RESET_VECTOR &= ~0x04;		   //altera2
;  if (error4 == 0)				   //error has occurred if error4=0
;  	RESET_VECTOR &= ~0x08;		   //altera3
; }
; /********************************************************************
; //	data1 = the current status of the REGISTER to be modified
; //  mask = the bits within the register not to be modified
; //  returns the modified value of the REGISTER with RESET_VECTOR
; //  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);
; 
; unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
; {
;  data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
;  
;  return data1;
; }
; /*********************************************************************/
; void CONFIGURE_ALTERA(void)
; {
	.dbline 61
;  ALTERA_IN_RESET();
	xcall _ALTERA_IN_RESET
	.dbline 62
;  CD_NOT_DETECTED_ALTERA_IN_RESET();
	xcall _CD_NOT_DETECTED_ALTERA_IN_RESET
	.dbline 64
;  //RESET_VECTOR_init();
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 65
;  wait_ms(100);
	ldi R16,100
	ldi R17,0
	xcall _wait_ms
	.dbline 66
;  ALTERA_IN_NORMAL_OPERATION();
	xcall _ALTERA_IN_NORMAL_OPERATION
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALIGNMENT_CHECK _ALIGNMENT_CHECK fc
;              i -> R16
	.even
_ALIGNMENT_CHECK::
	.dbline -1
	.dbline 74
; }
; /*********************************************************************/
; // data = the current status of the REGISTER that contains the ALIGNMENT DATA
; // returns the 1 if data is correct, 0 if incorrect
; // e.g. ERROR=ALIGNMENT_CHECK();
; 
; unsigned char ALIGNMENT_CHECK(void)
; {
	.dbline 75
;  unsigned char i = 1;
	ldi R16,1
	.dbline 77
;  
;  if ((ALTERA_BUFFER_in[0] == ALIGNED_DATA0) && (ALTERA_BUFFER_in[1] == ALIGNED_DATA1) && (ALTERA_BUFFER_in[2] == ALIGNED_DATA2) && (ALTERA_BUFFER_in[3] == ALIGNED_DATA3)){
	lds R24,_ALTERA_BUFFER_in
	cpi R24,86
	brne L9
X0:
	lds R24,_ALTERA_BUFFER_in+1
	cpi R24,50
	brne L9
X1:
	lds R24,_ALTERA_BUFFER_in+2
	cpi R24,48
	brne L9
X2:
	lds R24,_ALTERA_BUFFER_in+3
	cpi R24,49
	brne L9
X3:
	.dbline 77
	.dbline 78
;  	i = 1;
	.dbline 79
; 	error_checker = 0;
	clr R2
	sts _error_checker,R2
	.dbline 80
; 	} 	 				 
	xjmp L10
L9:
	.dbline 81
;  else if (error_checker != ERROR_COUNTER)
	lds R24,_error_checker
	cpi R24,200
	breq L14
X4:
	.dbline 82
;  	error_checker++;
	subi R24,255    ; addi 1
	sts _error_checker,R24
	xjmp L15
L14:
	.dbline 84
;  else
;  	i = 0;					 // an error has occurred
	clr R16
L15:
L10:
	.dbline 86
; 	
;  return i;
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e LOAD_ALTERA _LOAD_ALTERA fV
;           even -> R18
;          index -> R16
	.even
_LOAD_ALTERA::
	.dbline -1
	.dbline 90
; }
; /*****************************************************************/
; void LOAD_ALTERA(void)
; {
	.dbline 91
;  unsigned char index=0;
	clr R16
	.dbline 92
;  unsigned char even=YES;
	ldi R18,1
	xjmp L18
L17:
	.dbline 94
;  
;  while (index < ALTERA_BUFFER){
	.dbline 95
;  	if (even == YES){
	cpi R18,1
	brne L20
X5:
	.dbline 95
	.dbline 96
; 	   ALTERA_BUFFER_out[index] = 0x81;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,129
	std z+0,R24
	.dbline 97
; 	   even = NO;
	clr R18
	.dbline 98
; 	   index++;
	inc R16
	.dbline 99
; 	   }
	xjmp L21
L20:
	.dbline 100
; 	else{
	.dbline 101
; 	   ALTERA_BUFFER_out[index] = 0x7E;
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R16
	clr R31
	add R30,R24
	adc R31,R25
	ldi R24,126
	std z+0,R24
	.dbline 102
; 	   even = YES;
	ldi R18,1
	.dbline 103
; 	   index++;
	inc R16
	.dbline 104
; 	   }
L21:
	.dbline 105
; 	 }
L18:
	.dbline 94
	cpi R16,80
	brlo L17
X6:
	.dbline -2
L16:
	.dbline 0 ; func end
	ret
	.dbsym r even 18 c
	.dbsym r index 16 c
	.dbend
	.dbfunc e ALTERA_SORT _ALTERA_SORT fV
	.even
_ALTERA_SORT::
	.dbline -1
	.dbline 109
; }
; /*****************************************************************/
; void ALTERA_SORT(void)
; {
	.dbline 111
;  // 32 BITS (REG 1)	  		RESERVED
;  ALTERA_BUFFER_out[0] = 0;
	clr R2
	sts _ALTERA_BUFFER_out,R2
	.dbline 112
;  ALTERA_BUFFER_out[1] = 0;
	sts _ALTERA_BUFFER_out+1,R2
	.dbline 113
;  ALTERA_BUFFER_out[2] = 0;
	sts _ALTERA_BUFFER_out+2,R2
	.dbline 114
;  ALTERA_BUFFER_out[3] = mode_select;
	lds R2,_mode_select
	sts _ALTERA_BUFFER_out+3,R2
	.dbline 117
;  
;  // 32 BITS (REG 2)	  	  	RESERVED
;  ALTERA_BUFFER_out[4] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+4,R2
	.dbline 118
;  ALTERA_BUFFER_out[5] = 0;
	sts _ALTERA_BUFFER_out+5,R2
	.dbline 119
;  ALTERA_BUFFER_out[6] = 0;
	sts _ALTERA_BUFFER_out+6,R2
	.dbline 120
;  ALTERA_BUFFER_out[7] = multi_mode_active;
	lds R2,_multi_mode_active
	sts _ALTERA_BUFFER_out+7,R2
	.dbline 123
;  
;  // 32 BITS (REG 3)	  		RESERVED
;  ALTERA_BUFFER_out[8] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+8,R2
	.dbline 124
;  ALTERA_BUFFER_out[9] = 0;
	sts _ALTERA_BUFFER_out+9,R2
	.dbline 125
;  ALTERA_BUFFER_out[10] = 0;
	sts _ALTERA_BUFFER_out+10,R2
	.dbline 126
;  ALTERA_BUFFER_out[11] = multi_mode;
	lds R2,_multi_mode
	sts _ALTERA_BUFFER_out+11,R2
	.dbline 129
;  
;  // 32 BITS (REG 4)	  	  	RESERVED
;  ALTERA_BUFFER_out[12] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+12,R2
	.dbline 130
;  ALTERA_BUFFER_out[13] = 0;
	sts _ALTERA_BUFFER_out+13,R2
	.dbline 131
;  ALTERA_BUFFER_out[14] = 0;
	sts _ALTERA_BUFFER_out+14,R2
	.dbline 132
;  ALTERA_BUFFER_out[15] = input;
	lds R2,_input
	sts _ALTERA_BUFFER_out+15,R2
	.dbline 135
;  
;  // 32 BITS (REG 5)	  		RESERVED
;  ALTERA_BUFFER_out[16] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+16,R2
	.dbline 136
;  ALTERA_BUFFER_out[17] = 0;
	sts _ALTERA_BUFFER_out+17,R2
	.dbline 137
;  ALTERA_BUFFER_out[18] = 0;
	sts _ALTERA_BUFFER_out+18,R2
	.dbline 138
;  ALTERA_BUFFER_out[19] = preset_selector;
	lds R2,_preset_selector
	sts _ALTERA_BUFFER_out+19,R2
	.dbline 141
;  
;  // 32 BITS (REG 6)	  	  	RESERVED
;  ALTERA_BUFFER_out[20] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+20,R2
	.dbline 142
;  ALTERA_BUFFER_out[21] = 0;
	sts _ALTERA_BUFFER_out+21,R2
	.dbline 143
;  ALTERA_BUFFER_out[22] = 0;
	sts _ALTERA_BUFFER_out+22,R2
	.dbline 144
;  ALTERA_BUFFER_out[23] = stereo_mode_monitoring;
	lds R2,_stereo_mode_monitoring
	sts _ALTERA_BUFFER_out+23,R2
	.dbline 147
;  
;  // 32 BITS (REG 7)	  		MADI ACTIVE CHANNEL FLAG
;  ALTERA_BUFFER_out[24] = 0x00;//reserved
	clr R2
	sts _ALTERA_BUFFER_out+24,R2
	.dbline 148
;  ALTERA_BUFFER_out[25] = 0x00;//reserved
	sts _ALTERA_BUFFER_out+25,R2
	.dbline 149
;  ALTERA_BUFFER_out[26] = ~madiChanActive[1];//madiChanNotActive[1];
	lds R2,_madiChanActive+1
	com R2
	sts _ALTERA_BUFFER_out+26,R2
	.dbline 150
;  ALTERA_BUFFER_out[27] = ~madiChanActive[0];//madiChanNotActive[0];
	lds R2,_madiChanActive
	com R2
	sts _ALTERA_BUFFER_out+27,R2
	.dbline 153
;  
;  // 32 BITS (REG 8)	  	  	RESERVED
;  ALTERA_BUFFER_out[28] = 0;
	clr R2
	sts _ALTERA_BUFFER_out+28,R2
	.dbline 154
;  ALTERA_BUFFER_out[29] = 0;
	sts _ALTERA_BUFFER_out+29,R2
	.dbline 155
;  ALTERA_BUFFER_out[30] = 0;
	sts _ALTERA_BUFFER_out+30,R2
	.dbline 156
;  ALTERA_BUFFER_out[31] = 0;
	sts _ALTERA_BUFFER_out+31,R2
	.dbline 159
;  
;  // 32 BITS (REG 9)	  		RESERVED
;  ALTERA_BUFFER_out[32] = 0;
	sts _ALTERA_BUFFER_out+32,R2
	.dbline 160
;  ALTERA_BUFFER_out[33] = 0;
	sts _ALTERA_BUFFER_out+33,R2
	.dbline 161
;  ALTERA_BUFFER_out[34] = 0;
	sts _ALTERA_BUFFER_out+34,R2
	.dbline 162
;  ALTERA_BUFFER_out[35] = 0;
	sts _ALTERA_BUFFER_out+35,R2
	.dbline 182
;  
; /*Ali-Rem Start
;  // 32 BITS (REG 10)	  	RESERVED
;  ALTERA_BUFFER_out[36] = 0;
;  ALTERA_BUFFER_out[37] = 0;
;  ALTERA_BUFFER_out[38] = 0;
;  ALTERA_BUFFER_out[39] = 0;
; //Ali-Rem End */
; //Ali-Add Start 
;  // 32 BITS (REG 10)	  	RESERVED
;  
;  /* plo added for testing
;  if (pairSelectP != pairSelect)
;  {
;   	NOP();
;  }
;  pairSelectP = pairSelect;
;  // end of plo added*/
;  
;  ALTERA_BUFFER_out[36] = 0;
	sts _ALTERA_BUFFER_out+36,R2
	.dbline 183
;  ALTERA_BUFFER_out[37] = 0;
	sts _ALTERA_BUFFER_out+37,R2
	.dbline 184
;  ALTERA_BUFFER_out[38] = 0;
	sts _ALTERA_BUFFER_out+38,R2
	.dbline 185
;  ALTERA_BUFFER_out[39] = pairSelect;
	lds R2,_pairSelect
	sts _ALTERA_BUFFER_out+39,R2
	.dbline 196
; //Ali-Add End 
; /*Ali-Rem Start
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = output1;	// OUT 1 GAIN
;  ALTERA_BUFFER_out[41] = output2;	// OUT 2 GAIN
;  ALTERA_BUFFER_out[42] = output3;	// OUT 3 GAIN
;  ALTERA_BUFFER_out[43] = output4;	// OUT 4 GAIN
; //Ali-Rem End */
; //Ali-Add Start
;  // 32 BITS (REG 11)	  	OUTPUT MIX
;  ALTERA_BUFFER_out[40] = volume_level;	// OUT 1 GAIN
	lds R2,_volume_level
	sts _ALTERA_BUFFER_out+40,R2
	.dbline 197
;  ALTERA_BUFFER_out[41] = volume_level;	// OUT 2 GAIN
	sts _ALTERA_BUFFER_out+41,R2
	.dbline 198
;  ALTERA_BUFFER_out[42] = volume_level;	// OUT 3 GAIN
	sts _ALTERA_BUFFER_out+42,R2
	.dbline 199
;  ALTERA_BUFFER_out[43] = volume_level;	// OUT 4 GAIN
	sts _ALTERA_BUFFER_out+43,R2
	.dbline 202
; //Ali-Add End 
;  // 32 BITS (REG 12)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[44] = volume1L;	// CH 1 MIX GAIN
	lds R2,_volume1L
	sts _ALTERA_BUFFER_out+44,R2
	.dbline 203
;  ALTERA_BUFFER_out[45] = volume2L;  // CH 2 MIX GAIN
	lds R2,_volume2L
	sts _ALTERA_BUFFER_out+45,R2
	.dbline 204
;  ALTERA_BUFFER_out[46] = volume3L;  // CH 3 MIX GAIN
	lds R2,_volume3L
	sts _ALTERA_BUFFER_out+46,R2
	.dbline 205
;  ALTERA_BUFFER_out[47] = volume4L;  // CH 4 MIX GAIN
	lds R2,_volume4L
	sts _ALTERA_BUFFER_out+47,R2
	.dbline 208
;  
;  // 32 BITS (REG 13)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[48] = volume5L;	// CH 5 MIX GAIN
	lds R2,_volume5L
	sts _ALTERA_BUFFER_out+48,R2
	.dbline 209
;  ALTERA_BUFFER_out[49] = volume6L;  // CH 6 MIX GAIN
	lds R2,_volume6L
	sts _ALTERA_BUFFER_out+49,R2
	.dbline 210
;  ALTERA_BUFFER_out[50] = volume7L;  // CH 7 MIX GAIN
	lds R2,_volume7L
	sts _ALTERA_BUFFER_out+50,R2
	.dbline 211
;  ALTERA_BUFFER_out[51] = volume8L;  // CH 8 MIX GAIN
	lds R2,_volume8L
	sts _ALTERA_BUFFER_out+51,R2
	.dbline 214
;  
;  // 32 BITS (REG 14)	   	LEFT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[52] = volume9L;	// CH 9 MIX GAIN
	lds R2,_volume9L
	sts _ALTERA_BUFFER_out+52,R2
	.dbline 215
;  ALTERA_BUFFER_out[53] = volume10L; // CH 10 MIX GAIN
	lds R2,_volume10L
	sts _ALTERA_BUFFER_out+53,R2
	.dbline 216
;  ALTERA_BUFFER_out[54] = VoiceoverEnable; // VOICE OVER GAIN
	lds R2,_VoiceoverEnable
	sts _ALTERA_BUFFER_out+54,R2
	.dbline 217
;  ALTERA_BUFFER_out[55] = DimEnable; // MAIN PROGRAM DIM GAIN
	lds R2,_DimEnable
	sts _ALTERA_BUFFER_out+55,R2
	.dbline 220
;  
;  // 32 BITS (REG 15)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[56] = volume1R;  // CH 1 MIX GAIN
	lds R2,_volume1R
	sts _ALTERA_BUFFER_out+56,R2
	.dbline 221
;  ALTERA_BUFFER_out[57] = volume2R;	// CH 2 MIX GAIN
	lds R2,_volume2R
	sts _ALTERA_BUFFER_out+57,R2
	.dbline 222
;  ALTERA_BUFFER_out[58] = volume3R;  // CH 3 MIX GAIN
	lds R2,_volume3R
	sts _ALTERA_BUFFER_out+58,R2
	.dbline 223
;  ALTERA_BUFFER_out[59] = volume4R;  // CH 4 MIX GAIN
	lds R2,_volume4R
	sts _ALTERA_BUFFER_out+59,R2
	.dbline 226
;  
;  // 32 BITS (REG 16)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[60] = volume5R;  // CH 5 MIX GAIN
	lds R2,_volume5R
	sts _ALTERA_BUFFER_out+60,R2
	.dbline 227
;  ALTERA_BUFFER_out[61] = volume6R;  // CH 6 MIX GAIN
	lds R2,_volume6R
	sts _ALTERA_BUFFER_out+61,R2
	.dbline 228
;  ALTERA_BUFFER_out[62] = volume7R;  // CH 7 MIX GAIN
	lds R2,_volume7R
	sts _ALTERA_BUFFER_out+62,R2
	.dbline 229
;  ALTERA_BUFFER_out[63] = volume8R;  // CH 8 MIX GAIN
	lds R2,_volume8R
	sts _ALTERA_BUFFER_out+63,R2
	.dbline 232
;   
;  // 32 BITS (REG 17)	   	RIGHT SPEAKER MONITOR OUTPUT
;  ALTERA_BUFFER_out[64] = volume9R;  // CH 9 MIX GAIN
	lds R2,_volume9R
	sts _ALTERA_BUFFER_out+64,R2
	.dbline 233
;  ALTERA_BUFFER_out[65] = volume10R; // CH 10 MIX GAIN
	lds R2,_volume10R
	sts _ALTERA_BUFFER_out+65,R2
	.dbline 234
;  ALTERA_BUFFER_out[66] = 0; // CH X MIX GAIN
	clr R2
	sts _ALTERA_BUFFER_out+66,R2
	.dbline 235
;  ALTERA_BUFFER_out[67] = mode2volume; // MODE 2 VOLUME LEVEL
	lds R2,_mode2volume
	sts _ALTERA_BUFFER_out+67,R2
	.dbline 238
;  
;  // 32 BITS (REG 18)   	 	RESERVED
;  if (input_type == ANALOG)
	lds R24,_input_type
	cpi R24,3
	brne L91
X7:
	.dbline 239
;  	ALTERA_BUFFER_out[68] = ANALOG_CALIBRATION; 
	ldi R24,7
	sts _ALTERA_BUFFER_out+68,R24
	xjmp L92
L91:
	.dbline 241
;  else
;  	 ALTERA_BUFFER_out[68] = calibration_data; 
	lds R2,_calibration_data
	sts _ALTERA_BUFFER_out+68,R2
L92:
	.dbline 242
;  ALTERA_BUFFER_out[69] = 0;	
	clr R2
	sts _ALTERA_BUFFER_out+69,R2
	.dbline 243
;  ALTERA_BUFFER_out[70] = 0; 
	sts _ALTERA_BUFFER_out+70,R2
	.dbline 244
;  ALTERA_BUFFER_out[71] = output4_settings; 
	lds R2,_output4_settings
	sts _ALTERA_BUFFER_out+71,R2
	.dbline 250
;  
;  // 32 BITS (REG 19)   	 	ROUTING CONTROL 2
;  // [73] bit 4-2 analog-sdi input to 8416-4, bit 1-0 analog-sdi input to 8416-3 MSB
;  // [74] bit 7 LSB analog-sdi to 8416-3, bit 6-4 analog-sdi input to 8416-2, bit 3-1 analog-sdi input to 8416-1, bit 0 mode6 aes or analog input flag
;  // [75] bit 7-5 dialnorm settings (111 disable, 001 enable), bit 4 mute flag, bit 3 mode4 flag, bit 2 non-input 4 flag for mode 4, bit 1-0 solo selection
;  ALTERA_BUFFER_out[72] = (output4_settings << 7) | ((mode_select & BIT0) << 6); // RESERVED
	lds R24,_mode_select
	andi R24,1
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R24
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	or R2,R24
	sts _ALTERA_BUFFER_out+72,R2
	.dbline 251
;  ALTERA_BUFFER_out[73] = (analog_sdi_4 << 2) | (analog_sdi_3_MSB);
	lds R2,_analog_sdi_3_MSB
	lds R3,_analog_sdi_4
	lsl R3
	lsl R3
	or R3,R2
	sts _ALTERA_BUFFER_out+73,R3
	.dbline 252
;  ALTERA_BUFFER_out[74] = (analog_sdi_3_LSB << 7) | (analog_sdi_2 << 4) | (analog_sdi_1 << 1) | mode6_aes_or_analog_input_flag; 
	lds R24,_analog_sdi_2
	andi R24,#0x0F
	swap R24
	lds R2,_analog_sdi_3_LSB
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	lsl R2
	or R2,R24
	lds R3,_analog_sdi_1
	lsl R3
	or R2,R3
	lds R3,_mode6_aes_or_analog_input_flag
	or R2,R3
	sts _ALTERA_BUFFER_out+74,R2
	.dbline 253
;  ALTERA_BUFFER_out[75] = dialnorm_settings | mute_speaker_flag | mode4_flag | mode4_non_input4_select | (solo_selection & (BIT1 | BIT0)); 
	lds R2,_mute_speaker_flag
	lds R3,_dialnorm_settings
	or R3,R2
	lds R2,_mode4_flag
	or R3,R2
	lds R2,_mode4_non_input4_select
	or R3,R2
	lds R24,_solo_selection
	andi R24,3
	or R3,R24
	sts _ALTERA_BUFFER_out+75,R3
	.dbline 260
;  
;   // 32 BITS (REG 20)   	ROUTING CONTROL 1
;  // [76] bit 31 monitor out, bit 30 demux 1/2 select, bit 29 demux select, bit 28 monitoring on/off, bit 27 PLE enable, bits 26-24 Reference
;  // [77] bits 23-20 SRC bypass(=1), bits 19-16 CAT552 input(=1 only 1 input can be set)
;  // [78] bit 15 Swap (activated by voiceover), 14-12 Ref, 11-9 AES4, 8 MSB AES3)
;  // [79] bits 7-6 AES3, 5-3 AES2, 2-0 AES1
;  ALTERA_BUFFER_out[76] = monitor_select | demux12select | demuxselect | monitorON | BIT3 | altera_reference_input;		
	lds R2,_demux12select
	lds R24,_monitor_select
	or R24,R2
	lds R2,_demuxselect
	or R24,R2
	lds R2,_monitorON
	or R24,R2
	ori R24,8
	lds R2,_altera_reference_input
	or R24,R2
	sts _ALTERA_BUFFER_out+76,R24
	.dbline 261
;  ALTERA_BUFFER_out[77] = bypass4 | bypass3 | bypass2 | bypass1 | altera_audio_input;		
	lds R2,_bypass3
	lds R3,_bypass4
	or R3,R2
	lds R2,_bypass2
	or R3,R2
	lds R2,_bypass1
	or R3,R2
	lds R2,_altera_audio_input
	or R3,R2
	sts _ALTERA_BUFFER_out+77,R3
	.dbline 262
;  ALTERA_BUFFER_out[78] = swap | 0x40 | altera_aes4_input | altera_aes3_input_MSB;		
	lds R2,_altera_aes4_input
	lds R24,_swap
	ori R24,64
	or R24,R2
	lds R2,_altera_aes3_input_MSB
	or R24,R2
	sts _ALTERA_BUFFER_out+78,R24
	.dbline 263
;  ALTERA_BUFFER_out[79] = thirtyTwoMEAudioStatus; //altera_aes3_input_LSB | altera_aes2_input | altera_aes1_input; 		
	lds R2,_thirtyTwoMEAudioStatus
	sts _ALTERA_BUFFER_out+79,R2
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e ALTERA_TRANSLATE_UART0 _ALTERA_TRANSLATE_UART0 fV
	.even
_ALTERA_TRANSLATE_UART0::
	st -y,R20
	.dbline -1
	.dbline 268
; 
; }
; /*****************************************************************/
; void ALTERA_TRANSLATE_UART0(void)
; {
	.dbline 270
;  // volume adjustments for monitoring MODE1
;  mode_select = mode;
	lds R2,_mode
	sts _mode_select,R2
	.dbline 271
;  if (multi_mode_active)
	lds R2,_multi_mode_active
	tst R2
	breq L107
X8:
	.dbline 272
;  	mode_select = MODE2;
	ldi R24,2
	sts _mode_select,R24
L107:
	.dbline 274
; 	
;  mode4_flag = NO;
	clr R2
	sts _mode4_flag,R2
	.dbline 275
;  mode6_aes_or_analog_input_flag = NO;
	sts _mode6_aes_or_analog_input_flag,R2
	.dbline 276
;  analog_sdi_4 = 3;
	ldi R24,3
	sts _analog_sdi_4,R24
	.dbline 277
;  analog_sdi_3_MSB = 1;
	ldi R24,1
	sts _analog_sdi_3_MSB,R24
	.dbline 278
;  analog_sdi_3_LSB = 0;
	sts _analog_sdi_3_LSB,R2
	.dbline 279
;  analog_sdi_2 = 1;
	sts _analog_sdi_2,R24
	.dbline 280
;  analog_sdi_1 = 0;
	sts _analog_sdi_1,R2
	.dbline 282
;  
;  if (monitor == OFF){
	lds R2,_monitor
	tst R2
	brne L109
X9:
	.dbline 282
	.dbline 283
;  	monitorON = 0;
	clr R2
	sts _monitorON,R2
	.dbline 284
; 	mode2volume = 0;
	sts _mode2volume,R2
	.dbline 285
; 	}
	xjmp L110
L109:
	.dbline 286
;  else{
	.dbline 287
;  	monitorON = 0x10;
	ldi R24,16
	sts _monitorON,R24
	.dbline 288
; 	mode2volume = volume_level;
	lds R2,_volume_level
	sts _mode2volume,R2
	.dbline 289
; 	}
L110:
	.dbline 292
;  
;  
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X120
	xjmp L111
X120:
X10:
	.dbline 292
	.dbline 295
;  	//mode2volume = volume_level;
; 	
; 	if (audio_monitor == 0){
	lds R2,_audio_monitor
	tst R2
	breq X121
	xjmp L113
X121:
X11:
	.dbline 295
	.dbline 296
;  	  if (input == NO1){
	lds R24,_input
	cpi R24,49
	brne L115
X12:
	.dbline 296
	.dbline 297
; 	  	 volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 298
; 	  	 volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 299
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 300
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 301
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 302
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 303
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 304
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 305
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 306
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 308
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 309
; 	  	 volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 310
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 311
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 312
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 313
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 314
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 315
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 316
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 317
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 318
; 	  	 }
	xjmp L112
L115:
	.dbline 319
; 	   else if (input == NO2){
	lds R24,_input
	cpi R24,50
	brne L117
X13:
	.dbline 319
	.dbline 320
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 321
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 322
; 	  	 volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 323
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 324
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 325
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 326
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 327
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 328
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 329
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 331
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 332
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 333
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 334
; 	  	 volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 335
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 336
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 337
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 338
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 339
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 340
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 341
; 	  	 }
	xjmp L112
L117:
	.dbline 342
; 	  else if (input == NO3){
	lds R24,_input
	cpi R24,51
	brne L119
X14:
	.dbline 342
	.dbline 343
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 344
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 345
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 346
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 347
; 	  	 volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 348
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 349
; 	  	 volume7L = 0;
	sts _volume7L,R2
	.dbline 350
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 351
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 352
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 354
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 355
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 356
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 357
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 358
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 359
; 	  	 volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 360
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 361
; 	  	 volume8R = 0;
	sts _volume8R,R2
	.dbline 362
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 363
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 364
; 	  	 }
	xjmp L112
L119:
	.dbline 365
; 	  else if (input == NO4){
	lds R24,_input
	cpi R24,52
	breq X122
	xjmp L112
X122:
X15:
	.dbline 365
	.dbline 366
; 	  	 volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 367
; 	  	 volume2L = 0;
	sts _volume2L,R2
	.dbline 368
; 	  	 volume3L = 0;
	sts _volume3L,R2
	.dbline 369
; 	  	 volume4L = 0;
	sts _volume4L,R2
	.dbline 370
; 	  	 volume5L = 0;
	sts _volume5L,R2
	.dbline 371
; 	  	 volume6L = 0;
	sts _volume6L,R2
	.dbline 372
; 	  	 volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 373
; 	  	 volume8L = 0;
	sts _volume8L,R2
	.dbline 374
; 	  	 volume9L = 0;
	sts _volume9L,R2
	.dbline 375
; 	  	 volume10L = 0;
	sts _volume10L,R2
	.dbline 377
; 	
; 	  	 volume1R = 0;
	sts _volume1R,R2
	.dbline 378
; 	  	 volume2R = 0;
	sts _volume2R,R2
	.dbline 379
; 	  	 volume3R = 0;
	sts _volume3R,R2
	.dbline 380
; 	  	 volume4R = 0;
	sts _volume4R,R2
	.dbline 381
; 	  	 volume5R = 0;
	sts _volume5R,R2
	.dbline 382
; 	  	 volume6R = 0;
	sts _volume6R,R2
	.dbline 383
; 	  	 volume7R = 0;
	sts _volume7R,R2
	.dbline 384
; 	  	 volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 385
; 	  	 volume9R = 0;
	sts _volume9R,R2
	.dbline 386
; 	  	 volume10R = 0;
	sts _volume10R,R2
	.dbline 387
; 	  	 }
	.dbline 388
; 	 }
	xjmp L112
L113:
	.dbline 389
; 	else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X123
	xjmp L123
X123:
X16:
	.dbline 389
	.dbline 390
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 391
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 392
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 393
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 394
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 395
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 396
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 397
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 398
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 399
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 401
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 402
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 403
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 404
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 405
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 406
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 407
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 408
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 409
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 410
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 411
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L125
X17:
	.dbline 411
	.dbline 412
; 		 	volume1L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume1L,R24
	.dbline 413
; 	   	 	volume1R = FIXED_OUTPUT_GAIN;
	sts _volume1R,R24
	.dbline 414
; 		 	}
	xjmp L112
L125:
	.dbline 415
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X124
	xjmp L112
X124:
X18:
	.dbline 415
	.dbline 416
; 		 	volume2L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume2L,R24
	.dbline 417
; 	   	 	volume2R = FIXED_OUTPUT_GAIN;
	sts _volume2R,R24
	.dbline 418
; 		 	}
	.dbline 419
; 	   }
	xjmp L112
L123:
	.dbline 420
; 	 else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X125
	xjmp L129
X125:
X19:
	.dbline 420
	.dbline 421
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 422
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 423
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 424
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 425
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 426
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 427
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 428
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 429
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 430
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 432
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 433
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 434
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 435
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 436
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 437
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 438
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 439
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 440
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 441
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 442
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L131
X20:
	.dbline 442
	.dbline 443
; 		 	volume3L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume3L,R24
	.dbline 444
; 	   	 	volume3R = FIXED_OUTPUT_GAIN;
	sts _volume3R,R24
	.dbline 445
; 		 	}
	xjmp L112
L131:
	.dbline 446
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X126
	xjmp L112
X126:
X21:
	.dbline 446
	.dbline 447
; 		 	volume4L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume4L,R24
	.dbline 448
; 	   	 	volume4R = FIXED_OUTPUT_GAIN;
	sts _volume4R,R24
	.dbline 449
; 		 	}
	.dbline 450
; 		}
	xjmp L112
L129:
	.dbline 452
; 	    
;   	else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X127
	xjmp L135
X127:
X22:
	.dbline 452
	.dbline 453
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 454
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 455
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 456
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 457
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 458
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 459
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 460
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 461
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 462
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 464
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 465
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 466
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 467
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 468
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 469
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 470
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 471
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 472
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 473
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 474
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L137
X23:
	.dbline 474
	.dbline 475
; 		 	volume5L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume5L,R24
	.dbline 476
; 	   	 	volume5R = FIXED_OUTPUT_GAIN;
	sts _volume5R,R24
	.dbline 477
; 		 	}
	xjmp L112
L137:
	.dbline 478
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X128
	xjmp L112
X128:
X24:
	.dbline 478
	.dbline 479
; 		 	volume6L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume6L,R24
	.dbline 480
; 	   	 	volume6R = FIXED_OUTPUT_GAIN;
	sts _volume6R,R24
	.dbline 481
; 		 	}
	.dbline 482
; 		}
	xjmp L112
L135:
	.dbline 483
; 	else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X129
	xjmp L112
X129:
X25:
	.dbline 483
	.dbline 484
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 485
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 486
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 487
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 488
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 489
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 490
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 491
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 492
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 493
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 495
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 496
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 497
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 498
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 499
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 500
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 501
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 502
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 503
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 504
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 505
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L143
X26:
	.dbline 505
	.dbline 506
; 		 	volume7L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume7L,R24
	.dbline 507
; 	   	 	volume7R = FIXED_OUTPUT_GAIN;
	sts _volume7R,R24
	.dbline 508
; 		 	}
	xjmp L112
L143:
	.dbline 509
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X130
	xjmp L112
X130:
X27:
	.dbline 509
	.dbline 510
; 		 	volume8L = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _volume8L,R24
	.dbline 511
; 	   	 	volume8R = FIXED_OUTPUT_GAIN;
	sts _volume8R,R24
	.dbline 512
; 		 	}
	.dbline 513
; 	    }
	.dbline 514
;   }
	xjmp L112
L111:
	.dbline 516
;    
;  else{
	.dbline 519
;    //mode2volume = volume_level;
;    
;    if (audio_monitor == 0){		 //LoRo
	lds R2,_audio_monitor
	tst R2
	breq X131
	xjmp L147
X131:
X28:
	.dbline 519
	.dbline 521
;  	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 522
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 523
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 524
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 525
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 526
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 527
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 528
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 529
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 530
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 532
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 533
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 534
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 535
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 536
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 537
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 538
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 539
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 540
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 541
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 543
; 	
; 	   monitor_individual_channels = NO;
	sts _monitor_individual_channels,R2
	.dbline 544
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L149
X29:
	.dbline 544
	.dbline 547
; 	   	  //volume9L = volume_level;
; 	   	  //volume9R = volume_level;
; 		  volume9L = mode2volume;
	lds R2,_mode2volume
	sts _volume9L,R2
	.dbline 548
; 		  volume9R = mode2volume;
	sts _volume9R,R2
	.dbline 549
; 	   	  }
	xjmp L148
L149:
	.dbline 550
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L151
X30:
	.dbline 550
	.dbline 553
; 	   	  //volume10L = volume_level;
; 	   	  //volume10R = volume_level;
; 		  volume10L = mode2volume;
	lds R2,_mode2volume
	sts _volume10L,R2
	.dbline 554
; 		  volume10R = mode2volume;
	sts _volume10R,R2
	.dbline 555
; 	   	  }
	xjmp L148
L151:
	.dbline 556
; 	   else{
	.dbline 559
; 	      //volume9L = volume_level;
; 	      //volume10R = volume_level;
; 		  volume9L = mode2volume;
	lds R2,_mode2volume
	sts _volume9L,R2
	.dbline 560
; 		  volume10R = mode2volume;
	sts _volume10R,R2
	.dbline 561
; 	   	  }
	.dbline 562
; 	}
	xjmp L148
L147:
	.dbline 564
; 	
;   else if (audio_monitor == chA){
	lds R24,_audio_monitor
	cpi R24,65
	breq X132
	xjmp L153
X132:
X31:
	.dbline 564
	.dbline 565
;   	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L155
X32:
	.dbline 566
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L155:
	.dbline 569
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 										   
;  	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L157
X33:
	.dbline 569
	.dbline 570
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 571
; 	   volume2R = volume_level;
	sts _volume2R,R2
	.dbline 573
; 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 574
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 575
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 576
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 577
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 578
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 579
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 580
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 581
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 583
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 584
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 585
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 586
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 587
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 588
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 589
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 590
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 591
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 592
; 	   }
	xjmp L154
L157:
	.dbline 594
; 	
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X133
	xjmp L159
X133:
X34:
	.dbline 594
	.dbline 595
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L161
X35:
	.dbline 595
	.dbline 596
; 	   	  	 volume1L = volume_level;
	mov R2,R24
	sts _volume1L,R2
	.dbline 597
; 	   	  	 volume2L = volume_level;
	sts _volume2L,R2
	.dbline 598
; 		  	 }
	xjmp L162
L161:
	.dbline 599
; 	   	  else{
	.dbline 600
; 	   	  	 volume1L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1L,R24
	.dbline 601
; 	   	  	 volume2L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2L,R24
	.dbline 602
; 		  	 }
L162:
	.dbline 604
; 	      
; 		  if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L163
X36:
	.dbline 604
	.dbline 605
; 	   	  	 volume1R = volume_level;
	mov R2,R24
	sts _volume1R,R2
	.dbline 606
; 	   	  	 volume2R = volume_level;
	sts _volume2R,R2
	.dbline 607
; 		  	 }
	xjmp L164
L163:
	.dbline 609
; 	   
; 	      else{
	.dbline 610
; 	   	  	 volume1R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume1R,R24
	.dbline 611
; 	   	  	 volume2R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume2R,R24
	.dbline 612
; 		  	 }
L164:
	.dbline 614
; 		  
; 	   volume3L = 0;
	clr R2
	sts _volume3L,R2
	.dbline 615
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 616
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 617
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 618
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 619
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 620
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 621
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 623
; 	     
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 624
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 625
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 626
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 627
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 628
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 629
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 630
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 631
; 	   }
	xjmp L154
L159:
	.dbline 633
; 	
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L165
X37:
	.dbline 633
	.dbline 634
; 	   volume1L = volume_level;
	lds R2,_volume_level
	sts _volume1L,R2
	.dbline 635
; 	   	 volume1R = volume_level;
	sts _volume1R,R2
	.dbline 637
; 		 
; 	   volume2L = 0;
	clr R2
	sts _volume2L,R2
	.dbline 638
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 639
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 640
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 641
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 642
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 643
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 644
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 645
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 647
; 	
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 648
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 649
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 650
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 651
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 652
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 653
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 654
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 655
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 656
; 	   }
	xjmp L154
L165:
	.dbline 657
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X134
	xjmp L154
X134:
X38:
	.dbline 657
	.dbline 658
; 	   volume2L = volume_level;
	lds R2,_volume_level
	sts _volume2L,R2
	.dbline 659
; 	      volume2R = volume_level;
	sts _volume2R,R2
	.dbline 661
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 662
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 663
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 664
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 665
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 666
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 667
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 668
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 669
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 671
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 672
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 673
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 674
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 675
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 676
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 677
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 678
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 679
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 680
; 	   }
	.dbline 681
; 	 }
	xjmp L154
L153:
	.dbline 683
; 	
;   else if (audio_monitor == chB){
	lds R24,_audio_monitor
	cpi R24,66
	breq X135
	xjmp L169
X135:
X39:
	.dbline 683
	.dbline 684
;  	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L171
X40:
	.dbline 685
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L171:
	.dbline 688
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L173
X41:
	.dbline 688
	.dbline 689
; 	     volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 690
; 	     volume4R = volume_level;
	sts _volume4R,R2
	.dbline 692
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 693
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 694
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 695
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 696
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 697
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 698
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 699
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 700
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 702
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 703
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 704
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 705
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 706
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 707
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 708
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 709
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 710
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 711
; 	   }
	xjmp L170
L173:
	.dbline 712
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X136
	xjmp L175
X136:
X42:
	.dbline 712
	.dbline 713
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L177
X43:
	.dbline 713
	.dbline 714
; 	   	  volume3L = volume_level;
	mov R2,R24
	sts _volume3L,R2
	.dbline 715
; 	   	  volume4L = volume_level;
	sts _volume4L,R2
	.dbline 716
; 		  }
	xjmp L178
L177:
	.dbline 717
; 	   else{
	.dbline 718
; 	   	  volume3L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3L,R24
	.dbline 719
; 	   	  volume4L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4L,R24
	.dbline 720
; 		  }       
L178:
	.dbline 721
; 	   if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L179
X44:
	.dbline 721
	.dbline 722
; 	   	  volume3R = volume_level;
	mov R2,R24
	sts _volume3R,R2
	.dbline 723
; 	   	  volume4R = volume_level;
	sts _volume4R,R2
	.dbline 724
; 		  }
	xjmp L180
L179:
	.dbline 725
; 	   else{
	.dbline 726
; 	   	  volume3R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume3R,R24
	.dbline 727
; 	   	  volume4R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume4R,R24
	.dbline 728
; 		  }
L180:
	.dbline 730
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 731
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 732
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 733
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 734
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 735
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 736
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 737
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 739
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 740
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 741
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 742
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 743
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 744
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 745
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 746
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 747
; 	   }
	xjmp L170
L175:
	.dbline 748
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L181
X45:
	.dbline 748
	.dbline 749
; 	    volume3L = volume_level;
	lds R2,_volume_level
	sts _volume3L,R2
	.dbline 750
; 	     volume3R = volume_level;
	sts _volume3R,R2
	.dbline 752
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 753
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 754
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 755
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 756
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 757
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 758
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 759
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 760
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 762
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 763
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 764
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 765
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 766
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 767
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 768
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 769
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 770
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 771
; 	   }
	xjmp L170
L181:
	.dbline 772
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X137
	xjmp L170
X137:
X46:
	.dbline 772
	.dbline 773
; 	     volume4L = volume_level;
	lds R2,_volume_level
	sts _volume4L,R2
	.dbline 774
; 	      volume4R = volume_level;
	sts _volume4R,R2
	.dbline 776
; 	     
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 777
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 778
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 779
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 780
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 781
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 782
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 783
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 784
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 786
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 787
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 788
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 789
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 790
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 791
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 792
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 793
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 794
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 795
; 	   }
	.dbline 796
; 	}
	xjmp L170
L169:
	.dbline 797
;   else if (audio_monitor == chC){
	lds R24,_audio_monitor
	cpi R24,67
	breq X138
	xjmp L185
X138:
X47:
	.dbline 797
	.dbline 798
;  	if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L187
X48:
	.dbline 799
; 	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
L187:
	.dbline 802
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L189
X49:
	.dbline 802
	.dbline 803
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 804
; 	      volume6R = volume_level;
	sts _volume6R,R2
	.dbline 806
; 	     
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 807
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 808
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 809
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 810
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 811
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 812
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 813
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 814
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 816
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 817
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 818
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 819
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 820
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 821
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 822
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 823
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 824
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 825
; 	   }
	xjmp L186
L189:
	.dbline 826
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X139
	xjmp L191
X139:
X50:
	.dbline 826
	.dbline 827
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L193
X51:
	.dbline 827
	.dbline 828
; 	   	    volume5L = volume_level;
	mov R2,R24
	sts _volume5L,R2
	.dbline 829
; 	   	  	volume6L = volume_level;
	sts _volume6L,R2
	.dbline 830
; 		  	}
	xjmp L194
L193:
	.dbline 831
; 	     else{
	.dbline 832
; 	   	    volume5L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5L,R24
	.dbline 833
; 	   	  	volume6L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6L,R24
	.dbline 834
; 		  	}
L194:
	.dbline 835
; 	     if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L195
X52:
	.dbline 835
	.dbline 836
; 	   	    volume5R = volume_level;
	mov R2,R24
	sts _volume5R,R2
	.dbline 837
; 	   	  	volume6R = volume_level;
	sts _volume6R,R2
	.dbline 838
; 		  	}
	xjmp L196
L195:
	.dbline 839
; 	     else{
	.dbline 840
; 	        volume5R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume5R,R24
	.dbline 841
; 	   	  	volume6R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume6R,R24
	.dbline 842
; 		    }
L196:
	.dbline 844
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 845
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 846
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 847
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 848
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 849
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 850
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 851
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 853
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 854
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 855
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 856
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 857
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 858
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 859
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 860
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 861
; 	   }
	xjmp L186
L191:
	.dbline 862
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L197
X53:
	.dbline 862
	.dbline 863
; 	     volume5L = volume_level;
	lds R2,_volume_level
	sts _volume5L,R2
	.dbline 864
; 	     volume5R = volume_level;
	sts _volume5R,R2
	.dbline 866
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 867
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 868
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 869
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 870
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 871
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 872
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 873
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 874
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 876
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 877
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 878
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 879
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 880
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 881
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 882
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 883
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 884
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 885
; 	   }
	xjmp L186
L197:
	.dbline 886
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	breq X140
	xjmp L186
X140:
X54:
	.dbline 886
	.dbline 887
; 	    volume6L = volume_level;
	lds R2,_volume_level
	sts _volume6L,R2
	.dbline 888
; 	     volume6R = volume_level;
	sts _volume6R,R2
	.dbline 890
; 	   
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 891
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 892
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 893
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 894
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 895
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 896
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 897
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 898
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 900
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 901
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 902
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 903
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 904
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 905
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 906
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 907
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 908
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 909
; 	   }
	.dbline 910
;     }
	xjmp L186
L185:
	.dbline 911
;   else if (audio_monitor == chD){
	lds R24,_audio_monitor
	cpi R24,68
	breq X141
	xjmp L201
X141:
X55:
	.dbline 911
	.dbline 912
;  	   monitor_individual_channels = YES;  // MONITOR INDIVIDUAL CHANNELS FROM PRESETS 
	ldi R24,1
	sts _monitor_individual_channels,R24
	.dbline 915
; 	   							   	 	   // THROUGH MONITOR OUTS. TURN OFF AES OUTS
; 	
; 	if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L203
X56:
	.dbline 915
	.dbline 916
; 	     volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 917
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 919
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 920
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 921
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 922
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 923
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 924
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 925
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 926
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 927
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 929
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 930
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 931
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 932
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 933
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 934
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 935
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 936
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 937
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 938
; 	   }
	xjmp L204
L203:
	.dbline 939
; 	else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X142
	xjmp L205
X142:
X57:
	.dbline 939
	.dbline 940
; 	    if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L207
X58:
	.dbline 940
	.dbline 941
; 	   	  	 volume7L = volume_level;
	mov R2,R24
	sts _volume7L,R2
	.dbline 942
; 	   	  	 volume8L = volume_level;
	sts _volume8L,R2
	.dbline 943
; 		  	 }
	xjmp L208
L207:
	.dbline 944
; 	      else{
	.dbline 945
; 	   	     volume7L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7L,R24
	.dbline 946
; 	   	  	 volume8L = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8L,R24
	.dbline 947
; 		  	 }
L208:
	.dbline 948
; 	      if (volume_level < 6){
	lds R24,_volume_level
	cpi R24,6
	brsh L209
X59:
	.dbline 948
	.dbline 949
; 	   	     volume7R = volume_level;
	mov R2,R24
	sts _volume7R,R2
	.dbline 950
; 	   	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 951
; 		  	 }
	xjmp L210
L209:
	.dbline 952
; 	      else{
	.dbline 953
; 	   	  	 volume7R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume7R,R24
	.dbline 954
; 	   	  	 volume8R = volume_level - 6;
	lds R24,_volume_level
	subi R24,6
	sts _volume8R,R24
	.dbline 955
; 		  	 }
L210:
	.dbline 957
; 		
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 958
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 959
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 960
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 961
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 962
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 963
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 964
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 966
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 967
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 968
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 969
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 970
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 971
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 972
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 973
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 974
; 	   }
	xjmp L206
L205:
	.dbline 975
; 	else if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L211
X60:
	.dbline 975
	.dbline 976
; 	       volume7L = volume_level;
	lds R2,_volume_level
	sts _volume7L,R2
	.dbline 977
; 	      volume7R = volume_level;
	sts _volume7R,R2
	.dbline 979
; 	     	  
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 980
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 981
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 982
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 983
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 984
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 985
; 	   volume8L = 0;
	sts _volume8L,R2
	.dbline 986
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 987
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 989
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 990
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 991
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 992
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 993
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 994
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 995
; 	   volume8R = 0;
	sts _volume8R,R2
	.dbline 996
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 997
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 998
; 	   }
	xjmp L212
L211:
	.dbline 999
; 	else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L213
X61:
	.dbline 999
	.dbline 1000
; 	     	 volume8L = volume_level;
	lds R2,_volume_level
	sts _volume8L,R2
	.dbline 1001
; 	     volume8R = volume_level;
	sts _volume8R,R2
	.dbline 1003
; 	    
; 	   volume1L = 0;
	clr R2
	sts _volume1L,R2
	.dbline 1004
; 	   volume2L = 0;
	sts _volume2L,R2
	.dbline 1005
; 	   volume3L = 0;
	sts _volume3L,R2
	.dbline 1006
; 	   volume4L = 0;
	sts _volume4L,R2
	.dbline 1007
; 	   volume5L = 0;
	sts _volume5L,R2
	.dbline 1008
; 	   volume6L = 0;
	sts _volume6L,R2
	.dbline 1009
; 	   volume7L = 0;
	sts _volume7L,R2
	.dbline 1010
; 	   volume9L = 0;
	sts _volume9L,R2
	.dbline 1011
; 	   volume10L = 0;
	sts _volume10L,R2
	.dbline 1013
; 	
; 	   volume1R = 0;
	sts _volume1R,R2
	.dbline 1014
; 	   volume2R = 0;
	sts _volume2R,R2
	.dbline 1015
; 	   volume3R = 0;
	sts _volume3R,R2
	.dbline 1016
; 	   volume4R = 0;
	sts _volume4R,R2
	.dbline 1017
; 	   volume5R = 0;
	sts _volume5R,R2
	.dbline 1018
; 	   volume6R = 0;
	sts _volume6R,R2
	.dbline 1019
; 	   volume7R = 0;
	sts _volume7R,R2
	.dbline 1020
; 	   volume9R = 0;
	sts _volume9R,R2
	.dbline 1021
; 	   volume10R = 0;
	sts _volume10R,R2
	.dbline 1022
; 	   }
L213:
L212:
L206:
L204:
	.dbline 1023
; 	 }
L201:
L186:
L170:
L154:
L148:
	.dbline 1024
;   }
L112:
	.dbline 1027
; 
;  // calibration setup
;  CALIBRATION_SETUP();
	xcall _CALIBRATION_SETUP
	.dbline 1030
;  
;  // input selector for CAT552
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L215
X62:
	.dbline 1030
	.dbline 1031
;  	if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L217
X63:
	.dbline 1032
;  	   altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L216
L217:
	.dbline 1033
;  	else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L219
X64:
	.dbline 1034
;   	   altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L216
L219:
	.dbline 1035
;  	else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L221
X65:
	.dbline 1036
;  	   altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L216
L221:
	.dbline 1037
;  	else if (input == NO4)
	lds R24,_input
	cpi R24,52
	brne L216
X66:
	.dbline 1038
;  	   altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 1039
; 	}
	xjmp L216
L215:
	.dbline 1041
;  
;  else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L225
X67:
	.dbline 1041
	.dbline 1042
;  	altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 1043
; 	RAW_bitstream_format = 255;
	ldi R24,255
	sts _RAW_bitstream_format,R24
	.dbline 1044
; 	}
L225:
L216:
	.dbline 1047
;  
;   // SRC bypass mode
;  if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	brne L227
X68:
	.dbline 1047
	.dbline 1048
;  	bypass4 = 0;
	clr R2
	sts _bypass4,R2
	.dbline 1049
; 	bypass3 = 0;
	sts _bypass3,R2
	.dbline 1050
; 	bypass2 = 0;
	sts _bypass2,R2
	.dbline 1051
; 	bypass1 = 0;
	sts _bypass1,R2
	.dbline 1052
; 	}
	xjmp L228
L227:
	.dbline 1054
;  
;  else if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	brne L229
X69:
	.dbline 1054
	.dbline 1055
;  	bypass4 = 0x80;
	ldi R24,128
	sts _bypass4,R24
	.dbline 1056
; 	bypass3 = 0x40;
	ldi R24,64
	sts _bypass3,R24
	.dbline 1057
; 	bypass2 = 0x20;
	ldi R24,32
	sts _bypass2,R24
	.dbline 1058
; 	bypass1 = 0x10;
	ldi R24,16
	sts _bypass1,R24
	.dbline 1059
; 	}
L229:
L228:
	.dbline 1063
;  
;  	
;  // reference selector
;  if ((reference != INTERNAL) && (ref_lock_status == LOCKED))
	lds R2,_reference
	tst R2
	breq L231
X70:
	lds R24,_ref_lock_status
	cpi R24,1
	brne L231
X71:
	.dbline 1064
;     altera_reference_input = RMCK5;		// RMCK = 101
	ldi R24,4
	sts _altera_reference_input,R24
	xjmp L232
L231:
	.dbline 1066
;  else
;  	altera_reference_input = RMCK6;		// RMCK = 110
	ldi R24,5
	sts _altera_reference_input,R24
L232:
	.dbline 1069
; 
; // monitor output selector, either L/R output or Speaker output
;  if (monitor_output == SPEAKER)
	lds R24,_monitor_output
	cpi R24,1
	brne L233
X72:
	.dbline 1070
;  	monitor_select = 0x80;		// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	xjmp L234
L233:
	.dbline 1072
;  else
;  	monitor_select = 0;
	clr R2
	sts _monitor_select,R2
L234:
	.dbline 1074
;  
;  if (mode == MODE1)
	lds R24,_mode
	cpi R24,1
	brne L235
X73:
	.dbline 1075
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L235:
	.dbline 1077
; 
;  if (mode == MODE2)
	lds R24,_mode
	cpi R24,2
	brne L237
X74:
	.dbline 1078
;  	monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
L237:
	.dbline 1083
;  	
;  // Pro Logic enabled
;  // in build 2 check if previously in pro logic if not reset 552
;  // when initially in prologic
;  PLE = 0;
	clr R2
	sts _PLE,R2
	.dbline 1084
; 	if (pPLEenable == YES){
	lds R24,_pPLEenable
	cpi R24,1
	brne L239
X75:
	.dbline 1084
	.dbline 1085
; 	   PORTE &= ~0x04;	  // reset the DOLBY card
	cbi 0x3,2
	.dbline 1086
; 	   wait_us(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_us
	.dbline 1087
; 	   PORTE |= 0x04;
	sbi 0x3,2
	.dbline 1088
; 	   }
L239:
	.dbline 1090
; 	
;     monitor_select = 0;			// do not allow for the speaker outputs from aes1
	clr R2
	sts _monitor_select,R2
	.dbline 1092
; 	
; 	pPLEenable = NO;
	sts _pPLEenable,R2
	.dbline 1110
; 	
;  // Speaker on or off (in build 2 now becomes monitoring ON/OFF)
;  //if (speaker == OFF)
;  	//speakerON = 0;
;  //else
;  	//speakerON = 0x10;
;  
; /* if (monitor == OFF){
;  	monitorON = 0;
; 	//mode2volume = 0;
;  else{
;  	monitorON = 0x10;
; 	//mode2volume = 0;
; 	}
; */
; 	
;  // Speaker on or off
;  if (speaker_enabled == NO)
	lds R2,_speaker_enabled
	tst R2
	brne L241
X76:
	.dbline 1111
;  	mute_speaker_flag |= BIT4;
	lds R24,_mute_speaker_flag
	ori R24,16
	sts _mute_speaker_flag,R24
	xjmp L242
L241:
	.dbline 1113
;  else
;     mute_speaker_flag &= ~BIT4;
	lds R24,_mute_speaker_flag
	andi R24,239
	sts _mute_speaker_flag,R24
L242:
	.dbline 1116
; 	
;  // Outputs variable or fixed
;  if (output == FIXED){
	lds R24,_output
	cpi R24,1
	brne L243
X77:
	.dbline 1116
	.dbline 1117
;  	output1 = FIXED_OUTPUT_GAIN;
	ldi R24,61
	sts _output1,R24
	.dbline 1118
; 	output2 = FIXED_OUTPUT_GAIN;
	sts _output2,R24
	.dbline 1119
; 	output3 = FIXED_OUTPUT_GAIN;
	sts _output3,R24
	.dbline 1120
; 	output4 = FIXED_OUTPUT_GAIN;
	sts _output4,R24
	.dbline 1121
; 	}
	xjmp L244
L243:
	.dbline 1122
;  else if (output == VARIABLE){
	lds R2,_output
	tst R2
	brne L245
X78:
	.dbline 1122
	.dbline 1123
;  	   output1 = volume_level;
	lds R2,_volume_level
	sts _output1,R2
	.dbline 1124
;  	   output2 = volume_level;
	sts _output2,R2
	.dbline 1125
;  	   output3 = volume_level;
	sts _output3,R2
	.dbline 1126
;  	   output4 = volume_level;
	sts _output4,R2
	.dbline 1127
; 	}
L245:
L244:
	.dbline 1130
;  
;  // Voice Over enabled
;  VoiceoverEnable = 0;
	clr R2
	sts _VoiceoverEnable,R2
	.dbline 1131
;  swap = 0;
	sts _swap,R2
	.dbline 1132
;  DimEnable = UNITY_DIM_GAIN;
	ldi R24,61
	sts _DimEnable,R24
	.dbline 1135
; 	  
;  // dialnorm enabled
;  if (dialnorm_enabled == YES)
	lds R24,_dialnorm_enabled
	cpi R24,1
	brne L247
X79:
	.dbline 1138
;  	//dialnorm_settings = (0xFF) & (BIT5);
; 	//dialnorm_settings = BIT5;
; 	dialnorm_settings = 0;
	sts _dialnorm_settings,R2
	xjmp L248
L247:
	.dbline 1141
;  else
;  	 //dialnorm_settings = (0xFF) & (BIT7 | BIT6 | BIT5);
; 	 dialnorm_settings = 0xE0;
	ldi R24,224
	sts _dialnorm_settings,R24
L248:
	.dbline 1144
; 	 			
;  // source type selector for AES inputs
;  if (mode == MODE1){
	lds R24,_mode
	cpi R24,1
	breq X143
	xjmp L249
X143:
X80:
	.dbline 1144
	.dbline 1145
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R19,0
	ldi R16,1
	ldi R17,0
	xcall _CS8416_write4
	.dbline 1146
; 	if (monitor_individual_channels == YES){
	lds R24,_monitor_individual_channels
	cpi R24,1
	brne L251
X81:
	.dbline 1146
	.dbline 1147
; 	   monitor_select = 0x80;	// allow presets speaker selects to be routed to monitor outputs
	ldi R24,128
	sts _monitor_select,R24
	.dbline 1148
; 	   output1 = 0;
	clr R2
	sts _output1,R2
	.dbline 1149
;  	   output2 = 0;
	sts _output2,R2
	.dbline 1150
;  	   output3 = 0;
	sts _output3,R2
	.dbline 1151
;  	   output4 = 0;
	sts _output4,R2
	.dbline 1152
;  	   }
L251:
	.dbline 1153
; 	if ((input_type == AES75) || (input_type == SET2_AES75) || (input_type == SET3_AES75)){
	lds R2,_input_type
	mov R24,R2
	cpi R24,1
	breq L256
X82:
	cpi R24,16
	breq L256
X83:
	cpi R24,21
	brne L253
X84:
L256:
	.dbline 1153
	.dbline 1154
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 1155
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 1156
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 1157
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 1158
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 1159
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 1160
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 1161
; 	   }
	xjmp L250
L253:
	.dbline 1162
;     else if ((input_type == AES110) || (input_type == SET2_AES110) || (input_type == SET3_AES110)){
	lds R2,_input_type
	mov R24,R2
	cpi R24,2
	breq L260
X85:
	cpi R24,17
	breq L260
X86:
	cpi R24,22
	brne L257
X87:
L260:
	.dbline 1162
	.dbline 1163
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 1164
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 1165
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 1166
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 1167
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 1168
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 1169
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 1170
; 	   }
	xjmp L250
L257:
	.dbline 1171
;     else if ((input_type == SDI12) || (input_type == SET2_SDI12) || (input_type == SET3_SDI12)){
	lds R20,_input_type
	cpi R20,4
	breq L264
X88:
	cpi R20,18
	breq L264
X89:
	cpi R20,23
	brne L261
X90:
L264:
	.dbline 1171
	.dbline 1172
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1173
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 1176
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L265
X91:
	.dbline 1177
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L250
L265:
	.dbline 1178
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L267
X92:
	.dbline 1179
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L250
L267:
	.dbline 1180
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L269
X93:
	.dbline 1181
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L250
L269:
	.dbline 1182
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X144
	xjmp L250
X144:
X94:
	.dbline 1183
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 1201
; 	
; 	   
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;	   		 //AES4
; 		  altera_aes3_input_MSB = 0x00;		 //AES3
; 		  altera_aes3_input_LSB = 0x80;		 
; 	   	  altera_aes2_input = 0x08;			 //AES2
; 		  altera_aes1_input = 0x00;			 //AES1
; 		  }
; 	   else{
; 	   	  altera_aes4_input = 0x02;			 //AES2
; 		  altera_aes3_input_MSB = 0x00;		 //AES1
; 		  altera_aes3_input_LSB = 0x00;
; 	   	  altera_aes2_input = 0x18;	   		 //AES4
; 		  altera_aes1_input = 0x02;			 //AES3
; 		  }*/
; 	   
; 	   }
	xjmp L250
L261:
	.dbline 1202
; 	else if ((input_type == ANALOG) || (input_type == SET2_ANALOG) || (input_type == SET3_ANALOG)){
	lds R20,_input_type
	cpi R20,3
	breq L276
X95:
	cpi R20,15
	breq L276
X96:
	cpi R20,20
	brne L273
X97:
L276:
	.dbline 1202
	.dbline 1203
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1204
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 1207
; 	   //altera_audio_input = 0x01;
; 	   
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L277
X98:
	.dbline 1208
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L250
L277:
	.dbline 1209
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L279
X99:
	.dbline 1210
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L250
L279:
	.dbline 1211
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L281
X100:
	.dbline 1212
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L250
L281:
	.dbline 1213
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X145
	xjmp L250
X145:
X101:
	.dbline 1214
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 1232
; 	
; 	   
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;	   		 //AES4
; 		  altera_aes3_input_MSB = 0x00;		 //AES3
; 		  altera_aes3_input_LSB = 0x80;		 
; 	   	  altera_aes2_input = 0x08;			 //AES2
; 		  altera_aes1_input = 0x00;			 //AES1
; 		  }
; 	   else{
; 	   	  altera_aes4_input = 0x02;			 //AES2
; 		  altera_aes3_input_MSB = 0x00;		 //AES1
; 		  altera_aes3_input_LSB = 0x00;
; 	   	  altera_aes2_input = 0x18;	   		 //AES4
; 		  altera_aes1_input = 0x02;			 //AES3
; 		  }*/
; 	   
; 	   }
	xjmp L250
L273:
	.dbline 1233
;     else if ((input_type == SDI34) || (input_type == SET2_SDI34) || (input_type == SET3_SDI34)){
	lds R20,_input_type
	cpi R20,5
	breq L288
X102:
	cpi R20,19
	breq L288
X103:
	cpi R20,24
	breq X146
	xjmp L250
X146:
X104:
L288:
	.dbline 1233
	.dbline 1234
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1235
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 1237
; 	   //altera_audio_input = 0x01;
; 	   if (input == NO1)				 
	lds R24,_input
	cpi R24,49
	brne L289
X105:
	.dbline 1238
;  	   	  altera_audio_input = 0x01;
	ldi R24,1
	sts _altera_audio_input,R24
	xjmp L250
L289:
	.dbline 1239
;  	   else if (input == NO2)
	lds R24,_input
	cpi R24,50
	brne L291
X106:
	.dbline 1240
;   	   		altera_audio_input = 0x02;
	ldi R24,2
	sts _altera_audio_input,R24
	xjmp L250
L291:
	.dbline 1241
;  	   else if (input == NO3)
	lds R24,_input
	cpi R24,51
	brne L293
X107:
	.dbline 1242
;  	   		altera_audio_input = 0x04;
	ldi R24,4
	sts _altera_audio_input,R24
	xjmp L250
L293:
	.dbline 1243
;  	   else if (input == NO4)
	lds R24,_input
	cpi R24,52
	breq X147
	xjmp L250
X147:
X108:
	.dbline 1244
;  	   		altera_audio_input = 0x08;
	ldi R24,8
	sts _altera_audio_input,R24
	.dbline 1262
; 	
; 	   
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;	   		 //AES4
; 		  altera_aes3_input_MSB = 0x00;		 //AES3
; 		  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;	   		 //AES2
; 		  altera_aes1_input = 0x00;			 //AES1
; 		  }
; 	   else{
; 	   	  altera_aes4_input = 0x02;			 //AES2
; 		  altera_aes3_input_MSB = 0x00;		 //AES1
; 		  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x18;	   		 //AES4
; 		  altera_aes1_input = 0x02;			 //AES3
; 		  }*/
; 	   
; 	   } 	
	.dbline 1263
; 	}
	xjmp L250
L249:
	.dbline 1264
;   else if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X148
	xjmp L297
X148:
X109:
	.dbline 1264
	.dbline 1265
;  	CS8416_write4(0x01,0x14); // send to address 1
	ldi R18,20
	ldi R19,0
	ldi R16,1
	ldi R17,0
	xcall _CS8416_write4
	.dbline 1266
; 	if ((input_type == AES75) || (input_type == SET1_AES75)){
	lds R20,_input_type
	cpi R20,1
	breq L301
X110:
	cpi R20,11
	brne L299
X111:
L301:
	.dbline 1266
	.dbline 1267
;  	   altera_aes4_input = 0x0E;
	ldi R24,14
	sts _altera_aes4_input,R24
	.dbline 1268
; 	   altera_aes3_input_MSB = 0x01;
	ldi R24,1
	sts _altera_aes3_input_MSB,R24
	.dbline 1269
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 1270
; 	   altera_aes2_input = 0x28;
	ldi R24,40
	sts _altera_aes2_input,R24
	.dbline 1271
; 	   altera_aes1_input = 0x04;
	ldi R24,4
	sts _altera_aes1_input,R24
	.dbline 1272
; 	   demuxselect = 0;
	clr R2
	sts _demuxselect,R2
	.dbline 1273
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 1274
; 	   }
	xjmp L300
L299:
	.dbline 1275
;     else if ((input_type == AES110) || (input_type == SET1_AES110)){
	lds R20,_input_type
	cpi R20,2
	breq L304
X112:
	cpi R20,12
	brne L302
X113:
L304:
	.dbline 1275
	.dbline 1276
;  	   altera_aes4_input = 0x06;
	ldi R24,6
	sts _altera_aes4_input,R24
	.dbline 1277
; 	   altera_aes3_input_MSB = 0x00;
	clr R2
	sts _altera_aes3_input_MSB,R2
	.dbline 1278
; 	   altera_aes3_input_LSB = 0x80;
	ldi R24,128
	sts _altera_aes3_input_LSB,R24
	.dbline 1279
; 	   altera_aes2_input = 0x08;
	ldi R24,8
	sts _altera_aes2_input,R24
	.dbline 1280
; 	   altera_aes1_input = 0x00;
	sts _altera_aes1_input,R2
	.dbline 1281
; 	   demuxselect = 0;
	sts _demuxselect,R2
	.dbline 1282
; 	   demux12select = 0;
	sts _demux12select,R2
	.dbline 1283
; 	   }
	xjmp L303
L302:
	.dbline 1284
;     else if ((input_type == SDI12) || (input_type == SET1_SDI12)){
	lds R20,_input_type
	cpi R20,4
	breq L307
X114:
	cpi R20,13
	brne L305
X115:
L307:
	.dbline 1284
	.dbline 1285
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1286
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 1288
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 1303
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   }
	xjmp L306
L305:
	.dbline 1304
; 	else if ((input_type == ANALOG) || (input_type == SET1_ANALOG)){
	lds R20,_input_type
	cpi R20,3
	breq L310
X116:
	cpi R20,10
	brne L308
X117:
L310:
	.dbline 1304
	.dbline 1305
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1306
; 	   demux12select = 0x00;
	clr R2
	sts _demux12select,R2
	.dbline 1308
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	sts _altera_audio_input,R2
	.dbline 1323
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   }
	xjmp L309
L308:
	.dbline 1324
;     else if ((input_type == SDI34) || (input_type == SET1_SDI34)){
	lds R20,_input_type
	cpi R20,5
	breq L313
X118:
	cpi R20,14
	brne L311
X119:
L313:
	.dbline 1324
	.dbline 1325
;  	   demuxselect = 0x20;
	ldi R24,32
	sts _demuxselect,R24
	.dbline 1326
; 	   demux12select = 0x40;
	ldi R24,64
	sts _demux12select,R24
	.dbline 1328
; 	   //altera_audio_input = 0x01;
; 	   altera_audio_input = 0;
	clr R2
	sts _altera_audio_input,R2
	.dbline 1343
; 	   /*if ((input == NO1) || (input == NO2)){
; 	   	  altera_aes4_input = 0x06;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x80;
; 	   	  altera_aes2_input = 0x08;
; 	   	  altera_aes1_input = 0x00;
; 	   	  }
; 	   else{
; 	   	  altera_aes4_input = 0x00;
; 	   	  altera_aes3_input_MSB = 0x00;
; 	   	  altera_aes3_input_LSB = 0x40;
; 	   	  altera_aes2_input = 0x10;
; 	   	  altera_aes1_input = 0x03;
; 	   	  }*/
; 	   } 	
L311:
L309:
L306:
L303:
L300:
	.dbline 1344
; 	}  
L297:
L250:
	.dbline -2
L106:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbend
	.dbfunc e ALTERA_read_write _ALTERA_read_write fV
;          index -> R20
	.even
_ALTERA_read_write::
	st -y,R20
	.dbline -1
	.dbline 1351
; }
; /*****************************************************************/
; // This is a multi byte write routine to the ALTERA that also reads
; // data at the same time from the ALTERA.
; 
; void ALTERA_read_write(void)
; {
	.dbline 1352
;  unsigned char index = 0;
	clr R20
	.dbline 1354
;  
;  ALTERA_FSYNCH_HIGH;
	sbi 0x15,7
	xjmp L316
L315:
	.dbline 1356
;  
;  while (index < ALTERA_BUFFER){
	.dbline 1357
;  	   ALTERA_BUFFER_in[index] = ALTERA_read_write_data(ALTERA_BUFFER_out[index]);
	ldi R24,<_ALTERA_BUFFER_out
	ldi R25,>_ALTERA_BUFFER_out
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	ldd R16,z+0
	xcall _ALTERA_read_write_data
	ldi R24,<_ALTERA_BUFFER_in
	ldi R25,>_ALTERA_BUFFER_in
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 1358
;  	   index++;
	inc R20
	.dbline 1359
; 	   }
L316:
	.dbline 1356
	cpi R20,80
	brlo L315
X149:
	.dbline -2
L314:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r index 20 c
	.dbend
	.dbfunc e ALTERA_read_write_data _ALTERA_read_write_data fc
;              i -> R22
;        data_in -> R20
;       data_out -> R16
	.even
_ALTERA_read_write_data::
	st -y,R20
	st -y,R22
	.dbline -1
	.dbline 1368
; }
; /*****************************************************************/
; // Call this routine to write data to the ALTERA one bit at a time.
; // The number of bit shifted in are limited by constant BIT_COUNTER.
; // MSB is shifted out first.
; // e.g. write_data(DIP_SWITCHES);
;  
; unsigned char ALTERA_read_write_data(unsigned char data_out)
; {
	.dbline 1369
;  unsigned char i, data_in = 0;
	clr R20
	.dbline 1371
;  
;  ALTERA_CLOCK_LOW;		  	  	  // have clock low
	cbi 0x15,6
	.dbline 1373
;  
;  for (i = 0; i < BIT_COUNTER; i++) 	  //BIT COUNTER = 8
	clr R22
	xjmp L322
L319:
	.dbline 1374
;  {
	.dbline 1375
;   if ((data_out & 0x80) == 0)
	sbrc R16,7
	rjmp L323
X150:
	.dbline 1376
;   	 ALTERA_WRITE_LOW;		   	  // send 0 for data
	cbi 0x15,5
	xjmp L324
L323:
	.dbline 1378
;   else
;   	 ALTERA_WRITE_HIGH;			  // send 1 for data
	sbi 0x15,5
L324:
	.dbline 1380
;   
;   data_out = data_out << 1;	 	  // left shift 1 place
	lsl R16
	.dbline 1382
;   
;   ALTERA_CLOCK_HIGH;
	sbi 0x15,6
	.dbline 1384
;   
;   data_in = data_in << 1;	 	  // left shift 1 place
	lsl R20
	.dbline 1386
;   
;   if ((DATA_READ) != 0)
	sbis 0x13,4
	rjmp L325
X151:
	.dbline 1387
;   	 data_in |= 0x01;  	 		  // received 1 for data
	ori R20,1
	xjmp L326
L325:
	.dbline 1389
;   else
;   	 data_in &= ~0x01;			  // received 0 for data
	andi R20,254
L326:
	.dbline 1391
;   
;   ALTERA_CLOCK_LOW;
	cbi 0x15,6
	.dbline 1393
;   
;   ALTERA_FSYNCH_LOW;
	cbi 0x15,7
	.dbline 1395
;   
;    }
L320:
	.dbline 1373
	inc R22
L322:
	.dbline 1373
	cpi R22,8
	brlo L319
X152:
	.dbline 1397
; 
;  return data_in;
	mov R16,R20
	.dbline -2
L318:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r i 22 c
	.dbsym r data_in 20 c
	.dbsym r data_out 16 c
	.dbend
	.dbfunc e alteraWriteParallelControlData _alteraWriteParallelControlData fV
;           data -> R16,R17
	.even
_alteraWriteParallelControlData::
	.dbline -1
	.dbline 1407
; }
; 
; /****************************************************************/
; /* Desc: Routine writes parallel control data to the Altera
; /*
; /*
; /*
; /****************************************************************/
; void alteraWriteParallelControlData(unsigned int data)
; {
	.dbline 1408
;  	 if (data == 0)
	cpi R16,0
	cpc R16,R17
	brne L328
X153:
	.dbline 1409
; 	 {
	.dbline 1410
; 	  	PORTC &= 0xF7;
	in R24,0x15
	andi R24,247
	out 0x15,R24
	.dbline 1411
; 		test = 0; 
	clr R2
	sts _test,R2
	.dbline 1412
; 	 }
	xjmp L329
L328:
	.dbline 1414
; 	 else
; 	 {
	.dbline 1415
; 	 	 PORTC|= 0X08;
	sbi 0x15,3
	.dbline 1416
; 		 test = 1;
	ldi R24,1
	sts _test,R24
	.dbline 1417
; 	 }
L329:
	.dbline 1420
; 	 
; 	 // test for changes in state for 32 channel group select
; 	 if (test != ptest)
	lds R2,_ptest
	lds R3,_test
	cp R3,R2
	breq L330
X154:
	.dbline 1421
; 	 {
	.dbline 1422
; 	  	NOP();
	nop
	.dbline 1423
; 	 }
L330:
	.dbline 1425
; 	 
; 	 ptest = test;
	lds R2,_test
	sts _ptest,R2
	.dbline -2
L327:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 i
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\ATMEL\ams8-1\WORKING\CCBE2012\alteraCom.c
_madiChanNotActive:
	.blkb 3
	.dbsym s madiChanNotActive _madiChanNotActive A[3:3]c
; }
; 
; 
; 
; 
; 
; /******** THIS IS THE END OF THE ALTERA SUBROUTINES *************/
