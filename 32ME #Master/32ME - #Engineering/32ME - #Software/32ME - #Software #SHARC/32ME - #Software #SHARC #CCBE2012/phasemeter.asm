// ------------------------------------------------------------------------
// This phase meter module measures the relative phase of two signals
// and returns a value indicating whether the signals are in-phase or
// out-of-phase and by how much.
// ------------------------------------------------------------------------

#include    "phasemeter.h"
#include    "def21065l.h"

#define PHMETER_ALPHA       0.999//8  //0.999     // Controls averaging time.
#define SIGNAL_THRES        1e-3 //4       // If sumAVE+diffAVE is less than this value, 
                                        // the meter output is forced to mid value (128)

.section/pm pmblock0;

// ---------------------------------------------------------------------
// 0:ROUTINE - void PhaseMeterCalc(PhaseMeter *info)
//                                      R4
//
// This is the real-time calculation routine. It calculates the average
// absolute value of the sum and difference of each input pair. This
// routine must be called once each sample period.
//
// Calculations:
//
//  sumAVE = AVE( abs(input(1) + input(2)) )
//  diffAVE= AVE( abs(input(1) - input(2)) )
//
// The averages are computed using a single pole IIR:
//
//  new_ave = alpha*old_ave + (1-alpha)*new_val
//
// ---------------------------------------------------------------------
#define LN0_R9      1
#define LN0_I0      2
#define LN0_R5      3
#define LN0_R6      4
#define LN0_LOCALS  4
.global _PhaseMeterCalc;
_PhaseMeterCalc:
    leaf_entry;
    alter(-LN0_LOCALS);
    pushr(r9,LN0_R9);
    pushi(i0,LN0_I0);
    pushr(r5,LN0_R5);
    pushr(r6,LN0_R6);

    // ---------------------------------------------
    // Get parameters from PhaseMeter structure.
    // ---------------------------------------------
    i4 = r4;
    f5 = PHMETER_ALPHA;
    r0 = dm(PHMETER_INPUTS,i4);
    r4 = dm(PHMETER_NUM_INPUTS,i4);
    r2 = dm(PHMETER_WSPACE,i4);
    i4 = r2;
    i0 = r0;
    m4 = 2;
    f3 = 1.0-PHMETER_ALPHA;
    
    // -----------------------------------------
    // Adjust loop count to num_inputs/2
    // and do first sum/diff calc
    // -----------------------------------------
    r4 = lshift r4 by -1, f0 = dm(i0,m6);       // Get in(0)
    f1 = dm(i0,m6);                             // Get in(1)
    f8 = f0+f1, f9=f0-f1, f2 = dm(i4,m6);       // in0+in1, in0-in1,   F2=SumAVE

    // ------------------------------------------------
    // Loop for each pair of inputs
    // ------------------------------------------------
    lcntr=r4, do n0_lp until lce;
        f8 = f2*f5, f4=abs f8,  f2=dm(i4,m7);   // SumAVE*alpha,       abs(sum),      F1=DiffAVE
        f12= f3*f4, f4=abs f9,  f0=dm(i0,m6);   // (1-alpha)*abs(sum), abs(diff),     F0=in(k) 
        f8 = f2*f5, f2=f8+f12,  f1=dm(i0,m6);   // DiffAVE*alpha,      SumAVE*alpha+(1-alpha)*abs(sum), F1=in(k+1)
        f12= f3*f4,             dm(i4,m6)=f2;   // (1-alpha)*abs(diff),               SumAVE=F0
        f8 = f8+f12,            f2=dm(m6,i4);   // DiffAVE*alpha+(1-alpha)*abs(diff), F0=SumAVE
n0_lp:  f8 = f0+f1, f9=f0-f1,   dm(i4,m4)=f8;   // in0+in1,            in0-in1,       DiffAVE=F8    

    popr(r5,LN0_R5);
    popr(r6,LN0_R6);
    popi(i0,LN0_I0);
    popr(r9,LN0_R9);
    alter(LN0_LOCALS);
    leaf_exit;


// --------------------------------------------------------------------
// 1:ROUTINE - ushort PhaseMeterGet(PhaseMeter *info,ushort input);
//                                        R4            R8
//
// This routine is called in the background whenever a new phasemeter
// value is required. The return value is a 0-255 integer. 
//
// CALLING PARAMETERS:
//      info = Pointer to PhaseMeter structure.
//     input = Input (channel) number (zero-based)
//
// RETURNS: 0-255       
//    0-127   = 100% Out-of-phase
//        128 = 50% in/out of phase or no valid signal.
//    129-255 = 100% In-phase
//
// CALCULATIONS:
//      This routine calculates:
//
//          y = (sumAVE-diffAVE)/(sumAVE+diffAVE)
//      
// this number will be (-1.0, 1.0) and is scaled and converted
// to a 0-255 integer return value. Note: If the denominator is
// less than SIGNAL_THRES, the result is forced to mid-range (128).
// --------------------------------------------------------------------
.global _PhaseMeterGet;
_PhaseMeterGet:
    leaf_entry;

    i4 = r4;
    r8 = bclr r8 by 0;          // Convert to even input number   
 //   r8 = lshift r8 by 1;        
    r0 = dm(PHMETER_WSPACE,i4);
    r0 = r0+r8;
    i4 = r0;                    // I4 = wspace[(input&0xfe)*2]

    // -------------------------------------------------------
    // Compute: y = (sumAVE-diffAVE)/(sumAVE+diffAVE)
    // -------------------------------------------------------
    f0 = dm(i4,m6);             // Get sumAVE
    f1 = dm(i4,m6);             // Get diffAVE
    f8 = f0+f1, f4=f0-f1;       // Compute sum and diff

    // ----------------------------------------------------
    // If sumAVE+diffAVE < SIGNAL_THRES, force y to 0.0
    // otherwise, do the division.
    // ----------------------------------------------------
    f12= SIGNAL_THRES;           
    f0 = 0.0;
    comp(f8,f12);
    if ge call MathDiv;

    // ------------------------------------------------------------
    // Now convert y (-1.0 to 1.0) to a 0-255 fixed-point number.
    // ------------------------------------------------------------
    f1 = 1.0;
    f0 = clip f0 by f1;     // Limit to -1.0 to 1.0
    f1 = 128.0;                  
    f0 = f0*f1;
    f0 = f0+f1;
    r0 = trunc f0;          // Return R0 = FIX[ 128*y + 128 ]
    leaf_exit;



	



