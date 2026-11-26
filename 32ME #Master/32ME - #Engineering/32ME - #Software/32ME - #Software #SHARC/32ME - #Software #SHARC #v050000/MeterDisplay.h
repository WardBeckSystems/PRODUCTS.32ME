// Macros for meter display board.

#ifndef __MeterDisplay_H
#define __MeterDisplay_H


// meter display Clock output
#define MDCLKIOBIT		FLG3
#define MDCLKIOREG		astat	
#define MDCLKDDRBIT		FLG3O



// meter display Output Enable (OE) output
#define MDOEIOBIT		FLG1
#define MDOEIOREG		astat
#define MDOEDDRBIT		FLG1O


// meter display Data In output.  Original flg2
#define MDDATAINIOBIT		FLG0
#define MDDATAINIOREG		astat
#define MDDATAINDDRBIT		FLG0O


// meter display Latch Enable (LE) output. Original flg0
#define MDLE3IOBIT		FLG2
#define MDLE3IOREG		astat		
#define MDLE3DDRBIT		FLG2O





// Macros for Reading/Writing first 4 FLAGS
#define SetFlag(flg)        asm("BIT SET FLAGS "#flg";")
#define ClrFlag(flg)        asm("BIT CLR FLAGS "#flg";")
#define SetFlagMode(flg)    asm("BIT SET MODE2 "#flg";")
#define ClrFlagMode(flg)    asm("BIT CLR MODE2 "#flg";")



#endif
