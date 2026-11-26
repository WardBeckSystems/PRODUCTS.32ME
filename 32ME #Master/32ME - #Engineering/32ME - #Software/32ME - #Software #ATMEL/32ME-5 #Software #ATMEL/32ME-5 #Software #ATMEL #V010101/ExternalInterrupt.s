	.module ExternalInterrupt.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\ExternalInterrupt.c
	.dbfunc e interruptTriggerSetup _interruptTriggerSetup fV
;     intTrigger -> R18,R19
;         intPin -> R16,R17
	.even
_interruptTriggerSetup::
	.dbline -1
	.dbline 29
; #include "ExternalInterrupt.h"
; 
; /**************************************************************************************************/
; /*  Name: externalInterruptInit
; /*  Parameters are set in ExternalInterrupt.h
; /*  Refer to ExternalInterrupt.h for parameter options.
; /*  Function should be placed in main program and only be called once
; /*  Function should be called in the following format
; /*  externalInterruptInit(&INTPORT, &INTPIN, &INTDDR, &INTPULL, &INTTRIG);
; /**************************************************************************************************/
; 
; //interrupt handler definition must be defined based on which pin is used
; //Ex.  If your external interrupt is on PORTE BIT4 use:
; //#pragma interrupt_handler externalInterrupt_isr:iv_EXT_INT4
; //This statement and its related code should be placed in a file related to your interrupt.
; 
; /***************function prototypes************/
; 
; //void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger);
; //void interruptTriggerSetup(int intPin, int intTrigger);
; //void interruptEnable(int intPin);
; /**********************************************/
; 
; /**********************************************/
; //This function sets the interrupt trigger bits ISCn1 and ISCn0
; //where n corresponds to the external interrupt port
; //Ex. PORT D BIT 0 will set ISC01 and ISC00
; void interruptTriggerSetup(int intPin, int intTrigger)
; {
	.dbline 30
;  	 if (intPin == BIT0)
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L2
X0:
	.dbline 31
; 	 {
	.dbline 32
;    	 	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L4
X1:
	.dbline 33
;    		{
	.dbline 34
;    	  	   EICRA &= ~((1 << ISC01) | (1 << ISC00));
	lds R24,106
	andi R24,252
	sts 106,R24
	.dbline 35
;    		}
L4:
	.dbline 36
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L6
X2:
	.dbline 37
;    		{
	.dbline 38
;    	  	   EICRA |= (1 << ISC01);
	lds R24,106
	ori R24,2
	sts 106,R24
	.dbline 39
; 	  	   EICRA &= ~(1 << ISC00);
	lds R24,106
	andi R24,254
	sts 106,R24
	.dbline 40
;    		}
L6:
	.dbline 41
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L8
X3:
	.dbline 42
;    		{
	.dbline 43
;    	  	   EICRA |= ((1 << ISC01) | (1 << ISC00));
	lds R24,106
	ori R24,3
	sts 106,R24
	.dbline 44
;    		}
L8:
	.dbline 45
; 	 }
L2:
	.dbline 46
; 	 if (intPin == BIT1)
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne L10
X4:
	.dbline 47
; 	 {
	.dbline 48
;    	  	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L12
X5:
	.dbline 49
;    		{
	.dbline 50
;    	 	   EICRA &= ~((1 << ISC11) | (1 << ISC10));
	lds R24,106
	andi R24,243
	sts 106,R24
	.dbline 51
;    		}
L12:
	.dbline 52
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L14
X6:
	.dbline 53
;    		{
	.dbline 54
;    	  	   EICRA |= (1 << ISC11);
	lds R24,106
	ori R24,8
	sts 106,R24
	.dbline 55
; 	 	   EICRA &= ~(1 << ISC10);
	lds R24,106
	andi R24,251
	sts 106,R24
	.dbline 56
;    		}
L14:
	.dbline 57
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L16
X7:
	.dbline 58
;    		{
	.dbline 59
;    	  	   EICRA |= ((1 << ISC11) | (1 << ISC10));
	lds R24,106
	ori R24,12
	sts 106,R24
	.dbline 60
;    		}
L16:
	.dbline 61
; 	 }
L10:
	.dbline 62
; 	 if (intPin == BIT2)
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne L18
X8:
	.dbline 63
; 	 {
	.dbline 64
;    	 	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L20
X9:
	.dbline 65
;    		{
	.dbline 66
;    	  	   EICRA &= ~((1 << ISC21) | (1 << ISC20));
	lds R24,106
	andi R24,207
	sts 106,R24
	.dbline 67
;    		}
L20:
	.dbline 68
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L22
X10:
	.dbline 69
;    		{
	.dbline 70
;    	  	   EICRA |= (1 << ISC21);
	lds R24,106
	ori R24,32
	sts 106,R24
	.dbline 71
; 	  	   EICRA &= ~(1 << ISC20);
	lds R24,106
	andi R24,239
	sts 106,R24
	.dbline 72
;    		}
L22:
	.dbline 73
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L24
X11:
	.dbline 74
;    		{
	.dbline 75
;    	  	   EICRA |= ((1 << ISC21) | (1 << ISC20));
	lds R24,106
	ori R24,48
	sts 106,R24
	.dbline 76
;    		}
L24:
	.dbline 77
; 	 }
L18:
	.dbline 78
; 	 if (intPin == BIT3)
	cpi R16,8
	ldi R30,0
	cpc R17,R30
	brne L26
X12:
	.dbline 79
; 	 {
	.dbline 80
;    	 	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L28
X13:
	.dbline 81
;    		{
	.dbline 82
;    	  	   EICRA &= ~((1 << ISC31) | (1 << ISC30));
	lds R24,106
	andi R24,63
	sts 106,R24
	.dbline 83
;    		}
L28:
	.dbline 84
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L30
X14:
	.dbline 85
;    		{
	.dbline 86
;    	  	   EICRA |= (1 << ISC31);
	lds R24,106
	ori R24,128
	sts 106,R24
	.dbline 87
; 	  	   EICRA &= ~(1 << ISC30);
	lds R24,106
	andi R24,191
	sts 106,R24
	.dbline 88
;    		}
L30:
	.dbline 89
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L32
X15:
	.dbline 90
;    		{
	.dbline 91
;    	  	   EICRA |= ((1 << ISC31) | (1 << ISC30));
	lds R24,106
	ori R24,192
	sts 106,R24
	.dbline 92
;    		}
L32:
	.dbline 93
; 	 }
L26:
	.dbline 94
; 	 if (intPin == BIT4)
	cpi R16,16
	ldi R30,0
	cpc R17,R30
	brne L34
X16:
	.dbline 95
; 	 {
	.dbline 96
;    	  	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L36
X17:
	.dbline 97
;    		{
	.dbline 98
;    	  	   EICRB &= ~((1 << ISC41) | (1 << ISC40));
	in R24,0x3a
	andi R24,252
	out 0x3a,R24
	.dbline 99
;    		}
L36:
	.dbline 100
; 		if (intTrigger == TOGGLE)
	cpi R18,1
	ldi R30,0
	cpc R19,R30
	brne L38
X18:
	.dbline 101
;    		{
	.dbline 102
;    	  	   EICRB &= ~(1 << ISC41);
	in R24,0x3a
	andi R24,253
	out 0x3a,R24
	.dbline 103
; 	  	   EICRB |= (1 << ISC40);
	in R24,0x3a
	ori R24,1
	out 0x3a,R24
	.dbline 104
;    		}
L38:
	.dbline 105
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L40
X19:
	.dbline 106
;    		{
	.dbline 107
;    	  	   EICRB |= (1 << ISC41);
	in R24,0x3a
	ori R24,2
	out 0x3a,R24
	.dbline 108
; 	  	   EICRB &= ~(1 << ISC40);
	in R24,0x3a
	andi R24,254
	out 0x3a,R24
	.dbline 109
;    		}
L40:
	.dbline 110
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L42
X20:
	.dbline 111
;    		{
	.dbline 112
;    	  	   EICRB |= ((1 << ISC41) | (1 << ISC40));
	in R24,0x3a
	ori R24,3
	out 0x3a,R24
	.dbline 113
;    		}
L42:
	.dbline 114
; 	 }	
L34:
	.dbline 115
; 	 if (intPin == BIT5)
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	brne L44
X21:
	.dbline 116
; 	 {
	.dbline 117
;    	  	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L46
X22:
	.dbline 118
;    		{
	.dbline 119
;    	  	   EICRB &= ~((1 << ISC51) | (1 << ISC50));
	in R24,0x3a
	andi R24,243
	out 0x3a,R24
	.dbline 120
;    		}
L46:
	.dbline 121
;    		if (intTrigger == TOGGLE)
	cpi R18,1
	ldi R30,0
	cpc R19,R30
	brne L48
X23:
	.dbline 122
;    		{
	.dbline 123
;    	  	   EICRB &= ~(1 << ISC51);
	in R24,0x3a
	andi R24,247
	out 0x3a,R24
	.dbline 124
; 	  	   EICRB |= (1 << ISC50);
	in R24,0x3a
	ori R24,4
	out 0x3a,R24
	.dbline 125
;    		}
L48:
	.dbline 126
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L50
X24:
	.dbline 127
;    		{
	.dbline 128
;    	  	   EICRB |= (1 << ISC51);
	in R24,0x3a
	ori R24,8
	out 0x3a,R24
	.dbline 129
; 	  	   EICRB &= ~(1 << ISC50);
	in R24,0x3a
	andi R24,251
	out 0x3a,R24
	.dbline 130
;    		}
L50:
	.dbline 131
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L52
X25:
	.dbline 132
;    		{
	.dbline 133
;    	  	   EICRB |= ((1 << ISC51) | (1 << ISC50));
	in R24,0x3a
	ori R24,12
	out 0x3a,R24
	.dbline 134
;    		}
L52:
	.dbline 135
; 	 }
L44:
	.dbline 136
; 	 if (intPin == BIT6)
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	brne L54
X26:
	.dbline 137
; 	 {   
	.dbline 138
;    	 	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L56
X27:
	.dbline 139
;    		{
	.dbline 140
;    	  	   EICRB &= ~((1 << ISC61) | (1 << ISC60));
	in R24,0x3a
	andi R24,207
	out 0x3a,R24
	.dbline 141
;    		}
L56:
	.dbline 142
;    		if (intTrigger == TOGGLE)
	cpi R18,1
	ldi R30,0
	cpc R19,R30
	brne L58
X28:
	.dbline 143
;    		{
	.dbline 144
;    	  	   EICRB &= ~(1 << ISC61);
	in R24,0x3a
	andi R24,223
	out 0x3a,R24
	.dbline 145
; 	  	   EICRB |= (1 << ISC60);
	in R24,0x3a
	ori R24,16
	out 0x3a,R24
	.dbline 146
;    		}
L58:
	.dbline 147
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L60
X29:
	.dbline 148
;    		{
	.dbline 149
;    	  	   EICRB |= (1 << ISC61);
	in R24,0x3a
	ori R24,32
	out 0x3a,R24
	.dbline 150
; 	  	   EICRB &= ~(1 << ISC60);
	in R24,0x3a
	andi R24,239
	out 0x3a,R24
	.dbline 151
;    		}
L60:
	.dbline 152
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L62
X30:
	.dbline 153
;    		{
	.dbline 154
;    	  	   EICRB |= ((1 << ISC61) | (1 << ISC60));
	in R24,0x3a
	ori R24,48
	out 0x3a,R24
	.dbline 155
;    		}
L62:
	.dbline 156
; 	 }
L54:
	.dbline 157
; 	 if (intPin == BIT7)
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	brne L64
X31:
	.dbline 158
; 	 {
	.dbline 159
;    	  	if (intTrigger == ACTIVELOW)
	cpi R18,0
	cpc R18,R19
	brne L66
X32:
	.dbline 160
;    		{
	.dbline 161
;    	  	   EICRB &= ~((1 << ISC71) | (1 << ISC70));
	in R24,0x3a
	andi R24,63
	out 0x3a,R24
	.dbline 162
;    		}
L66:
	.dbline 163
;    		if (intTrigger == TOGGLE)
	cpi R18,1
	ldi R30,0
	cpc R19,R30
	brne L68
X33:
	.dbline 164
;    		{
	.dbline 165
;    	  	   EICRB &= ~(1 << ISC71);
	in R24,0x3a
	andi R24,127
	out 0x3a,R24
	.dbline 166
; 	  	   EICRB |= (1 << ISC70);
	in R24,0x3a
	ori R24,64
	out 0x3a,R24
	.dbline 167
;    		}
L68:
	.dbline 168
;    		if (intTrigger == FALLINGEDGE)
	cpi R18,2
	ldi R30,0
	cpc R19,R30
	brne L70
X34:
	.dbline 169
;    		{
	.dbline 170
;    	  	   EICRB |= (1 << ISC71);
	in R24,0x3a
	ori R24,128
	out 0x3a,R24
	.dbline 171
; 	  	   EICRB &= ~(1 << ISC70);
	in R24,0x3a
	andi R24,191
	out 0x3a,R24
	.dbline 172
;    		}
L70:
	.dbline 173
;    		if (intTrigger == RISINGEDGE)
	cpi R18,3
	ldi R30,0
	cpc R19,R30
	brne L72
X35:
	.dbline 174
;    		{
	.dbline 175
;    	  	   EICRB |= ((1 << ISC71) | (1 << ISC70));
	in R24,0x3a
	ori R24,192
	out 0x3a,R24
	.dbline 176
;    		}
L72:
	.dbline 177
; 	 }
L64:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r intTrigger 18 I
	.dbsym r intPin 16 I
	.dbend
	.dbfunc e interruptEnable _interruptEnable fV
;         intPin -> R16,R17
	.even
_interruptEnable::
	.dbline -1
	.dbline 183
; }
; //This function sets the interrupt enable bit INTn
; //where n corresponds to the external interrupt port being used.
; //Ex. PORT D BIT 0 will set the EIMSK INT0 bit.
; void interruptEnable(int intPin)
; {
	.dbline 184
;  	 if (intPin == BIT0)
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne L75
X36:
	.dbline 185
;    	 {
	.dbline 186
;    	  	EIMSK |= (1 << INT0);
	in R24,0x39
	ori R24,1
	out 0x39,R24
	.dbline 187
;    	 }
L75:
	.dbline 188
; 	 if (intPin == BIT1)
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne L77
X37:
	.dbline 189
;    	 {
	.dbline 190
;    	  	EIMSK |= (1 << INT1);
	in R24,0x39
	ori R24,2
	out 0x39,R24
	.dbline 191
;    	 }
L77:
	.dbline 192
; 	 if (intPin == BIT2)
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne L79
X38:
	.dbline 193
;    	 {
	.dbline 194
;       	EIMSK |= (1 << INT2);
	in R24,0x39
	ori R24,4
	out 0x39,R24
	.dbline 195
; 	 }
L79:
	.dbline 196
; 	 if (intPin == BIT3)
	cpi R16,8
	ldi R30,0
	cpc R17,R30
	brne L81
X39:
	.dbline 197
;    	 {
	.dbline 198
;       	EIMSK |= (1 << INT3);
	in R24,0x39
	ori R24,8
	out 0x39,R24
	.dbline 199
;      }
L81:
	.dbline 200
; 	 if (intPin == BIT4)
	cpi R16,16
	ldi R30,0
	cpc R17,R30
	brne L83
X40:
	.dbline 201
;    	 {
	.dbline 202
;       	EIMSK |= (1 << INT4);
	in R24,0x39
	ori R24,16
	out 0x39,R24
	.dbline 203
;      }
L83:
	.dbline 204
; 	 if (intPin == BIT5)
	cpi R16,32
	ldi R30,0
	cpc R17,R30
	brne L85
X41:
	.dbline 205
;    	 {
	.dbline 206
;   	     EIMSK |= (1 << INT5);
	in R24,0x39
	ori R24,32
	out 0x39,R24
	.dbline 207
;      }
L85:
	.dbline 208
; 	 if (intPin == BIT6)
	cpi R16,64
	ldi R30,0
	cpc R17,R30
	brne L87
X42:
	.dbline 209
;    	 {
	.dbline 210
;       	EIMSK |= (1 << INT6);
	in R24,0x39
	ori R24,64
	out 0x39,R24
	.dbline 211
;      }
L87:
	.dbline 212
; 	 if (intPin == BIT7)
	cpi R16,128
	ldi R30,0
	cpc R17,R30
	brne L89
X43:
	.dbline 213
;    	 {
	.dbline 214
;       	EIMSK |= (1 << INT7);
	in R24,0x39
	ori R24,128
	out 0x39,R24
	.dbline 215
;      }
L89:
	.dbline -2
L74:
	.dbline 0 ; func end
	ret
	.dbsym r intPin 16 I
	.dbend
	.dbfunc e externalInterruptInit _externalInterruptInit fV
;     intTrigger -> y+12
;  intPullUpDown -> R20,R21
;         intDDR -> R14,R15
;         intPin -> R10,R11
;        intPort -> R12,R13
	.even
_externalInterruptInit::
	xcall push_xgset30FC
	movw R10,R18
	movw R12,R16
	ldd R14,y+8
	ldd R15,y+9
	ldd R20,y+10
	ldd R21,y+11
	.dbline -1
	.dbline 222
; }       
; 
; //This function sets the Port and Pin assignments for the interrupt
; //and calls the previous functions (interruptEnable and interruptTriggerSetup)
; //to enable the interrupt and set the trigger type.
; void externalInterruptInit(volatile unsigned char *intPort, int intPin, volatile unsigned char *intDDR, int intPullUpDown, int intTrigger)
; {
	.dbline 225
;  	 //if (intPort == &INTPORT)
;    	 //{
; 		*intDDR &= ~intPin;
	movw R2,R10
	com R2
	com R3
	movw R30,R14
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	std z+0,R4
	.dbline 227
;    
;    		if (intPullUpDown == PULL_DOWN)
	cpi R20,0
	cpc R20,R21
	brne L92
X44:
	.dbline 228
;    		{
	.dbline 229
; 		   *intPort &= ~intPin;
	movw R2,R10
	com R2
	com R3
	movw R30,R12
	ldd R4,z+0
	clr R5
	and R4,R2
	and R5,R3
	std z+0,R4
	.dbline 230
; 		}
	xjmp L93
L92:
	.dbline 231
;    		else if (intPullUpDown == PULL_UP)
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne L94
X45:
	.dbline 232
;    		{
	.dbline 233
; 	   	   *intPort |= intPin;
	movw R30,R12
	ldd R2,z+0
	clr R3
	or R2,R10
	or R3,R11
	std z+0,R2
	.dbline 234
; 		}
L94:
L93:
	.dbline 237
;      //}
; 	
; 	 interruptEnable(intPin);
	movw R16,R10
	xcall _interruptEnable
	.dbline 238
; 	 interruptTriggerSetup(intPin, intTrigger);
	ldd R18,y+12
	ldd R19,y+13
	movw R16,R10
	xcall _interruptTriggerSetup
	.dbline -2
L91:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym l intTrigger 12 I
	.dbsym r intPullUpDown 20 I
	.dbsym r intDDR 14 pc
	.dbsym r intPin 10 I
	.dbsym r intPort 12 pc
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\ExternalInterrupt.c
_time:
	.blkb 1
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; 	
; }
