#ifndef __PALICOMPROTOCOLPACKAGER_H
#define __PALICOMPROTOCOLPACKAGER_H

#include "UART128V2.h"


// Defines
#define	 SYNCSTART0  0xFE
#define	 SYNCSTART1  0xB5
#define	 SYNCSTART2  0xCA
#define	 SYNCSTART3  0xB4

#define	SYNCEND0  0xFE
#define SYNCEND1  0xB5
#define	SYNCEND2  0xCA
#define SYNCEND3  0xB4

#define	ADDRESSLENGTH  1
#define DATALENGTH	   1


#define MAXPACKETLENGTH	 12

// Global variables
extern unsigned char paliPackTxArrayGlobal[];

// Function Prototypes
void paliPackInit(void);
void paliPackager(unsigned char address, unsigned char data);
void paliPackTransmit(void);


#endif