#ifndef METER_H
#define METER_H

// Array sizes.
#define VUMETER_WSPACE_SZ       2           // Per channel work-space array size.
#define VUMETER_WSPACE_ADDER    5           // Overhead work-space array size.
#define VUMETER_PARMS_SZ        1           // Size of parameter array size.

// Offsets into parms array (Input parm numbers)
#define VUMETER_PARM_PEAKMODE   0           // PPM/PEAK mode (0=PPM, 1=PEAK)

// Output Parameter Numbers (Use when calling "VUMeterGet")
#define VUMETER_PARM_PPMPEAK    0           // PPM/PEAK value (0-255)
#define VUMETER_PARM_VU         1           // VU value (0-255)

// Offsets into wspace array. Use these to set time constants ONLY.
// Example: wspace[VUMETER_WS_VU_TCONST] = 0.0003; sets the VU time constant.
// This can only be done AFTER calling "VUMeterInit".
//
// wspace array = (Tvu, TppmA, TppmD, junk1, junk2, ppm1, vu1, ppm2, vu2, ...)
#define     VUMETER_WS_VU_TCONST        0        
#define     VUMETER_WS_PPM_ATTACK       1
#define     VUMETER_WS_PPM_DECAY        2

#ifdef __ECC__

// ----------------------------------------------------------------------------
// VUMeter Structure
//
// Example instantiaion:
//
// #define NUM_CHANS    4
// float   meter_wspace[NUM_CHANS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];     
// ushort  meter_parms[VUMETER_PARMS_SZ] = {0};
// VUMeter meter_info = {inputs,NUM_CHANS,meter_wspace,meter_parms};
// ----------------------------------------------------------------------------
typedef struct {
    float   *inputs;    // Points to array of inputs (Must be NUM_CHANS).
    ushort  num_chans;  // Number of input channels.
    float   *wspace;    // Work space used internally (Must be VUMETER_WSPACE_SZ*NUM_CHANS*VUMETER_WSPACE_ADDER)
    ushort  *parms;     // Holds meter input parameters (Must be VUMETER_PARMS_SZ)
} VUMeter;

void   VUMeterInit(VUMeter *meter);
void   VUMeterCalc(VUMeter *meter);
void   VUMeterEdit(VUMeter *meter,ushort parm,ushort val);
ushort VUMeterGet(VUMeter *meter,ushort chan,ushort parm);

#else

#define VUMETER_INPUTS      0
#define VUMETER_NUM_CHANS   1    
#define VUMETER_WSPACE      2
#define VUMETER_PARMS       3
#define VUMETER_SZ          4

#endif
#endif


