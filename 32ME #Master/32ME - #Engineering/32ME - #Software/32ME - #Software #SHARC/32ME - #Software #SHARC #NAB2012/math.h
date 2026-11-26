#ifndef MATH_H
#define MATH_H

// -------------------------------------------------
// Math table constants.
// These constants are defined in a table and can
// be accessed like this:
//
// F0 = dm(MATH_TABLE + PI_MULT_0);
// -------------------------------------------------
#define		MATH_TABLE		(_math_tab+32)

#define		PI_MULT_0		( 0	- 32)
#define		PI_DIV_6		( 1	- 32)
#define		PI_DIV_2		( 2	- 32)
#define		PI_DIV_3		( 3	- 32)
#define		PI_MULT_1		( 4	- 32)
#define		PI_MULT_2		( 5	- 32)
#define		TWO_DIV_PI		( 6	- 32)
#define		TAN_EPS			( 7	- 32)
#define		TAN_C1			( 8	- 32)
#define		TAN_C2			( 9	- 32)
#define		TAN_P3			(10	- 32)
#define		TAN_P2			(11	- 32)
#define		TAN_P1			(12	- 32)
#define		TAN_Q3			(13	- 32)
#define		TAN_Q2			(14	- 32)
#define		TAN_Q1			(15	- 32)
#define		LOG_B0			(16	- 32)
#define		LOG_A1			(17	- 32)
#define		LOG_A0			(18	- 32)
#define		LOG_C2			(19	- 32)
#define		LOG_C1			(20	- 32)
#define		EXP_P1			(21	- 32)
#define		EXP_P0			(22	- 32)
#define		EXP_Q2			(23	- 32)
#define		EXP_Q1			(24	- 32)
#define		EXP_EPS			(25	- 32)
#define		EXP_BIGP		(26	- 32)
#define		EXP_MAXP		(27	- 32)
#define		EXP_BIGN		(28	- 32)
#define		EXP_MAXN		(29	- 32)
#define		HALF			(30	- 32)
#define		ONE				(31	- 32)
#define		TWO				(32	- 32)
#define		TWENTY			(33	- 32)
#define		SQRT_HALF		(34	- 32)
#define		LN2_INV			(35	- 32)
#define		LN10_INV		(36	- 32)
#define		LN2				(37	- 32)
#define		LN10			(38	- 32)
#define		LN10_DIV_20		(39	- 32)
#define		TWENTY_DIV_LN10	(40	- 32)
#define		TWO_MINUS_SQRT3	(41	- 32)
#define		SQRT3			(42	- 32)
#define		ATAN_EPS		(43	- 32)
#define		ATAN_P1			(44	- 32)
#define		ATAN_P0			(45	- 32)
#define		ATAN_Q1			(46	- 32)
#define		ATAN_Q0			(47	- 32)
#define		PI_DIV_FS		(48 - 32)
#define     SQRT_TWO        (49 - 32)    

#define		EXP_C1			LOG_C1	
#define		EXP_C2			LOG_C2	
#define		EXP_Q0			HALF
#define		TAN_Q0			ONE

#ifdef __ECC__

// -----------------------------
// Functions
// -----------------------------
float MathTan(float x);
float MathDiv(float num,float den);
float MathSqrt(float x);
float MathDBtoLinear(float db_val);
float MathLineartoDB(float linear_val);
float MathExp(float x);
float MathExp10(float x);
float MathExp2(float x);
float MathLn(float x);
float MathLog2(float x);
float MathLog10(float x);

#endif

#endif


