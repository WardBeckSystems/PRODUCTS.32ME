#ifndef	__PINASSIGNMENT_H
#define __PINASSIGNMENT_H


#define SWITCHPORT 		   PORTE
#define SWITCHBIT 		   BIT4
#define SWITCHDDR	 	   DDRE 
#define SWITCHPIN		   PINE

// E1 ENCODER1B  ** don't forget to change interrupt vector when these change
#define ENCODER1UPPORT	   PORTE
#define ENCODER1UPBIT	   BIT6
#define ENCODER1UPDDR	   DDRE
#define ENCODER1UPPIN	   PINE

// E1 ENCODER1A ** don't forget to change interrupt vector when pin change
#define ENCODER1DOWNPORT   PORTE
#define ENCODER1DOWNBIT	   BIT5
#define ENCODER1DOWNDDR	   DDRE
#define ENCODER1DOWNPIN	   PINE





#endif