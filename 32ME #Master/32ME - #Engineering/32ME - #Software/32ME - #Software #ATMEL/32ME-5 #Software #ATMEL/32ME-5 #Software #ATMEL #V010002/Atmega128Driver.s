	.module Atmega128Driver.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\RD\RD22-MADI\Software\NEW_LED_DRIV\MADI\ATMEL_FRONT\V010002\Atmega128Driver.c
	.dbfunc e atmelReadPin _atmelReadPin fI
;           data -> R10,R11
;            pin -> R18,R19
;           port -> R16,R17
	.even
_atmelReadPin::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 38
; /********************************************************************************/
; /*			Name:	Atmega128Driver.c        									*/
; /*																				*/
; /*	Descriptions:	Driver for ATmega128							            */ 	   																			
; /*		 			 															*/
; /*	    Revision:	June 2012  			Peter Lo					    		*/
; /*					- Created													*/
; /********************************************************************************/
; 
; 
; #include "Atmega128Driver.h"
; 
; 
; 
; 
; 
; 
; /********************************************************************************/
; /*			Name:	atmelReadPin	        									*/
; /*																				*/
; /*	  Parameters:	*(volatile unsigned char *)port, int pin				    */
; /*					- Port location of pin. Options: PORTA, PORTB, PORTC,       */
; /*					  PORTD PORTE, PORTF, PORTG 		                		*/      
; /*					- Pin location. Options: 00000001, 00000010, 00000100,      */
; /*					  00001000, 00010000, 00100000, 01000000, 10000000          */ 	   																			
; /*		 			 															*/
; /*  Return Value:	int data
; /*		   			- data read from specified input pin.  Data is returned
; /*					  in bit position of specified pin.  All other bits masked	*/
; /*					  to equal 0.
; /*
; /*	Descriptions:	Read data from [pin] of [port].							    */
; /*																				*/
; /********************************************************************************/
; 
; 
; int atmelReadPin(volatile unsigned char *port, int pin)
; {
	.dbline 41
; 	 int data;
; 	 
; 	 if (port == (volatile unsigned char *)0x22)
	cpi R16,34
	ldi R30,0
	cpc R17,R30
	brne L2
X0:
	.dbline 42
; 	 {
	.dbline 43
; 	  	data = PINA;
	in R10,0x19
	clr R11
	.dbline 44
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 45
; 	 }
	xjmp L3
L2:
	.dbline 46
; 	 else if (port == (volatile unsigned char *)0x25)
	cpi R16,37
	ldi R30,0
	cpc R17,R30
	brne L4
X1:
	.dbline 47
; 	 {
	.dbline 48
; 	  	data = PINB;
	in R10,0x16
	clr R11
	.dbline 49
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 50
; 	 }
	xjmp L5
L4:
	.dbline 51
; 	 else if (port == (volatile unsigned char *)0x28)
	cpi R16,40
	ldi R30,0
	cpc R17,R30
	brne L6
X2:
	.dbline 52
; 	 {
	.dbline 53
; 	  	data = PINC;
	in R10,0x13
	clr R11
	.dbline 54
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 55
; 	 }
	xjmp L7
L6:
	.dbline 56
; 	 else if (port == (volatile unsigned char *)0x2B)
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	brne L8
X3:
	.dbline 57
; 	 {
	.dbline 58
; 	  	data = PIND;
	in R10,0x10
	clr R11
	.dbline 59
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 60
; 	 }
	xjmp L9
L8:
	.dbline 61
; 	 else if (port == (volatile unsigned char *)0x2E)
	cpi R16,46
	ldi R30,0
	cpc R17,R30
	brne L10
X4:
	.dbline 62
; 	 {
	.dbline 63
; 	  	data = PINE;
	in R10,0x1
	clr R11
	.dbline 64
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 65
; 	 }
	xjmp L11
L10:
	.dbline 66
; 	 else if (port == (volatile unsigned char *)0x31)
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	brne L12
X5:
	.dbline 67
; 	 {
	.dbline 68
; 	  	data = PINF;
	in R10,0x0
	clr R11
	.dbline 69
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 70
; 	 }
	xjmp L13
L12:
	.dbline 71
; 	 else if (port == (volatile unsigned char *)0x34)
	cpi R16,52
	ldi R30,0
	cpc R17,R30
	brne L14
X6:
	.dbline 72
; 	 {
	.dbline 73
; 	  	data = PING;
	lds R10,99
	clr R11
	.dbline 74
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 75
; 	 }
L14:
L13:
L11:
L9:
L7:
L5:
L3:
	.dbline 76
; 	 return data;
	movw R16,R10
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r data 10 I
	.dbsym r pin 18 I
	.dbsym r port 16 pc
	.dbend
	.dbfunc e atmelReadPinUC _atmelReadPinUC fc
;           data -> R10
;            pin -> R18,R19
;           port -> R16,R17
	.even
_atmelReadPinUC::
	st -y,R10
	.dbline -1
	.dbline 83
; 
; }
; 
; // unsigned char returned.  Same as above version of function.
; 
; unsigned char atmelReadPinUC(volatile unsigned char *port, int pin)
; {
	.dbline 86
; 	 unsigned char data;
; 	 
; 	 if (port == (volatile unsigned char *)0x22)
	cpi R16,34
	ldi R30,0
	cpc R17,R30
	brne L17
X7:
	.dbline 87
; 	 {
	.dbline 88
; 	  	data = PINA;
	in R10,0x19
	.dbline 89
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 90
; 	 }
	xjmp L18
L17:
	.dbline 91
; 	 else if (port == (volatile unsigned char *)0x25)
	cpi R16,37
	ldi R30,0
	cpc R17,R30
	brne L19
X8:
	.dbline 92
; 	 {
	.dbline 93
; 	  	data = PINB;
	in R10,0x16
	.dbline 94
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 95
; 	 }
	xjmp L20
L19:
	.dbline 96
; 	 else if (port == (volatile unsigned char *)0x28)
	cpi R16,40
	ldi R30,0
	cpc R17,R30
	brne L21
X9:
	.dbline 97
; 	 {
	.dbline 98
; 	  	data = PINC;
	in R10,0x13
	.dbline 99
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 100
; 	 }
	xjmp L22
L21:
	.dbline 101
; 	 else if (port == (volatile unsigned char *)0x2B)
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	brne L23
X10:
	.dbline 102
; 	 {
	.dbline 103
; 	  	data = PIND;
	in R10,0x10
	.dbline 104
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 105
; 	 }
	xjmp L24
L23:
	.dbline 106
; 	 else if (port == (volatile unsigned char *)0x2E)
	cpi R16,46
	ldi R30,0
	cpc R17,R30
	brne L25
X11:
	.dbline 107
; 	 {
	.dbline 108
; 	  	data = PINE;
	in R10,0x1
	.dbline 109
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 110
; 	 }
	xjmp L26
L25:
	.dbline 111
; 	 else if (port == (volatile unsigned char *)0x31)
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	brne L27
X12:
	.dbline 112
; 	 {
	.dbline 113
; 	  	data = PINF;
	in R10,0x0
	.dbline 114
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 115
; 	 }
	xjmp L28
L27:
	.dbline 116
; 	 else if (port == (volatile unsigned char *)0x34)
	cpi R16,52
	ldi R30,0
	cpc R17,R30
	brne L29
X13:
	.dbline 117
; 	 {
	.dbline 118
; 	  	data = PING;
	lds R10,99
	.dbline 119
; 		data &= pin;
	mov R2,R10
	clr R3
	and R2,R18
	and R3,R19
	mov R10,R2
	.dbline 120
; 	 }
L29:
L28:
L26:
L24:
L22:
L20:
L18:
	.dbline 121
; 	 return data;
	mov R16,R10
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r pin 18 I
	.dbsym r port 16 pc
	.dbend
	.dbfunc e atmelWrite _atmelWrite fV
;    writeStatus -> R20,R21
;              i -> R10,R11
;     countShift -> R10,R11
;           data -> y+4
;         setPin -> R18,R19
;        setPort -> R16,R17
	.even
_atmelWrite::
	xcall push_xgset300C
	.dbline -1
	.dbline 142
; 
; }
; 
; /********************************************************************************/
; /*			Name:	atmelWrite	        										*/
; /*																				*/
; /*	  Parameters:	int port, int pin, int data								    */
; /*					- Port location of pin. Options: PORTA, PORTB, PORTC,       */
; /*					  PORTD PORTE, PORTF, PORTG 		                		*/      
; /*					- Pin location. Options: 00000001, 00000010, 00000100,      */
; /*					  00001000, 00010000, 00100000, 01000000, 10000000        	*/											
; /*					- sets output pin high or low. Options: ONE, ZERO			*/	 
; /* 	   																			*/
; /*		 			 															*/
; /*  Return Value:	None                   										*/
; /*																				*/
; /*	Descriptions:	Write [data] to [pin] of [port].							*/
; /*																				*/
; /********************************************************************************/
; void atmelWrite(volatile unsigned char *setPort, int setPin, int data )
; {
	.dbline 143
; 	int countShift=0, i=0, writeStatus=1;
	.dbline 143
	clr R10
	clr R11
	.dbline 143
	ldi R20,1
	ldi R21,0
	.dbline 145
; 	// locates the bit position of pin
; 	if (data == 1)
	ldd R24,y+4
	ldd R25,y+5
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L32
X14:
	.dbline 146
; 	{
	.dbline 148
; 	   // write data to port
; 	   *setPort |= setPin;
	movw R30,R16
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 149
; 	}
	xjmp L33
L32:
	.dbline 151
; 	else
; 	{
	.dbline 153
; 	 	// write data to port
; 	 	*setPort &= ~setPin;
	movw R2,R18
	com R2
	com R3
	movw R30,R16
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	std z+0,R4
	.dbline 154
; 	}
L33:
	.dbline -2
L31:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r writeStatus 20 I
	.dbsym r i 10 I
	.dbsym r countShift 10 I
	.dbsym l data 4 I
	.dbsym r setPin 18 I
	.dbsym r setPort 16 pc
	.dbend
	.dbfunc e atmelIOPortInit _atmelIOPortInit fV
;       porttemp -> R14,R15
;        ddrtemp -> R10,R11
; setPullDirection -> R22,R23
;   setDirection -> R20,R21
;         setDDR -> R12,R13
;         setPin -> R18,R19
;        setPort -> R16,R17
	.even
_atmelIOPortInit::
	xcall push_xgsetF0FC
	ldd R12,y+10
	ldd R13,y+11
	ldd R20,y+12
	ldd R21,y+13
	ldd R22,y+14
	ldd R23,y+15
	.dbline -1
	.dbline 177
; }
; 
; /*******************************************************************************
; /* Name: 		 atmelIOPortInit 
; /* Parameters:			setPort: 	PORTA, PORTB, PORTC, PORTD, PORTE
; /* 									PORTF, PORTG
; /*									-Group to which the IO port belongs
; /*						 setPin:	00000001, 00000010, 00000100, 00001000, 00010000
; /*									00100000, 01000000, 10000000 						
; /*									- Location of pin to intialize
; /*				   setDirection: 	IOPORTIN, IOPORTOUT
; /*								    - sets pin as an input or output
; /*			   setPullDirection:	UP, DOWN
; /*			   						- Only neccessary when initializing pin as
; /*									  an input. Will set the input pin to a pull
; /*									  up or pull down state. 	
; /*
; /* Return Value:					None
; /*
; /* Description:						Initializes specified ATmega pin.  
; /******************************************************************************/
; void atmelIOPortInit(volatile unsigned char *setPort, int setPin, volatile unsigned char *setDDR, int setDirection, int setPullDirection)
; {
	.dbline 178
;   	  int ddrtemp = 0, porttemp=0;
	clr R10
	clr R11
	.dbline 178
	clr R14
	clr R15
	.dbline 180
; 	  
; 	  ddrtemp = DDRA;
	in R10,0x1a
	clr R11
	.dbline 181
; 	  porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 184
; 	  
; 	   // PORTA pinx is an input
; 	   if (setDirection == IOPORTIN)
	cpi R20,0
	cpc R20,R21
	breq X19
	xjmp L35
X19:
X15:
	.dbline 185
; 	   {
	.dbline 187
; 	   	  // set pinx as input 
; 		  *setDDR &= ~setPin;
	movw R2,R18
	com R2
	com R3
	movw R30,R12
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	std z+0,R4
	.dbline 188
; 		  ddrtemp = DDRA; 
	in R10,0x1a
	clr R11
	.dbline 191
; 
; 		  // configure input pinx as pull down 
; 		  if (setPullDirection == PULLDOWN)
	cpi R22,0
	cpc R22,R23
	brne L37
X16:
	.dbline 192
; 		  {
	.dbline 193
; 		   	 *setPort &= ~setPin;
	movw R2,R18
	com R2
	com R3
	movw R30,R16
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	std z+0,R4
	.dbline 194
; 			 porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 195
; 		  }
	xjmp L36
L37:
	.dbline 197
; 		  // configure input pinx as pull up
; 		  else if (setPullDirection == PULLUP)
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L36
X17:
	.dbline 198
; 		  {
	.dbline 199
; 		   	 *setPort |= setPin;
	movw R30,R16
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 200
; 			 porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 201
; 		  }
	.dbline 202
; 	   }
	xjmp L36
L35:
	.dbline 204
; 	   // PORTA pinx is an output
; 	   else if (setDirection == IOPORTOUT)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L41
X18:
	.dbline 205
; 	   {
	.dbline 207
; 	   	  // set pinx as output 
; 		  *setDDR |= setPin; 
	movw R30,R12
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 208
; 		  ddrtemp = DDRA;
	in R10,0x1a
	clr R11
	.dbline 209
; 	   }
L41:
L36:
	.dbline -2
L34:
	.dbline 0 ; func end
	xjmp pop_xgsetF0FC
	.dbsym r porttemp 14 I
	.dbsym r ddrtemp 10 I
	.dbsym r setPullDirection 22 I
	.dbsym r setDirection 20 I
	.dbsym r setDDR 12 pc
	.dbsym r setPin 18 I
	.dbsym r setPort 16 pc
	.dbend
; }
