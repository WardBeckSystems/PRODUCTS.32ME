#ifndef __MAIN2_H
#define __MAIN2_H


#include "common.h"
#include "RotaryEncoder.h"
//#include "UARTAt128.h"
#include "PinAssignment.h"
#include "UART128V2.h"
#include "SIEMENS83.h"

/*=========================== EEPROM SAVE ====================================*/
#define SAMPLERATEDATAADDRESS 		 0X01
#define GROUPSELECTIONDATAADDRESS  	 0X03



extern char Volume[];// = {chV, chO, chL, chU, chM, chE, SPACE, SPACE, NULL};
extern char PairSel[];// = {chP, cha, chi, chr, SPACE, chS, che, chl, NULL};
extern char Sel3264[];// = {NO3, NO2, SPACE, chO, chR, SPACE, NO6, NO4, NULL};
extern char sampleRateScreen[];// = {chS, chR, SPACE, SPACE, SPACE, SPACE, SPACE, SPACE, NULL};
extern char line2[];
extern char line4[];
extern char line5[];
extern char softwareVersion[];

/*===================== function prototypes ==================================*/
void mainAllInit(void);
void mainWatchDogInit(void);
void mainAtmelRegInit(void);
void mainLCDInit(void);
void mainUART0Init(void);
void mainAtmelPortInit(void);
void mainFunctionalStateMachine(unsigned char lastActionx, unsigned char rotationDirectionx, unsigned char currentStatex, unsigned char currentLevelx, unsigned char currentPairx, unsigned char currentGroupx, unsigned char currentSampleRatex, unsigned char servicedRequiredx);
unsigned char mainToggleBit(unsigned char bytex, unsigned char bitx);
unsigned char mainAppend32MEAudioStatusByte (unsigned char currentGroupx, unsigned char currentSampleRatex);
void mainUpdateSystem(void);
void mainPreMainLoopUpdateSystem(void);
void mainProcess32Select(unsigned char thirtyTwoSelectx, unsigned char *thirtyTwoSelCharArrayx);
void mainProcessSRSelect(unsigned char sampleRateSelectorx, unsigned char *sampleRateSelCharArrayx);
void mainDisplaySoftwareVersionUntilFirstActuation(void);

#endif