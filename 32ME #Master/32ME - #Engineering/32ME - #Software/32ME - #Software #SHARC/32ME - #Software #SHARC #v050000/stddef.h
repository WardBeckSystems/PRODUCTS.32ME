#ifndef STDDEF_H
#define STDDEF_H


#ifdef __ECC__
// ------------------------------------------------------------------
// This part is only valid for 'C/C++' sources.
// ------------------------------------------------------------------

typedef unsigned short  ushort;
typedef unsigned long   ulong;
typedef unsigned char   uchar;

// Includes a a file so that it is seen by 'asm' statements 
#define incasm(f)	asm("#undef __ECC__\n#include \""##f"\"")		

// Macros for Reading/Write to I/O ports.
#define SetIOP(addr, val)       (* (volatile int *) addr) = (val)
#define GetIOP(addr)            (* (volatile int *) addr)
#define SetIOPBits(addr,val)    (* (volatile int *) addr) |= (val)
#define ClrIOPBits(addr,val)    (* (volatile int *) addr) &= ~(val)
#define ToggleIOPBits(addr,val) (* (volatile int *) addr) ^= (val)

//#define SetIOPBit(addr,val) asm("R1="#val"; R0=DM("#addr"); R0=R0 AND R1; DM("#addr")=R0;" ::: "R0","R1")
//#define ClrIOPBit(addr,val) asm("R1="#val"; R0=DM("#addr"); R0=R0 AND R1; DM("#addr")=R0;" ::: "R0","R1")

// Macros for Reading/Writing first 4 FLAGS
#define SetFlag(flg)        asm("BIT SET FLAGS "#flg";")
#define ClrFlag(flg)        asm("BIT CLR FLAGS "#flg";")
#define SetFlagMode(flg)    asm("BIT SET MODE2 "#flg";")
#define ClrFlagMode(flg)    asm("BIT CLR MODE2 "#flg";")

// Interrupt Control Macros.
#define EnableInts()	asm("BIT SET MODE1 IRPTEN;")
#define DisableInts()	asm("BIT CLR MODE1 IRPTEN;")

#else
// ----------------------------------
// This part is for ASM Files only    
// ----------------------------------

#define entry          /* nothing */ 
#define leaf_entry     /* nothing */

#define iccall(x,y)	   r2=i6;i6=i7;jump (x,y) (DB); dm(i7,m7)=r2; dm(i7,m7)=PC
#define ccall(x)       cjump (x) (DB); dm(i7,m7)=r2; dm(i7,m7)=PC
#define leaf_exit      i12=dm(m7,i6); jump (m14,i12) (db); nop; RFRAME
#define exit	       leaf_exit 

#define reads(x)        dm(x, i6)
#define puts			dm(i7, m7)
#define gets(x)         dm(x, i7)
#define alter(x)        modify(i7, x)

#define	push(r)			dm(i7,m7)=r
#define pop(r)			r=dm(1,i7);modify(i7,1)

#define pushr(r,x)		dm(x,i7)=r
#define popr(r,x)		r=dm(x,i7)

#define pushi(y,x)		r2=y;dm(x,i7)=r2
#define popi(y,x)		r2=dm(x,i7);y=r2

#define readr(r,x)      r=dm(x,i6)
#define readi(y,x)      r2=dm(x,i6);y=r2

// Interrupt control.
// WARNING: These must be called in pairs since they push and pop the stack.
// DisableIntsT()  - tempararally disables interrupts
// EnableIntsT()   - reenables interrupts
#define DisableIntsT()  push sts;bit clr MODE1 IRPTEN;nop 
#define EnableIntsT()   pop STS
#define EnableInts()	BIT SET MODE1 IRPTEN
#define DisableInts()	BIT CLR MODE1 IRPTEN

#endif
#endif
