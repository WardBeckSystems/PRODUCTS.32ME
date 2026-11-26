/******************************************************************************/
/*
/* Rev: March 21, 2013 c) c) When in ie. Volume menu and knob is rotated to display
/*					      current volume level.  If knob is pressed before the
/*						  volume level times out, I see the screen flicker 
/*						  "Volume" before changing to the "Mon Sel" menu.  Turns out
/*						  to resolve this problem, the sequence in which I request
/*						  my Data is very important.  The sequence should be in
/*						  the following:
/*
/*						  	  rotationDirectionx = rotEncGetRotation();
/*	 					  	  lastActionx = rotEncGetLastAction();	  
/*						  	  currentLevelx = rotEncGetLevel();
/*	 					  	  currentPairx = rotEncGetPair();
/*	 					  	  currentGroupx = rotEncGetGroup();
/*	 					  	  currentSampleRatex = rotEncGetSampleRate();
/*	 					  	  serviceRequiredx = rotEncGetServiceReqFlag();
/*						  	  currentStatex = rotEncGetCurrentState(); -- very last item!
/*
/*		March 26, 2013	 Revision to fix the unresponsiveness of pair selector.  At times the pair select
/*			  	  		 LED would require 3 seconds before updating.	 
/*
/* 		March 27, 2013   discovered that when I programmed 32ME-5 boards fresh from production for the 
/*			  	  		 first time, the "Group Sel" and "SR Sel"(sample rate) data was not being displayed on the character display.
/*			             but the groups were successfully being changed as seen on meters.  The rpoblem is due
/*						 to the software loading the incorrect group select data from eeprom.  Bit mask with BIT0 / 0x03 respectively
/*						 resolved the problem on loading of eeprom data.
/*		March 27, 2013 b) Discovered that sometimes sample rate selection is not responsive, just like
/*			  	  	   	  the "Mon Sel" monitor/pair selector.  will need to fix.
/*
/*
/*
/*
/*
/*
/******************************************************************************/


#include "Main2.h"

static unsigned char pState = 1, pState1 = 1, pState2 = 1, pState3 = 1, serviceReqFlag1 = SERVICEREQFLAGNO, serviceReqFlag0 = SERVICEREQFLAGNO, serviceReqFlag = SERVICEREQFLAGNO;
unsigned char thirtyTwoMEAudioStatus = 0;
static unsigned char volume_hundreds, volume_tens, volume_ones;
static unsigned char previousState = 1;


char Volume[] = {SPACE, chV, cho, chl, chu, chm, che, SPACE, NULL};
char PairSel[] = {chM, cho, chn, SPACE, chS, che, chl, SPACE, NULL};
char groupSelectTitle[] = {chG, chr, chp, SPACE, chS, che, chl, SPACE, NULL};
char groupSelected[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char sampleRateTitle[] = {SPACE, chS, chR, SPACE, chS, che, chl, SPACE, NULL};
char sampleRateSelected[] = {SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
char line2[] =    {NO7, NO5, OMEGA, SPACE, chL, cho, chR, cho, NULL};
char line4[] =    {SPACE, SPACE, SPACE, SPACE, SPACE, chV, cho, chl, NULL};
char line5[] = {SPACE, SPACE, DASH, NO6, NO0, SPACE, chd, chB, NULL};
//Ali-Rem char softwareVersion[] = {NO0, NO1, chA, chV, NO0, NO0, NO0, NO0, NULL};
char softwareVersion[] = {NO0, NO1, chA, chV, NO0, NO1, NO0, NO0, NULL}; //Ali-Add

extern unsigned char pairSelect;

static unsigned char previousPair = 10; // March 26, 2013 added bug w/ pair select unresponsiveness
static unsigned char previousSampleRate = 0; // March 27, 2013 b) to resolve unsresponsiveness of sample rate
	   				 					     // selector.


static void wait_ms(int time);
static unsigned char mainSystemNeedsUpdating(unsigned char currentPairx, unsigned char currentSampleRatex);

void main()
{
 	 /*======== Initializations =============*/
	 wait_ms(10);
	 mainAllInit();
	 // set external interrupt for encoder rotation
	 
	 mainPreMainLoopUpdateSystem();
	 mainDisplaySoftwareVersionUntilFirstActuation();
	
	
	 NOP(); // debug purpose
	 
 	 // Main loop of code
	 while (1)
	 {
	  	   // call communication routine when change detected
	 	   // call display routines when change detected
	 
	 	   mainUpdateSystem();
	 
	 
	 } //while(1)





}


/******************************************************************************/
/* Name: mainDisplaySoftwareVersionUntilFirstActuation
/* Desc: function displays the current software version on 8 character display
/* 		 until user pushes a push button on front panel.
/*
/*
/*
/******************************************************************************/
void mainDisplaySoftwareVersionUntilFirstActuation(void)
{
 	 unsigned char lastActionx = 0, serviceRequiredx = 0;
	 
	 SIEMENS8_lcd_display(softwareVersion);
	 
	 lastActionx = rotEncGetLastAction();
	 
	 // when first actuation is detected on knob, exit while loop.
	 while ((serviceRequiredx==SERVICEREQFLAGNO)&&(lastActionx != LASTACTIONPUSH))
	 {
	  	   serviceRequiredx = rotEncGetServiceReqFlag();
		   lastActionx = rotEncGetLastAction();
	 }
	 
	 NOP();

}


/*========================== 32ME BEHAVIOR ===================================*/
/******************************************************************************/
/* Name: mainPreMainLoopUpdateSystem
/* Desc: call before the main loop to update the display to show the boot up default
/* 		 state and information.  
/*
/******************************************************************************/
void mainPreMainLoopUpdateSystem(void)
{
 	 	unsigned char lastActionx = 0, rotationDirectionx = 0, currentStatex = 0, currentLevelx= 0, currentPairx= 0, currentGroupx = 0, currentSampleRatex = 0, serviceRequiredx = 0;
	 
	 
	 
	 	// Test to see if rotary encoder has been actuated by either push or rotation
	 	rotationDirectionx = rotEncGetRotation();
	 	currentStatex = rotEncGetCurrentState();
	 	currentLevelx = rotEncGetLevel();
	 	currentPairx = rotEncGetPair();
	 	currentGroupx = rotEncGetGroup();
		currentSampleRatex = rotEncGetSampleRate();
		serviceRequiredx = 0;//rotEncGetServiceRequired();
		
		
	 	//March 27, 2013 (& 0x03) added to next line to prevent incorrect data being loaded from eeprom.
		currentSampleRatex = (RECALL2(SAMPLERATEDATAADDRESS) & 0x03);// recall stored sample rate setting from eeprom
	 	rotEncSetCurrentSampleRate(currentSampleRatex);		// and update system with this value.
		
		//March 27, 2013 (& BIT0) added to next line to prevent incorrect data being loaded from eeprom.
		currentGroupx = (RECALL2(GROUPSELECTIONDATAADDRESS)& BIT0); //recall stored group selection setting from eeprom
		rotEncSetCurrentGroup(currentGroupx);				// and update system with this value.
		
		
		
		lastActionx = rotEncGetLastAction();

		mainFunctionalStateMachine(lastActionx, rotationDirectionx, currentStatex, currentLevelx, currentPairx, currentGroupx, currentSampleRatex, serviceRequiredx);
 
		
}

/******************************************************************************/
/* Name mainUpdateSystem()
/* Desc: same as mainFunctionalStateMachine but goes into state machine with out
/*       running conditional checks first.  used to update system the first time 
/*		 software runs.  If not, then display will show blank on power-up
/*
/*
/******************************************************************************/

void mainUpdateSystem(void)
{
 	 	unsigned char lastActionx = 0, rotationDirectionx = 0, currentStatex = 0, currentLevelx= 0, currentPairx= 0, currentGroupx = 0, currentSampleRatex = 0, serviceRequiredx = 0;
	 
	 
	 
	 	// Test to see if rotary encoder has been actuated by either push or rotation
	 	
		rotationDirectionx = rotEncGetRotation();
	 	//currentStatex = rotEncGetCurrentState(); March 21, 2013 - bug c
	 	lastActionx = rotEncGetLastAction();	   // Added March 21, 2013 - bug c
		currentLevelx = rotEncGetLevel();
	 	currentPairx = rotEncGetPair();
	 	currentGroupx = rotEncGetGroup();
	 	currentSampleRatex = rotEncGetSampleRate();
	 	//lastActionx = rotEncGetLastAction();	   commented out March 21, 2013 - bug c
		serviceRequiredx = rotEncGetServiceReqFlag();
		
		currentStatex = rotEncGetCurrentState(); // added March 21, 2013 - bug c
	 
	 	 // setup serviceRequiredx flag so that I run the mainFunctionalStateMachine more than 1 iteration.
		 // i've noticed that when this function is only run one time, the 8 character display doesn't always
		 // update itself.
	 	 if ((serviceRequiredx == SERVICEREQFLAGYES) && (currentStatex == previousState))
		 {
		  		serviceReqFlag1 = SERVICEREQFLAGYES;
				serviceReqFlag0 = SERVICEREQFLAGYES;
				serviceReqFlag = SERVICEREQFLAGYES;
		 }
	 	
	 
//	  	 if ((rotationDirectionx == ROTENCNOROTATION)&& (pState == currentStatex))
	  	 
		 
		 
		 if (mainSystemNeedsUpdating(currentPairx, currentSampleRatex)) // ,currentSampleRatex  added March 27, 2013 b)
		 { // entire "if" conditional added March 26, 2013 to repair bug with pair select LED not updating
		   // on time.  instead took 3 seconds to update.
		   	  mainFunctionalStateMachine(lastActionx, rotationDirectionx, currentStatex, currentLevelx, currentPairx, currentGroupx, currentSampleRatex, serviceRequiredx);
 
		 }
		 
		 else if (serviceReqFlag == SERVICEREQFLAGNO)
	 	 { // No actuation detected on rotary encoder.  do nothing.
	   	   	  NOP();
	 	 }
	 	 
	 	 //else
	 	
		 else if (currentStatex == previousState) // modified jan. 16, 2013
	 	 {
	  	  	 mainFunctionalStateMachine(lastActionx, rotationDirectionx, currentStatex, currentLevelx, currentPairx, currentGroupx, currentSampleRatex, serviceRequiredx);
 
	 	 } // else
		 
		 else // added jan. 16, 2013
	 	 {
		  	  //do nothing
		 }
	 	 // allows this function to update a few times when knob actuated.  When this function is only run
		 // 1 time i've noticed that the character display doesn't always update.
		 serviceReqFlag = serviceReqFlag0;
		 serviceReqFlag0 = serviceReqFlag1;
		 serviceReqFlag1 = serviceRequiredx;
		 
		 previousState = currentStatex; // Neccessary because when cycling through menus by pressing
		 			   	 				// the knob sometimes I will see the 8 char display flicker
										// back to the current Title menu belonging to current state ie. "Volume"
										// before displaying the title menu for the next State ie. "Grp Sel".
										// this is apparent when I'm in Volume menu, then rotate knob to make a selection
										// and press the knob to goto the next state "Grp Sel".
		 
		 // allows this function to update a few times when knob actuated.
	 	 //pState = pState1;
	 	 //pState3 = pState2;
		 //pState2 = pState1;
		 //pState1 = currentStatex; 
		 
		 previousPair = currentPairx; // March 26, 2013 - to repair unresponsiveness of LED display
	 	 
	 
}


/*******************************************************************************
/* Name: mainSystemNeedsUpdating
/* Desc: 
/*
/*
/******************************************************************************/
static unsigned char mainSystemNeedsUpdating(unsigned char currentPairx, unsigned char currentSampleRatex)
{
 		 unsigned char updateRequiredFlag = 0;
		 
		 if (previousPair !=currentPairx)
		 {
		  	updateRequiredFlag = 1;
		 }
		 else if (previousSampleRate != currentSampleRatex) // March 27, 2013 b)
		 {
		  	  updateRequiredFlag = 1; 
		 }
		 
		 previousPair = currentPairx;
		 previousSampleRate = currentSampleRatex;
		 
		 
		 return updateRequiredFlag;

}

/*******************************************************************************/
/* Name mainFunctionalStateMachine 
/* Global Variables: 
/* Desc : Depending on current state of rotary encoder, this function will:
   		  i. display to LCD the current information
		  ii. send the neccessary control data over UART0 to main board.
/* 
/*
/*
/*******************************f***********************************************/
void mainFunctionalStateMachine(unsigned char lastActionx, unsigned char rotationDirectionx, unsigned char currentStatex, unsigned char currentLevelx, unsigned char currentPairx, unsigned char currentGroupx, unsigned char currentSampleRatex, unsigned char servicedRequiredx)
{
 	
	  	 switch (currentStatex)
	 	 {
	  		case ROTARYENCODER_VOLUME_STATE:
				 
				 //screen = SETUP_SCREEN;
				 //setup = VOLUME_SETUP_SCREEN;
				 //communication_mode = SETUP_SCREEN;
				 //screen_display = VOLUME_SCREEN;
				
				 if (lastActionx == LASTACTIONPUSH)
				 {
				  	SIEMENS8_lcd_display(Volume);
				 }
				 else if (lastActionx == LASTACTIONROTATETIMEOUT)
				 {
				  	  SIEMENS8_lcd_display(Volume);
				 }
				 else if (lastActionx == LASTACTIONROTATE)
				 {
				  	 PROCESS_VOLUME_INFORMATION(currentLevelx);
				 	 SIEMENS8_lcd_display(line5);
				 }
				 	
				 break;
			
			case ROTARYENCODER_PAIRSELECTOR_STATE:
				 
				 //screen_display = VOLUME_SCREEN;
				 SIEMENS8_lcd_display(PairSel);
			
			break;
			
			case ROTARYENCODER_GROUPSELECTOR_STATE:
			
				 // display the group selector title screen until someone rotates the knob
				 if (lastActionx == LASTACTIONPUSH)
				 {
				  	SIEMENS8_lcd_display(groupSelectTitle);
				 }
				 else if (lastActionx == LASTACTIONROTATETIMEOUT)
				 {
				  	  SIEMENS8_lcd_display(groupSelectTitle);
				 }
				 else
				 {
				  	mainProcess32Select(currentGroupx, groupSelected);
					SIEMENS8_lcd_display(groupSelected);
					SAVE_DATA(GROUPSELECTIONDATAADDRESS, currentGroupx);

				 }
				 
				 
				 thirtyTwoMEAudioStatus = 0;
				 //screen_display = VOLUME_SCREEN;
				 
				 //mainToggleBit(thirtyTwoMEAudioStatus, GROUPSELREGBIT);
				 
				 
				
				// PROCESS_VOLUME_INFORMATION(volume, pushbuttonCounter);
			
			break;
			
			case ROTARYENCODER_SAMPLERATESELECTOR_STATE:
				 
				 
				 //SIEMENS8_lcd_display(sampleRateTitle);
				 
				 if (lastActionx == LASTACTIONPUSH)
				 {
				  	SIEMENS8_lcd_display(sampleRateTitle);
				 }
				 else if (lastActionx == LASTACTIONROTATETIMEOUT)
				 {
				  	  SIEMENS8_lcd_display(sampleRateTitle);
				 }
				 else
				 {
				  	
					mainProcessSRSelect(currentSampleRatex, sampleRateSelected);
					SIEMENS8_lcd_display(sampleRateSelected);
					SAVE_DATA(SAMPLERATEDATAADDRESS, currentSampleRatex);

				 }
			
				
			
			break;
			
			default: // back to ROTARYENCODER_VOLUME_STATE
			
			break;
		
		}	//switch (rotaryEncoder_currentstate)
	 	
		// transmit data packet on UART0 to main board.
	 	UARTV2TransmitPacket(currentPairx, currentLevelx, mainAppend32MEAudioStatusByte(currentGroupx, currentSampleRatex));

	
	 
	 pState = currentStatex;
	 
}
/******************************************************************************/
/* Name: mainAppend32MEAudioStatusByte
/* Desc: specific to 32ME product.  function appends the two peices of data into
/* 		 a single byte for UART transfer.
/*
/*
/******************************************************************************/

unsigned char mainAppend32MEAudioStatusByte (unsigned char currentGroupx, unsigned char currentSampleRatex)
{
 	unsigned char appendedByte;
	
	appendedByte = (currentGroupx & BIT0);
	appendedByte |= ((currentSampleRatex & (BIT0 | BIT1 ))<< 1);
	
	return appendedByte;

}

unsigned char mainToggleBit(unsigned char bytex, unsigned char bitx)
{
 	unsigned char tempByte;
	
	// toggle neccessary bits
	tempByte = bytex;
	tempByte = ~tempByte;
	tempByte &= (tempByte & bitx);
	
	// append to original byte
	bytex &= ~bitx;
	bytex |= tempByte;
	
	return bytex;
}


/*=========================== INITIALIZATIONS ================================*/


void mainAllInit(void)
{
 	 mainAtmelPortInit();
	 mainAtmelRegInit();
	 EEPROM_initialization();
	 mainUART0Init();
	 mainLCDInit();
// nov 20	 mainWatchDogInit();
	 
	 rotEncUsingInterruptsInit(TIMER3, TIMER1, &ENCODER1UPPORT, ENCODER1UPBIT, &ENCODER1UPPIN, &ENCODER1UPDDR, &ENCODER1DOWNPORT, ENCODER1DOWNBIT, &ENCODER1DOWNPIN, &ENCODER1DOWNDDR, &SWITCHPORT, SWITCHBIT, &SWITCHPIN, &SWITCHDDR);	 

}


/******************************************************************************/
/*Watchdog initialisation
/* prescale: 16K cycles
/*
/******************************************************************************/
void mainWatchDogInit(void)
{
 	 WDR(); 				//this prevents a timeout on enabling
 	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
}



void mainAtmelRegInit(void)
{
	 //call this routine to initialise all peripherals
	 //stop errant interrupts until set up
 	 
	 CLI(); 	   			  //disable all interrupts
 	 XDIV  = 0x00; 			  //xtal divider
 	 XMCRA = 0x00; 			  //external memory
// nov 20 	 port_init();
// nov 20 	 watchdog_init();
//nov 20 	 uart1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 SEI();   				  //re-enable interrupts

 	 //all peripherals are now initialised
	 
//nov 20	 SIEMENS8_lcd_initialization();
// nov 20	 EEPROM_initialization();

	 // now the SIEMENS is initialized 
}

void mainLCDInit(void)
{
 	 SIEMENS8_lcd_initialization();
}

void mainUART0Init(void)
{
 	 UARTV2UART0Init();
}


/******************************************************************************/
/* Name: 
/* Desc: atmel port intializations
/*
/*
/*
/*
/******************************************************************************/
void mainAtmelPortInit(void)
{
 	 PORTA = 0x00;
 	 DDRA  = 0xFF;
 
 	 PORTB = 0xFF;
 	 DDRB  = 0x00;
 
 	 PORTC = 0x00; //m103 output only
 	 DDRC  = 0xFF;
 
 	 //PORTD = 0x0F;
 	 PORTD = 0x2C;
 	 DDRD  = 0xF3;
	 
	 //PORTD DEBUG PURPOSES.  REMOVE WHEN FINISHED
	 PORTD &= ~(0X10);
	 
 
 	 PORTE = 0x7F;
 	 //DDRE  = 0xE0;
 	 DDRE  = 0x80;
 
 
 	 PORTF = 0xF3;
 	 //PORTF = 0xFB;
 	 DDRF  = 0x0F; //0x0C 
 
 	 PORTG = 0x00;
 	 DDRG  = 0x1F;
}

/*========================= end of initializations *===========================*/

/*========================= begin of processing routines =======================*/
void mainProcessSRSelect(unsigned char sampleRateSelectorx, unsigned char *sampleRateSelCharArrayx)
{
 	 if ((sampleRateSelectorx & (0x03)) == 0x00) // sample rate is 30khz to 50khz
	 {
	  	*(sampleRateSelCharArrayx) =  NO3;
		*(sampleRateSelCharArrayx + 1) =  NO0;
		*(sampleRateSelCharArrayx + 2) =  DASH;
		*(sampleRateSelCharArrayx + 3) =  NO5;
		*(sampleRateSelCharArrayx + 4) =  NO0;
		*(sampleRateSelCharArrayx + 5) =  chk;
		*(sampleRateSelCharArrayx + 6) =  chH;
		*(sampleRateSelCharArrayx + 7) =  chz;
		*(sampleRateSelCharArrayx + 8) =  NULL;
		 
	 }
	 else if ((sampleRateSelectorx & (0x03)) == 0x01) // sample rate is 60khz to 100khz
	 {
	  	  *(sampleRateSelCharArrayx) =  NO6;
		*(sampleRateSelCharArrayx + 1) =  NO0;
		*(sampleRateSelCharArrayx + 2) =  DASH;
		*(sampleRateSelCharArrayx + 3) =  NO1;
		*(sampleRateSelCharArrayx + 4) =  NO0;
		*(sampleRateSelCharArrayx + 5) =  NO0;
		*(sampleRateSelCharArrayx + 6) =  chk;
		*(sampleRateSelCharArrayx + 7) = SPACE;
		*(sampleRateSelCharArrayx + 8) =  NULL;
	 
	 }
	 else // sample rate is 120khz to 200khz
	 {
	  	*(sampleRateSelCharArrayx) =  NO1;
		*(sampleRateSelCharArrayx + 1) =  NO2;
		*(sampleRateSelCharArrayx + 2) =  NO0;
		*(sampleRateSelCharArrayx + 3) =  DASH;
		*(sampleRateSelCharArrayx + 4) =  NO2;
		*(sampleRateSelCharArrayx + 5) =  NO0;
		*(sampleRateSelCharArrayx + 6) =  NO0;
		*(sampleRateSelCharArrayx + 7) =  chk;
		*(sampleRateSelCharArrayx + 8) =  NULL;
	 }

}

void mainProcess32Select(unsigned char thirtyTwoSelectx, unsigned char *thirtyTwoSelCharArrayx)
{
 	 if (thirtyTwoSelectx)
	 {
	  	*(thirtyTwoSelCharArrayx) = chc;
		*(thirtyTwoSelCharArrayx + 1) = chh;
		*(thirtyTwoSelCharArrayx + 2) = SPACE;
		*(thirtyTwoSelCharArrayx + 3) = NO3;
		*(thirtyTwoSelCharArrayx + 4) = NO3;
		*(thirtyTwoSelCharArrayx + 5) = DASH;
		*(thirtyTwoSelCharArrayx + 6) = NO6;
		*(thirtyTwoSelCharArrayx + 7) = NO4;
		*(thirtyTwoSelCharArrayx + 8) = NULL;
	 }
	 else
	 {
	  	*(thirtyTwoSelCharArrayx) = chc;
		*(thirtyTwoSelCharArrayx + 1) = chh;
		*(thirtyTwoSelCharArrayx + 2) = SPACE;
		*(thirtyTwoSelCharArrayx + 3) = SPACE;
		*(thirtyTwoSelCharArrayx + 4) = NO1;
		*(thirtyTwoSelCharArrayx + 5) = DASH;
		*(thirtyTwoSelCharArrayx + 6) = NO3;
		*(thirtyTwoSelCharArrayx + 7) = NO2;	
		*(thirtyTwoSelCharArrayx + 8) = NULL;
		
	 }
	 
}

/*************************************************************/
void PROCESS_VOLUME_INFORMATION(unsigned char volume_level1)
{
 //unsigned int hundreds, ones, tens;
  
if (volume_level1 != 255){
 volume_hundreds = volume_level1/100;
 volume_tens = ((volume_level1/10) - (volume_hundreds*10));
 volume_ones = volume_level1 - ((volume_level1/10)*10);

 *(line5 + dB_Offset) = chd;
 *(line5 + dB_Offset + 1) = chB;
 *(line5 + Off_Offset) = SPACE; 
 *(line5 + Off_Offset + 1) = SPACE;
 *(line5 + Off_Offset + 2) = SPACE;
				 
 if (volume_level1 == 0){
 	*(line5 + Off_Offset) = chM;
	*(line5 + Off_Offset + 1) = chu;
	*(line5 + Off_Offset + 2) = cht;
	*(line5 + Off_Offset + 3) = che;
	*(line5 + dB_Offset) = SPACE;
 	*(line5 + dB_Offset + 1) = SPACE;
 	}
 else if ((volume_level1 > 0) && (volume_level1 <= 60)){
 	*(line5 + Volume_Offset) = DASH;
	*(line5 + Off_Offset + 3) = SPACE; 
	}
 else if (volume_level1 == 61){
 	*(line5 + Volume_Offset) = SPACE;
	}
 else if ((volume_level1 > 61) && (volume_level1 <= Volume_Max)){
 	*(line5 + Volume_Offset) = PLUS;
	}
	
 switch(volume_level1){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(line5 + Volume_Number_Offset) = NO6;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(line5 + Volume_Number_Offset) = NO5;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(line5 + Volume_Number_Offset) = NO4;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(line5 + Volume_Number_Offset) = NO3;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(line5 + Volume_Number_Offset) = NO2;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(line5 + Volume_Number_Offset) = SPACE;
		*(line5 + Volume_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(line5 + Volume_Number_Offset) = NO1;
		*(line5 + Volume_Number_Offset + 1) = NO5;
		break;
	}
 }
}

static void wait_ms(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<100;i++)
			  	  WDR();		  // this loop equals one ms
	 		  
			  --time;
			  }
			  
}