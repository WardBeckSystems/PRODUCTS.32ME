	.module TimerLib.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\TimerLib.c
	.dbfunc e timerInit _timerInit fV
;      durationx -> R18
;      timerSelx -> R16
	.even
_timerInit::
	.dbline -1
	.dbline 38
; 
; 
; #include "TimerLib.h"
; 
; static int prescaleTimer1;
; static int prescaleTimer2;
; static int prescaleTimer3;
; 
; 
; /*
; void timerSetup(char timerSel, char modeSel, char compareSel, char prescaleSel, char interruptSel)
; {
;  	 if (timerSel == TIMER1)
; 	 {	 
; 	 	 prescaleTimer1 = prescaleSel;
; 	 	 
; 	  	 if (modeSel == CTCMODE)
; 		 {
; 		  	 TCCR1B |= (1 << WGM12);
; 		 }
; 		 if (compareSel == NOCOMPAREOUT)
; 		 {
; 		 } 	 
; 		  	 
; 	 }	
; }	   
; */
; 
; 
; /*******************************************************************************
; /* Name: timerInit
; /* Desc: initializes the timer but does not enable the interrupt
; /*
; /*
; /*
; /******************************************************************************/
; void timerInit(unsigned char timerSelx, unsigned char durationx)
; {
	.dbline 39
;  	 if (timerSelx == TIMER3)
	cpi R16,3
	brne L2
X0:
	.dbline 40
; 	 {
	.dbline 42
; 	 
; 		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	cli
	.dbline 45
; 	 
; 	 	  //ETIMSK |= (1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
; 	 	  ETIFR |= (1 << OCF3B);
	lds R24,124
	ori R24,8
	sts 124,R24
	.dbline 47
; 		  
;  	 	  TCCR3B = 0;  							//DISABLE TIMER3
	clr R2
	sts 138,R2
	.dbline 49
; 
; 	 	  TCNT3H = 0;              		        //SET TIMER3 TO 0
	sts 137,R2
	.dbline 50
; 	 	  TCNT3L = 0;
	sts 136,R2
	.dbline 52
; 
; 	 	  OCR3BH = (62499 >> 8);                 //SET COMPARE VALUE = .5 SECONDS
	ldi R24,244
	sts 133,R24
	.dbline 53
; 	 	  OCR3BL = (62499 & 0XFF);
	ldi R24,35
	sts 132,R24
	.dbline 55
; 	
; 	 	  TCCR3B |= (1 << CS31 | 1 << CS30);		//START TIMER3 W/ PRESCALER=64
	lds R24,138
	ori R24,3
	sts 138,R24
	.dbline 57
; 	 
; 	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	sei
	.dbline 58
; 	 }
	xjmp L3
L2:
	.dbline 60
; 	 // initialize timer 2 over flow interrupts
; 	 else if (timerSelx == TIMER1)
	cpi R16,1
	brne L4
X1:
	.dbline 61
; 	 {
	.dbline 62
; 	  	  CLI();
	cli
	.dbline 67
; 		  
; 		  //TIFR &= ~(1<<OCF1B); 
; 		  //TIMSK |= (1<<OCIE1B);
; 		  
; 		  TCCR1B = 0;	// 
	clr R2
	out 0x2e,R2
	.dbline 69
; 		  
; 		  TCNT1H = 0;	   		  	 		   	 // set timer1 counter to zero
	out 0x2d,R2
	.dbline 70
; 		  TCNT1L = 0;
	out 0x2c,R2
	.dbline 75
; 		  
; 		  //OCR1BH = durationHx;	  		 		 // SET COMPARE VALUE TO 0.5 SECONDS
; 		  //OCR1BL = durationLx;
; 		  
; 		  OCR1BH = (durationx >> 8);	  		 		 // SET COMPARE VALUE TO 0.5 SECONDS
	mov R2,R18
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	out 0x29,R2
	.dbline 76
; 		  OCR1BL = (durationx & 0xff);
	mov R24,R18
	andi R24,255
	out 0x28,R24
	.dbline 84
; 		  
; 		  //ICR1H = (62499 >> 8);
; 		  //ICR1L = (62499 & 0xFF);
; 		  
; 		  // clear ETIFR ocf1c?
; 		  
; 		   
; 		  TCCR1B |= ((1<<CS12) | (1<<CS10)); // START TIMER W/ PRESACALER = 64
	in R24,0x2e
	ori R24,5
	out 0x2e,R24
	.dbline 86
; 		  
; 		  SEI();
	sei
	.dbline 88
; 		  
; 	 }
	xjmp L5
L4:
	.dbline 90
; 	 
; 	 else if (timerSelx == TIMER2)
	cpi R16,2
	brne L6
X2:
	.dbline 91
; 	 {
	.dbline 92
; 	  	  CLI();
	cli
	.dbline 93
; 		  TCCR2 = 0;
	clr R2
	out 0x25,R2
	.dbline 94
; 		  TCNT2 = 0;
	out 0x24,R2
	.dbline 95
; 		  OCR2 = (durationx >>8);
	mov R2,R18
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	lsr R2
	out 0x23,R2
	.dbline 97
; 		  
; 		  TCCR2 |= ((1<<CS21) | (1<< CS20)) // prescaler of 64
	in R24,0x25
	ori R24,3
	out 0x25,R24
	sei
	.dbline 102
; 		  
; 		  SEI();
; 	 
; 	 
; 	 }
L6:
L5:
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r durationx 18 c
	.dbsym r timerSelx 16 c
	.dbend
	.dbfunc e timerOn _timerOn fV
;      timerSelx -> R20
	.even
_timerOn::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 113
; }
; 
; /*******************************************************************************
; /* Name timerOn
; /* Desc: Enables the timer interrup.  Warning this function does not initialize
; /* 		 the timer.
; /*
; /*
; /******************************************************************************/
; void timerOn(unsigned char timerSelx)
; {
	.dbline 114
;  	 if (timerSelx == TIMER3)
	cpi R20,3
	brne L9
X3:
	.dbline 115
; 	 {
	.dbline 117
; 	 
; 		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	cli
	.dbline 119
; 	 
; 	 	  ETIMSK |= (1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
	lds R24,125
	ori R24,8
	sts 125,R24
	.dbline 121
; 		  
; 	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	sei
	.dbline 122
; 	 }
	xjmp L10
L9:
	.dbline 123
; 	 else if (timerSelx == TIMER1)
	cpi R20,1
	brne L11
X4:
	.dbline 124
; 	 {
	.dbline 125
; 	  	  CLI();
	cli
	.dbline 126
; 		  TCCR1B = 0;
	clr R2
	out 0x2e,R2
	.dbline 127
; 		  timerReset(TIMER1);
	ldi R16,1
	xcall _timerReset
	.dbline 128
; 		  TCCR1B |= ((1<<CS12) | (1<<CS10)); // START TIMER W/ PRESACALER = 64
	in R24,0x2e
	ori R24,5
	out 0x2e,R24
	.dbline 129
; 		  TIMSK |= (1<<OCIE1B);
	in R24,0x37
	ori R24,8
	out 0x37,R24
	.dbline 131
; 		  
; 		  SEI();
	sei
	.dbline 133
; 	 
; 	 }
	xjmp L12
L11:
	.dbline 135
; 	 
; 	 else if (timerSelx == TIMER2)
	cpi R20,2
	brne L13
X5:
	.dbline 136
; 	 {
	.dbline 137
; 	  	  CLI();
	cli
	.dbline 138
; 		  TCCR2 = 0;
	clr R2
	out 0x25,R2
	.dbline 139
; 		  timerReset(timerSelx);
	mov R16,R20
	xcall _timerReset
	.dbline 140
; 		  TCCR2 |= ((1<<CS21) | (1<< CS20)); // prescaler of 64
	in R24,0x25
	ori R24,3
	out 0x25,R24
	.dbline 141
; 	 	  TIMSK = (1<<OCIE2);
	ldi R24,128
	out 0x37,R24
	.dbline 142
; 		  SEI();
	sei
	.dbline 144
; 		  
; 	 }
L13:
L12:
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r timerSelx 20 c
	.dbend
	.dbfunc e timerOff _timerOff fV
;      timerSelx -> R20
	.even
_timerOff::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 156
; 	 
; }
; 
; /******************************************************************************
; /* Name: timerOff
; /* Desc: Turns the timer interrupts off
; /*
; /*
; /*
; /******************************************************************************/
; void timerOff(unsigned char timerSelx)
; {
	.dbline 157
;  	 if (timerSelx == TIMER3)
	cpi R20,3
	brne L16
X6:
	.dbline 158
; 	 {
	.dbline 160
; 	 
; 		  CLI();				  					//DISABLE GLOBAL INTERRUPTS
	cli
	.dbline 162
; 	 
; 	 	  ETIMSK &= ~(1 << OCIE3B); 				//ENABLE TIMER3 OVERFLOW INTERRUPT
	lds R24,125
	andi R24,247
	sts 125,R24
	.dbline 163
; 	 	  timerReset(timerSelx);
	mov R16,R20
	xcall _timerReset
	.dbline 164
; 	 	  SEI();	   	  	 	  	  	 			//ENABLE GLOBAL INTERRUPTS
	sei
	.dbline 165
; 	 }
	xjmp L17
L16:
	.dbline 166
; 	 else if (timerSelx == TIMER1)
	cpi R20,1
	brne L18
X7:
	.dbline 167
; 	 {
	.dbline 168
; 	  	  CLI();
	cli
	.dbline 169
; 		  TIMSK &= ~(1<<OCIE1B);
	in R24,0x37
	andi R24,247
	out 0x37,R24
	.dbline 170
; 	 	  timerReset(timerSelx);
	mov R16,R20
	xcall _timerReset
	.dbline 171
; 		  SEI();
	sei
	.dbline 173
; 	 
; 	 }
	xjmp L19
L18:
	.dbline 174
; 	 else if (timerSelx == TIMER2)
	cpi R20,2
	brne L20
X8:
	.dbline 175
; 	 {
	.dbline 176
; 	  	  CLI();
	cli
	.dbline 177
; 		  TIMSK &= ~(1<<OCIE2);
	in R24,0x37
	andi R24,127
	out 0x37,R24
	.dbline 178
; 		  timerReset(timerSelx);
	mov R16,R20
	xcall _timerReset
	.dbline 179
; 		  SEI();
	sei
	.dbline 180
; 	 }
L20:
L19:
L17:
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r timerSelx 20 c
	.dbend
	.dbfunc e timerReset _timerReset fV
;      timerSelx -> R16
	.even
_timerReset::
	.dbline -1
	.dbline 186
; 	 
; 
; }
; 
; void timerReset(char timerSelx)
; { 
	.dbline 187
; 	 if (timerSelx == TIMER3)
	cpi R16,3
	brne L23
X9:
	.dbline 188
; 	 {
	.dbline 189
; 	  	TCNT3H = 0;
	clr R2
	sts 137,R2
	.dbline 190
; 		TCNT3L = 0;
	sts 136,R2
	.dbline 191
; 	 }
	xjmp L24
L23:
	.dbline 192
; 	 else if (timerSelx == TIMER1)
	cpi R16,1
	brne L25
X10:
	.dbline 193
; 	 {
	.dbline 194
; 	  	  TCNT1H = 0;	   		  	 		   	 // set timer1 counter to zero
	clr R2
	out 0x2d,R2
	.dbline 195
; 		  TCNT1L = 0;
	out 0x2c,R2
	.dbline 196
; 	 }
	xjmp L26
L25:
	.dbline 197
; 	 else if (timerSelx == TIMER2)
	cpi R16,2
	brne L27
X11:
	.dbline 198
; 	 {
	.dbline 199
; 	  	  TCNT2 = 0;
	clr R2
	out 0x24,R2
	.dbline 200
; 	 }
L27:
L26:
L24:
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r timerSelx 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\TimerLib.c
_prescaleTimer3:
	.blkb 2
	.dbsym s prescaleTimer3 _prescaleTimer3 I
_prescaleTimer2:
	.blkb 2
	.dbsym s prescaleTimer2 _prescaleTimer2 I
_prescaleTimer1:
	.blkb 2
	.dbsym s prescaleTimer1 _prescaleTimer1 I
_time:
	.blkb 1
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; 	 
; 
; }	 
; 
; 
; //unsigned char pushbuttonCounter = 0;
; //unsigned int overflowCounter = 0;
; 
; /*#pragma interrupt_handler externalInterrupt_isr:6
; void externalInterrupt_isr(unsigned char pushbuttonCounter, unsigned int overflowCounter)
; {
;  	 overflowCounter = 0;					//SET OVERFLOW COUNTER TO 0
; 	 pushbuttonCounter++;					//INCREMENT PUSHBUTTON COUNTER
; 	 pushbuttonTimer();						//START PUSHBUTTON TIMER
; 
; }*/
; /*
; #pragma interrupt_handler pushbuttonOverflow_isr:30
; 
; void pushbuttonOverflow_isr(void)
; {
;   	 overflowCounter++;
; 	 
; 	 if ((overflowCounter == 6) && (release1 == 0))  //button held for 3 seconds
; 	 {
; 	  		overflowCounter = 0;
; 			pushbuttonCounter = 4;
; 			//sample rate screen
; 	 }
; 	 if (overflowCounter == 20)	   			 		 //no activity for 10 seconds
; 	 {
; 	  		overflowCounter = 0;
; 			pushbuttonCounter = 0;
; 			PROCESS_VOLUME_SETUP_INFORMATION;
; 	 }
; }*/
; 
; 
; 
; 
