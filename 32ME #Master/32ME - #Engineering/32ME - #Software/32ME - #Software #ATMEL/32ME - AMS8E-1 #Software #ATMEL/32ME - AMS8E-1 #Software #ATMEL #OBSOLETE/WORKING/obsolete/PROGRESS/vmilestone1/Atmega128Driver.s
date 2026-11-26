	.module Atmega128Driver.c
	.area text(rom, con, rel)
	.dbfile H:\Engineering\WBSProducts\ME\32ME\Software\ATMEL\ams8-5\WORKING\CURRENT\Atmega128Driver.c
	.dbfunc e atmelReadPin _atmelReadPin fI
;           data -> R10,R11
;            pin -> R18,R19
;           port -> R16,R17
	.even
_atmelReadPin::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 34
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
	.dbline 37
; 	 int data;
; 	 
; 	 if (port == (volatile unsigned char *)0x22)
	cpi R16,34
	ldi R30,0
	cpc R17,R30
	brne L2
X0:
	.dbline 38
; 	 {
	.dbline 39
; 	  	data = PINA;
	in R10,0x19
	clr R11
	.dbline 40
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 41
; 	 }
	xjmp L3
L2:
	.dbline 42
; 	 else if (port == (volatile unsigned char *)0x25)
	cpi R16,37
	ldi R30,0
	cpc R17,R30
	brne L4
X1:
	.dbline 43
; 	 {
	.dbline 44
; 	  	data = PINB;
	in R10,0x16
	clr R11
	.dbline 45
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 46
; 	 }
	xjmp L5
L4:
	.dbline 47
; 	 else if (port == (volatile unsigned char *)0x28)
	cpi R16,40
	ldi R30,0
	cpc R17,R30
	brne L6
X2:
	.dbline 48
; 	 {
	.dbline 49
; 	  	data = PINC;
	in R10,0x13
	clr R11
	.dbline 50
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 51
; 	 }
	xjmp L7
L6:
	.dbline 52
; 	 else if (port == (volatile unsigned char *)0x2B)
	cpi R16,43
	ldi R30,0
	cpc R17,R30
	brne L8
X3:
	.dbline 53
; 	 {
	.dbline 54
; 	  	data = PIND;
	in R10,0x10
	clr R11
	.dbline 55
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 56
; 	 }
	xjmp L9
L8:
	.dbline 57
; 	 else if (port == (volatile unsigned char *)0x2E)
	cpi R16,46
	ldi R30,0
	cpc R17,R30
	brne L10
X4:
	.dbline 58
; 	 {
	.dbline 59
; 	  	data = PINE;
	in R10,0x1
	clr R11
	.dbline 60
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 61
; 	 }
	xjmp L11
L10:
	.dbline 62
; 	 else if (port == (volatile unsigned char *)0x31)
	cpi R16,49
	ldi R30,0
	cpc R17,R30
	brne L12
X5:
	.dbline 63
; 	 {
	.dbline 64
; 	  	data = PINF;
	in R10,0x0
	clr R11
	.dbline 65
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 66
; 	 }
	xjmp L13
L12:
	.dbline 67
; 	 else if (port == (volatile unsigned char *)0x34)
	cpi R16,52
	ldi R30,0
	cpc R17,R30
	brne L14
X6:
	.dbline 68
; 	 {
	.dbline 69
; 	  	data = PING;
	lds R10,99
	clr R11
	.dbline 70
; 		data &= pin;
	and R10,R18
	and R11,R19
	.dbline 71
; 	 }
L14:
L13:
L11:
L9:
L7:
L5:
L3:
	.dbline 72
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
	.dbline 93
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
	.dbline 94
; 	int countShift=0, i=0, writeStatus=1;
	.dbline 94
	clr R10
	clr R11
	.dbline 94
	ldi R20,1
	ldi R21,0
	.dbline 96
; 	// locates the bit position of pin
; 	if (data == 1)
	ldd R24,y+4
	ldd R25,y+5
	cpi R24,1
	ldi R30,0
	cpc R25,R30
	brne L17
X7:
	.dbline 97
; 	{
	.dbline 99
; 	   // write data to port
; 	   *setPort |= setPin;
	movw R30,R16
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 100
; 	}
	xjmp L18
L17:
	.dbline 102
; 	else
; 	{
	.dbline 104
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
	.dbline 105
; 	}
L18:
	.dbline -2
L16:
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
	.dbline 128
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
	.dbline 129
;   	  int ddrtemp = 0, porttemp=0;
	clr R10
	clr R11
	.dbline 129
	clr R14
	clr R15
	.dbline 131
; 	  
; 	  ddrtemp = DDRA;
	in R10,0x1a
	clr R11
	.dbline 132
; 	  porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 135
; 	  
; 	   // PORTA pinx is an input
; 	   if (setDirection == IOPORTIN)
	cpi R20,0
	cpc R20,R21
	breq X12
	xjmp L20
X12:
X8:
	.dbline 136
; 	   {
	.dbline 138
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
	.dbline 139
; 		  ddrtemp = DDRA; 
	in R10,0x1a
	clr R11
	.dbline 142
; 
; 		  // configure input pinx as pull down 
; 		  if (setPullDirection == PULLDOWN)
	cpi R22,0
	cpc R22,R23
	brne L22
X9:
	.dbline 143
; 		  {
	.dbline 144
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
	.dbline 145
; 			 porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 146
; 		  }
	xjmp L21
L22:
	.dbline 148
; 		  // configure input pinx as pull up
; 		  else if (setPullDirection == PULLUP)
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	brne L21
X10:
	.dbline 149
; 		  {
	.dbline 150
; 		   	 *setPort |= setPin;
	movw R30,R16
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 151
; 			 porttemp = PORTA;
	in R14,0x1b
	clr R15
	.dbline 152
; 		  }
	.dbline 153
; 	   }
	xjmp L21
L20:
	.dbline 155
; 	   // PORTA pinx is an output
; 	   else if (setDirection == IOPORTOUT)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L26
X11:
	.dbline 156
; 	   {
	.dbline 158
; 	   	  // set pinx as output 
; 		  *setDDR |= setPin; 
	movw R30,R12
	ldd R2,z+0
	clr R3
	or R2,R18
	or R3,R19
	std z+0,R2
	.dbline 159
; 		  ddrtemp = DDRA;
	in R10,0x1a
	clr R11
	.dbline 160
; 	   }
L26:
L21:
	.dbline -2
L19:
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
