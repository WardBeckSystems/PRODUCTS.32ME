// ------------------------------------------------------------------------
// This module contains general-purpose math routines. 
// Each routine can be called from 'C' or from assembly and has two
// calling conventions. The "_func" version follows the 'C' calling 
// convention while the "func" (non-underscore) version does not. This 
// allows for calling these functions using delayed branches, etc.
//
// Examples:
//      y = MathTan(2.3);   // Called from 'C'
//
//      call MathTan (DB);  // Called from assembly.
//      f4 = 2.3;
//      nop;
//
//      f4 = 2.3;           // Called from assembly using 'C' calling conv.
//      ccall(_MathTan);     
// ------------------------------------------------------------------------

#include    "math.h"
#include    "sysdef.h"
#include    "stddef.h"

#define		PI				3.14159265358979323846

// ------------------------------------------------------------------------
// Math Constants Table
//
// ------------------------------------------------------------------------
.section/pm pmblock0;
.global _math_tab;
.var    _math_tab[50] = 
	 PI*0.0,								/*	0*pi	atan			*/
	 PI/6.0,								/*	pi/6	atan			*/
	 PI/2.0,								/*	pi/2	atan			*/
	 PI/3.0,								/*	pi/3	atan			*/
	 PI,									/*	pi		atan			*/
	 PI*2.0,								/*	pi*2					*/
	 2.0/PI,								/*	2/pi					*/
	 9.536743164e-7,						/*	eps,	tan(eps) = eps	*/
	 1.57080078125,							/*	C1,		almost pi/2		*/
	-4.454455103380768678308e-6,			/*	C2,		pi/2 = C1 + C2	*/
	-0.7483634966612065149e-5,				/*	P3		tan				*/
	 0.2805918241169988906e-2,				/*	P2		tan				*/
	-0.1282834704095743847,					/*	P1		tan				*/
	-0.2084480442203870948e-3,				/*	Q3		tan				*/
	 0.2334485282206872802e-1,				/*	Q2		tan				*/
	-0.4616168037429048840,					/*	Q1		tan				*/
    -5.578873750242,						/*	B0		log				*/
     0.1360095468621e-1,					/*	A1		log				*/
    -0.4649062303464,						/*	A0		log				*/
    -2.121944400546905827679e-4,			/*	C2		log				*/
     0.693359375,							/*	C1		log				*/
     0.59504254977591e-2,					/*	P1		exp				*/
     0.24999999999992,						/*	P0		exp				*/
     0.29729363682238e-3,					/*	Q2		exp				*/
     0.53567517645222e-1,					/*	Q1		exp				*/
	 0.000000001,							/*	eps,	exp(eps) = 1.0	*/
	 87.0,									/*	BIGP	exp(max)		*/
	 6.07603022506e37,						/*	MAXP	exp(BIGP)		*/
	-87.0,									/*	BIGN	exp(min)		*/
	 1.64581143108e-38,						/*	MAXP	exp(BIGP)		*/
     0.5,									/*	0.5 		constant	*/
	 1.0,									/*	1.0 		constant	*/
	 2.0,									/*	2.0 		constant	*/
	 20.0,									/*	20.0		constant	*/
	 0.70710678118654752440,				/*	sqrt(0.5)	constant	*/
	 1.4426950408889634074,					/*	1/ln(2)					*/
	 0.43429448190325182765,				/*	1/ln(10)				*/
	 0.693147180560,						/*	ln(2)					*/
	 2.30258509299,							/*	ln(10)					*/
	 0.115129254650,						/*	ln(10)/20				*/
	 8.68588963808,							/*	20/ln(10)				*/
	 0.26794919243112270647,				/*	2-sqrt(3)				*/
	 1.73205080756887729353,				/*	sqrt(3)					*/
	 0.000244140625,						/*	eps,	atan(eps)		*/
	-0.720026848898,						/*	P1		atan			*/
	-0.14408344874e1,						/*	P0		atan			*/
	 0.475222584599e1,						/*	Q1		atan			*/
	 0.432025038919e1,						/*	Q0		atan			*/
	 PI/SAMPLE_RATE,						/*	pi/Fs - for wc calc		*/
     1.41421356237310;                      // sqrt(2)      constant

.endseg;

.segment/pm pmblock0;

// ----------------------------------------------------------------
// 0:ROUTINE - float MathTan(float x)
//
//  Returns the tagent of 'x' to 40-bits.
//
// Cycles: 40
// ----------------------------------------------------------------
.global _MathTan,MathTan;
_MathTan:
    leaf_entry;
    call MathTan;
    leaf_exit;

MathTan:
    f0  = f4;
    i12	= MATH_TABLE;
	f8	= pass f0,	f2	= pm(TWO_DIV_PI,i12);

n0_compute_modulo:
	f4	= f8 * f2,	f1	= f0;
	r2	= fix f4,	f12	= pm(TAN_C1,i12);
	f4	= float r2,	r0	= r2;

n0_compute_f:
	f12	= f12 * f4,	f2	= pm(TAN_C2,i12);
	f2	= f2  * f4,	f12	= f8 - f12;
	f8	= f12 - f2,	f1	= pm(TAN_EPS,i12);
	f12	= abs f8,	f4	= f8;
	comp(f12,f1),	f12	= pm(ONE,i12);
	if le jump n0_compute_quot;
	
n0_compute_P:
	f12	= f8  * f8,	f4	= pm(TAN_P3,i12);
	f4	= f12 * f4,	f2	= pm(TAN_P2,i12);
	f4	= f2  + f4;
	f4	= f12 * f4,	f2	= pm(TAN_P1,i12);
	f4	= f2  + f4;
	f4	= f12 * f4;
	f4	= f4  * f8;
	f8	= f4  + f8,	f4	= pm(TAN_Q3,i12);
	
n0_compute_Q:
	f4	= f12 * f4,	f2	= pm(TAN_Q2,i12);
	f4	= f2  + f4;
	f4	= f12 * f4,	f2	= pm(TAN_Q1,i12);
	f4	= f2  + f4;
	f4	= f12 * f4,	f2	= pm(TAN_Q0,i12);
	f12	= f2  + f4,	f4	= f8;
	
n0_compute_quot:
	btst r0 by 0;
	jump	MathDiv (db);
	if not sz f12 = -f4, f4 = f12;
    f8 = f12;

// -----------------------------------------------------------
// 1:ROUTINE - float MathDiv(float num,float den);
//
// Returns: num/den to 40-bit precision.
//
// Cycles: 14
// -----------------------------------------------------------
.global _MathDiv, MathDiv;
_MathDiv:
    leaf_entry;
    call MathDiv;
    leaf_exit;

MathDiv:
    f12 = f8;
    f8 = 2.0;
	f0	= recips f12;					/*	get 4 bit seed	R0 = 1/D			*/
	f12	= f0 * f12;						/*	D' = D*R0							*/
	f4	= f0 * f4,	f0	= f8 - f12;		/*	f0 = R1 = 2-D'	f7 = N*R0			*/
	f12	= f0 * f12;						/*	D' = D'*R1							*/
	f4	= f0 * f4,	f0	= f8 - f12;		/*	f0 = R2 = 2-D'	f7 = N*R0*R1		*/
    rts (db), f12 = f0 * f12;			/*	D' = D'*R2							*/
	f4	= f0 * f4,	f0	= f8 - f12;		/*	f0 = R3 = 2-D'	f7 = N*R0*R1*R2		*/
	f0	= f0 * f4;						/*					f0 = N*R0*R1*R2*R3	*/

// ---------------------------------------------------------------------
// 2:ROUTINE - float MathSqrt(float x);
//
// Returns: sqrt(x) to 40-bits
//
// Note: F1 contains 1/sqrt(x) when finished, although this value is 
// not currently returned to the 'C' environment.
//
// Cycles: 20
// ---------------------------------------------------------------------
.global _MathSqrt, MathSqrt;
_MathSqrt:
    leaf_entry;
    call MathSqrt;
    leaf_exit;

MathSqrt:
	f8	=	3.0;
	f1	=	0.5;
	f4	= rsqrts f4,f0	= f4;		/*	fetch seed									*/

	f12	= f4  * f4;					/*	f12 =           X0^2						*/
	f12	= f12 * f0;					/*	f12 =       C * X0^2						*/
	f4	= f1  * f4,	f12	= f8 - f12;	/*	f12 = 3.0 - C * X0^2		f4 = 0.5 * X0	*/
	f4	= f12 * f4;					/*	f12 = (0.5 * X0)*(3.0 - C * X0^2)			*/

	f12	= f4  * f4;					/*	f12 =           X1^2						*/
	f12	= f12 * f0;					/*	f12 =       C * X1^2						*/
	f4	= f1  * f4,	f12	= f8 - f12;	/*	f12 = 3.0 - C * X1^2		f4 = 0.5 * X1	*/
	f4	= f12 * f4;					/*	f12 = (0.5 * X1)*(3.0 - C * X1^2)			*/

    f12	= f4  * f4;					/*	f12 =           X2^2						*/
	f12	= f12 * f0;					/*	f12 =       C * X2^2						*/
	rts	(db),	f4	= f1  * f4,	f12	= f8 - f12;	/*	f12 = 3.0 - C * X2^2		f4 = 0.5 * X2	*/
	f4	= f12 * f4;					/*	f12 = (0.5 * X2)*(3.0 - C * X2^2)			*/
	f0	= f0  * f4,	f1	= f4;		/*	f0	= sqrt(f4), f1 = 1/sqrt(f4)				*/

// -----------------------------------------------------------------
// 3:ROUTINE - float MathDBtoLinear(float db_val);
//
// Returns: linear_val = 10^(db_val/20)
//
// -----------------------------------------------------------------
.global _MathDBtoLinear,MathDBtoLinear;
_MathDBtoLinear:
    leaf_entry;
    call MathDBtoLinear;
    leaf_exit;

MathDBtoLinear:
    jump MathExp (DB);
    f0 = pm(MATH_TABLE + LN10_DIV_20);
    f4 = f0 * f4;

// ---------------------------------------------------------------
// 4:ROUTINE - float MathExp(float x);
//
// Returns: y = e^x
// ---------------------------------------------------------------
.global _MathExp,MathExp;
_MathExp:
    leaf_entry;
    call MathExp;
    leaf_exit;

MathExp:
	i12	=	MATH_TABLE;
	f12	=	abs f4,		f8	=	pm(EXP_BIGP,i12);
	comp(f4,f8),		f0	=	pm(EXP_MAXP,i12);
	if gt rts;										/*	return MAXY if too big +ve	*/
						f8	=	pm(EXP_BIGN,i12);		
	comp(f4,f8),		f0	=	pm(EXP_MAXN,i12);
	if lt rts;										/*	return MINY if too big -ve	*/
						f8	=	pm(EXP_EPS,i12);		
	comp(f12,f8),		f0	=	pm(ONE,i12);
	if lt rts;										/*	return 1.0 if too small		*/
						f8	=	pm(LN2_INV,i12);
	f12	=	f4	* f8,	f8	=	f4;					/*	N = X/ln(2)					*/
	r1	=	fix f12;								/*	round to nearest			*/
	f4	=	float r1,	f0	=	pm(EXP_C1,i12);		/*	back to float				*/
n4__compute_exp_g:
	f12	=	f0	* f4,	f0	=	pm(EXP_C2,i12);		/*	XN*C1						*/
	f0	=	f0	* f4,	f12	=	f8	- f12;			/*	XN*C2,	|X|	- XN*C1			*/
	f2	=	f12	- f0;								/*	g = (|X| - XN*C1) - XN*C2	*/
n4__compute_exp_R:
	f8	=	f2	* f2,	f0	=	pm(EXP_P1,i12);		/*	z = g*g						*/
	f4	=	f8	* f0,	f0	=	pm(EXP_P0,i12);		/*			  p1*z				*/
	f4	=	f4	+ f0;								/*	  P(z) = (p1*z) + p0	 	*/
	f4	=	f2	* f4,	f0	=	pm(EXP_Q2,i12);		/*	g*P(z) =((p1*z) + p0) * g	*/
	f12	=	f0	* f8,	f0	=	pm(EXP_Q1,i12);		/*			 q2*z				*/
	f12	=	f0	+ f12,	f2	=	pm(EXP_Q0,i12);		/*			 q2*z + q1			*/
	f12	=	f8	* f12;								/*			(q2*z + q1)*z		*/
	f12	=	f2	+ f12,	f2	=	pm(HALF,i12);		/*	Q(z) = ((q2*z + q1)*z) + q0	*/
	call	MathDiv (db);							/*	g*P(z) / (Q(z) - g*P(z))	*/
	f12	=	f12	- f4;		                        /*	Q(z) - g*P(z)				*/
	f8 = f12;

	rts (db),			f4	=	f0	+ f2;			/*	R(g) = 0.5 + (g*P(z) / (Q(z) - g*P(z)))	*/
	r1	=	r1	+ 1;
	f0	=	scalb f4 by r1;							/*	R(g) * 2^(N+1)				*/

// -----------------------------------------------------------------
// 5:ROUTINE - float MathLineartoDB(float linear_val);
//
// Returns: db_val = 20*log10(linear_val)
//
// -----------------------------------------------------------------
.global _MathLineartoDB, MathLineartoDB;
_MathLineartoDB:
	entry;
    call    MathLineartoDB;
    exit;

MathLineartoDB:
	call	MathLn;
    rts (DB);
	f1	=	pm(MATH_TABLE + TWENTY_DIV_LN10);
	f0	=	f0 * f1;							/*	convert ln to dB	*/

// -----------------------------------------------------------------
// 6:ROUTINE - float MathLn(float x);
//
//  Returns the natural log of x (y = ln(x))
// -----------------------------------------------------------------
.global _MathLn, MathLn;
_MathLn:
    entry;
    call MathLn;
    exit;

MathLn:
	push(r3);
	i12	=	MATH_TABLE;
	f12	=	abs  f4;								/*	get absolute value		*/
	r3	=	logb f4;								/*	extract the exponent	*/
	r3	=	r3 + 1;									/*	increment exponent		*/
	r4	=	-r3,		f8	= pm(SQRT_HALF,i12);	/*	N = negate exponent		*/
	f12	=	scalb f12 by r4;						/*	0.5 <= f < 1			*/
	comp(f12,f8),		f8	= pm(HALF,i12);
	if gt jump n6_adjust_ln_z (db);
	f4	=	f12 - f8;								/*	znum = f - 0.5			*/
	f2	=	f4  * f8;								/*	znum * 0.5				*/
	jump	n6_compute_ln_r (db);
	r3	=	r3  - 1;								/*	N = N - 1				*/
	f12	=	f2  + f8;								/*	zden = znum * 0.5 + 0.5	*/
	
n6_adjust_ln_z:
	f4	=	f4  - f8;								/*	znum = f - 0.5 - 0.5	*/
	f2	=	f12 * f8;								/*	f * 0.5					*/
	f12	=	f2  + f8;								/*	zden = f * 0.5 + 0.5	*/
	
n6_compute_ln_r:	
	call	MathDiv (db);
	f8	=	f12;
	nop;
	
	f1	=	f0;										/*	save z					*/
	f0	=	f0	* f0,	f2	= pm(LOG_B0,i12);		/*	w = z^2					*/
	f12	=	f2	+ f0,	f2	= pm(LOG_A1,i12);		/*	B(W) = w + b0			*/
	call	MathDiv (db);
	f4	=	f2	* f0,	f2	= pm(LOG_A0,i12);		/*	w * a1					*/
	f4	=	f4	+ f2,	f2	= f0;					/*	A(W) = w * a1 + a0		*/
	
	f4	=	f0	* f2;								/*	r(z^2)	=	w*A(w)/B(w)	*/
	
n6_compute_ln_R:
	f4	=	f1	* f4;								/*	z*r(z^2)				*/
	f12	=	f1	+ f4;								/*	R(z) = z + z*r(z^2)		*/
	f0	=	float r3,	f4	= pm(LOG_C2,i12);		/*	XN						*/
	f8	=	f0	* f4,	f4	= pm(LOG_C1,i12);		/*	XN*C2					*/
	f4	=	f0	* f4,	f0	= f8 + f12;				/*	XN*C2 + R(z),	XN*C1	*/
	f0	=	f0	+ f4;								/*	ln(x)					*/
	rts (db);
	pop(r3);										/*	restore r3 and stack	*/


// -----------------------------------------------------------------
// 7:ROUTINE - float MathLog2(float x);
//
//  Returns the log-base2 of x (y = log2(x))
// -----------------------------------------------------------------
.global _MathLog2,MathLog2;
_MathLog2:
	entry;
    call    MathLog2;
    exit;

MathLog2:
    call	MathLn;
    rts (DB);
	f1	=	pm(LN2_INV,i12);
	f0	=	f0 * f1;
	
// -----------------------------------------------------------------
// 8:ROUTINE - float MathLog10(float x);
//
//  Returns the log-base10 of x (y = log10(x))
// -----------------------------------------------------------------
.global _MathLog10,MathLog10;
_MathLog10:
	entry;
    call    MathLog10;
    exit;

MathLog10:
	call	MathLn;
    rts (DB);
	f1	=	pm(LN10_INV,i12);
	f0	=	f0 * f1;

// -----------------------------------------------------------------
// 9:ROUTINE - float MathExp10(float x);
//
//  Returns: y = 10^x
// -----------------------------------------------------------------
.global _MathExp10,MathExp10;
_MathExp10:
	entry;
    call    MathExp10;
    exit;

MathExp10:
	call	MathExp (db);
	f0	=	pm(MATH_TABLE + LN10);
	f4	=	f0	* f4;
	rts;

// -----------------------------------------------------------------
// 10:ROUTINE - float MathExp2(float x);
//
//  Returns: y = 2^x
// -----------------------------------------------------------------
.global _MathExp2,MathExp;
_MathExp2:
    entry;
    call    MathExp2;
    exit;

MathExp2:
	call	MathExp (db);
	f0	=	pm(MATH_TABLE + LN2);
	f4	=	f0	* f4;
    rts;





