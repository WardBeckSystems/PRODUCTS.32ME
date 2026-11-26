// ----------------------------------------------------------------------------
// VUMETER.ASM
//
// This file implements a VU/PEAK/PPM meter. The meter calculates VU and 
// user-selectable PPM or PEAK values. When PEAK is displayed, the peak-hold
// time is user-settable. All meter values are returned as integer numbers
// in the 0-255 range. These values can be converted to dB via the following
// equation:
//                      db_val = -parm_val/2
//
// All meter values are referenced to full-scale. Thus, the max value is 0dB.
//
// The VUMeter is vectorized. I.e. it processes N-channels at once. A VUMeter
// is created by defining a VUMeter structure in data memory (See vumeter.h 
// for details). A pointer is passed to the VUMeter functions during program
// execution. Any number of VUMeter structures may be defined.
//
// The following functions are used:
//
// void   VUMeterInit(VUMeter *meter);
//      This function must be called once after power-up. It initializes
//      the VUMeter workspace.
//
// void   VUMeterCalc(VUMeter *meter);
//      This function must be called each sample period (usually in the 
//      real-time interrupt). It updates the meter estimates as new samples 
//      are received.
//
// void   VUMeterEdit(VUMeter *meter,ushort parm,ushort val);
//      This function can be called to set or edit the meter's parameters.
//      These determine how the meter operates.
//
// ushort VUMeterGet(VUMeter *meter,ushort chan,ushort parm);
//      This function is called to retrieve the meter results. This should
//      be called in the display-update routine or background whenever a new
//      meter value is required.
//
// NOTE: See individual functions for more details.
// ----------------------------------------------------------------------------

#include    "vumeter.h"
#include    "stddef.h"
#include    "def21065l.h"

// ------------------------------------------------------------------------------
// These constants assume a sample rate of 48Khz.
// If the sample rate changes these can be recalculated as follows:
//
//                    (-40/(10*time*FS))
//  tconst = 1.0 - 10^
//
//  where: time = decay or attack time (in seconds)
//         FS   = Sample rate in Hz.
// ------------------------------------------------------------------------------
#define     TCONST_VU           0.000319752//0.0003836906//0.000639402 //
#define     TCONST_PPM_ATTACK   0.02276277//0.009548227  //0.000719299//
#define     TCONST_PPM_DECAY   0.000031978// 0.000191863 //
#define     TCONST_PEAK_ATTACK  1.0
#define     TCONST_PEAK_DECAY   0.0    
#define     VUMETER_RESET_VALUE -128.0
#define     TEN_DIV_LN10        4.342944819

.section/pm pmblock0;

// -------------------------------------------------------------------------------------
// 0:ROUTINE - void VUMeterCalc(VUMeter *meter)
//                                  R4
//
// This is the real-time processing routine. The routine computes both PPM and VU 
// values by applying different time constants to the squared-input. This values
// are stored in the meter's working array and converted to parameter numbers by
// "VUMeterGet". This routine must be called once each sample period.
//
// This routine calculates the following:
//
// VU   = VU*(1-Tvu) + Tvu * in^2 
//      = VU + (in^2 - VU)*Tvu          Tvu = Number close to zero.
//
// PPMA = PPM*(1-TppmA) + TppmA * in^2 
//      = PPM + (in^2 - PPM)*TppmA      TppmA = Number close to zero.
//
// PPMD = PPM*(1-TppmD) + TppmD * in^2
//      = PPM + (in^2 - PPM)*TppmD      TppmD = Number close to zero.
//
// PPM  = max(PPMA,PPMD)
// -------------------------------------------------------------------------------------
#define LN0_R5      1
#define LN0_R6      2
#define LN0_R7      3
#define LN0_R9      4
#define LN0_R13     5
#define LN0_R14     6
#define LN0_LOCALS  6
.global _VUMeterCalc;
_VUMeterCalc:
    leaf_entry;
    alter(-LN0_LOCALS);
    pushr(r5,LN0_R5);
    pushr(r6,LN0_R6);
    pushr(r7,LN0_R7);
    pushr(r9,LN0_R9);
    pushr(r13,LN0_R13);
    pushr(r14,LN0_R14);

    i12 = r4;
    i13 = i0;           // save i0
    m12 = m0;           // save m0
    
    r2 = pm(VUMETER_NUM_CHANS,i12);
    i4 = pm(VUMETER_INPUTS,i12);
    i0 = pm(VUMETER_WSPACE,i12);

    // F7 = TppmA
    // F6 = TppmD
    // F5 = Tvu
    // F0 = 1.0
    // F1 = (in^2-PPM)
    // F2 = (in^2-VU)
    // F3 = 
    // F8 = in^2
    // F12= VU
    // F13= PPM
    // 
    // I4 = inputs
    // I0 = workspace (Tvu, TppmA, TppmD, junk1, junk2, ppm1, vu1, ppm2, vu2, ...)
    m0 = 2;
    m4 = 3;
    f5 = dm(i0,m6);     // Get VU time-const
    f7 = dm(i0,m6);     // Get PPM attack time-const
    f6 = dm(i0,m6);     // Get PPM decay time-const

    // Loop for each channel.
    lcntr=r2, do n0_loop until lce;
        f8 = dm(i4,m6);                             // F8= in 
        f8 = f8*f8, f13 = dm(m0,i0);                // F8=in^2,         F13=PPM
        f1 = f8-f13, f12= dm(m4,i0);                // F1=(in^2-PPM),   F12=VU 
        f9=f1*f7,  f2=f8-f12, dm(i0,m6)=f9;         // F9=(in^2-PPM)*TppmA, F2=in^2-VU,             PPM=F9
        f14=f1*f6, dm(i0,m6)=f14;                   // F14=(in^2-PPM)*TppmD,                        VU=F14
        f9=f2*f5,  f8=max(f9,f14);                  // F9=(in^2-VU)*Tvu,    F8=max(ppmD,ppmA)
        f14=f9+f12;                                 //                      F14=VU+(in^2-VU)*Tvu
n0_loop:
        f9=f8+f13;                                  //                      F9=PPM+(in^2-PPM)*Tppm

    // Store last results.
    dm(i0,m6) = f9;                                 // PPM = F9    
    dm(i0,m5) = f14;                                // VU = F14
 

    m0 = m12;           // restore m0
    i0 = i13;           // restore i0
    popr(r5,LN0_R5);
    popr(r6,LN0_R6);
    popr(r7,LN0_R7);
    popr(r9,LN0_R9);
    popr(r13,LN0_R13);
    popr(r14,LN0_R14);
    alter(LN0_LOCALS);
    leaf_exit;

// ------------------------------------------------------------------------------
// 1:ROUTINE - ushort VUMeterGet(VUMeter *meter,ushort chan,ushort parm);
//                                      R4          R8          R12
//  
// This routine converts the real-time floating-point averages to parameter
// values. This routine can be called in the background whenever a new 
// meter value is desired.
//
// Parameters:
//      meter = Pointer to VUMeter structure.
//      chan  = Zero-based channel number (i.e. input number)
//      parm  = Parameter value to get (VUMETER_PARM_PPMPEAK or VUMETER_PARM_VU)
//
// Returns:
//      Value between 0-255. This VU/PPM parameter value can be converted to DB
// by the following equation: db = -parm_val/2
//
// Example:
//      parm_val = VUMeterGet(&vumeter_info,0,VUMETER_PARM_VU); // returns 0-255
//      db_val   = -parm_val/2;         // Convert to dB.
//      
// Note: All meter values are relative to full-scale (FS). This the maximum value
//       is 0dB and the minimum value is -255/2 = -128dB. 
// ------------------------------------------------------------------------------
.global _VUMeterGet;
_VUMeterGet:
    leaf_entry;
    i4 = r4;
    r0 = VUMETER_WSPACE_SZ;
    r2 = dm(VUMETER_WSPACE,i4); // Get meter.wspace
    r4 = dm(VUMETER_PARMS,i4);  // R4 = meter.parms
    r1 = r8*r0 (uui), i4=r4;    // VUMETER_WSPACE_SZ*chan   
    r1 = r1+r12;                // VUMETER_WSPACE_SZ*chan + parm
    r2 = r2+r1, r4=dm(i4,m5);   // Add to meter.wspace, R4 = PPM/PEAK parameter value
    f0 = f0-f0, i4 = r2;        // F0 = 0.0, I4=meter.wspace[VUMETER_WSPACE_SZ*chan + parm]               
    r4 = btgl r4 by 0;          // Invert bit zero.
    modify(i4,VUMETER_WSPACE_ADDER);  // Adjust past WSPACE_ADDER  

    // Read current value and optionally set it to zero.
    // The value is set to zero if we're reading the PPM/PEAK value (R12=0) and 
    // we're in PEAK mode (R4=0).
    DisableInts();
    r1 = r4 or r12, f4 = dm(i4,m5);   // Get value
    if eq dm(i4,m5) = f0;
    EnableInts();

    // Convert value to DB: db = 10*log10(val)
	call MathLn;
    f1 = TEN_DIV_LN10;
    f0 = f0*f1;

    // Convert DB value to a fixed-point parameter number between
    // 0 and 255. parm_val = -dB_val*2.0
    f4 = 2.0;
    f1 = 255.0;
    f0 = -f0;
    f0 = f4*f0;             // F0 = -dB_val * 2.0;
    f0 = min(f0,f1);        // Limit to 0-255 range.    
  
	r1=0;
 	 r0 = fix f0;            // Return fixed-point parameter value.
	 if ge jump pk_ok;
//	r0=r1;
pk_ok:
 	leaf_exit;

// ----------------------------------------------------------------------------
// 2:ROUTINE - void VUMeterEdit(VUMeter *meter,ushort parm,ushort val);
//                                      R4          R8          R12
//  
// This function edits a meter parameter. The parameter settings apply to all
// channels. Parameters are as follows:
//
//  VUMETER_PARM_PEAKMODE: PPM/PEAK mode  (0=PPM, 1=PEAK)
//
// Calling Parameters:
//      meter = Pointer to VUMeter structure.
//      parm  = Zero-based parameter number (one of the above constants).
//      val   = Parameter value (0-255)
// ----------------------------------------------------------------------------
.global _VUMeterEdit;
_VUMeterEdit:
    leaf_entry;
    i12 = r4;
    i4 = pm(VUMETER_PARMS,i12);

    // Make sure parameter number is zero.
    r8 = pass r8, m4=r8;
    if ne jump (pc,n2_done);

    dm(i4,m5) = r12;            // Store parameter value.    
    i4 = pm(VUMETER_WSPACE,i12);

    call SetTCONSTS;

n2_done:
    leaf_exit;

// --------------------------------------------------------------
// 3:ROUTINE - void VUMeterInit(VUMeter *meter);
//                                      R4    
//  
// Initializes the specified meter structure. This must be called
// once after power-up.
// --------------------------------------------------------------
.global _VUMeterInit;
_VUMeterInit:
    leaf_entry;
    i12 = r4;
    r2 = VUMETER_WSPACE_SZ;
    i4 = pm(VUMETER_PARMS,i12);
    r12= dm(VUMETER_PARM_PEAKMODE,i4);     // R12 = PPM/PEAK Parameter value
    i4 = pm(VUMETER_WSPACE,i12);
    f1 = f1-f1, r0 = pm(VUMETER_NUM_CHANS,i12);

    // -----------------------------
    // Init the VU time-constant.
    // -----------------------------
    dm(i4,m5) = TCONST_VU;

    // ----------------------------------------------------------
    // Initialize the PPM/PEAK time constants based on R12.
    // ----------------------------------------------------------
    call SetTCONSTS (DB);
    r0 = r0+1;   
    r0 = r0*r2 (uui);               // R0 = VUMETER_WSPACE_SZ*(NUM_CHANS+1)

    // --------------------------------------------------------------------------
    // Set all values zero.  (including the extra "junk" values).
    // --------------------------------------------------------------------------
n3_loop:
    r0 = r0-1;
    if ne jump (pc,n3_loop) (DB);
    dm(i4,m6) = f1;    
    nop;

    leaf_exit;

// ------------------------------------------------------------------------
// 4:ROUTINE - SetTCONSTS
//
//  Internal function used to set time constants.
//
//  Parameters:
//      R12 = PPM/PEAK parameter value.
//      I4  = Pointer to wspace.
// ------------------------------------------------------------------------
SetTCONSTS:
    // Skip VU TCONST
    modify(i4,m6);

    // PPM/PEAK mode select (0=PPM, 1=PEAK)
    r12 = pass r12;
    if ne jump n4_peak_mode;
    rts (DB);
    dm(i4,m6) = TCONST_PPM_ATTACK;     // Set PPM time-constants
    dm(i4,m6) = TCONST_PPM_DECAY;
n4_peak_mode:
    rts (DB);
    dm(i4,m6) = TCONST_PEAK_ATTACK;    // Set PEAK time-constants    
    dm(i4,m6) = TCONST_PEAK_DECAY;


















   



