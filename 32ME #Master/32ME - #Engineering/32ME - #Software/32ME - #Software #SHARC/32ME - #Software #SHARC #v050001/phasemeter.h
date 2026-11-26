#ifndef PHASEMETER_H
#define PHASEMETER_H

#include    "stddef.h"

// --------------------------------------------------------------------------
// Macros for declaring arrays.
// Example: float phmeter_wspace[PHMETER_WSPACE_SZ(2)]      // For 2 inputs
// --------------------------------------------------------------------------
#define PHMETER_WSPACE_SZ(num_inputs)    (num_inputs)

#ifdef __ECC__

// -----------------------------------------------------------------------------------------
// PhaseMeter structure
// -----------------------------------------------------------------------------------------
typedef struct {
    float   *inputs;        // Pointer to list of inputs (Must be 'num_inputs' in length)
    ushort  num_inputs;     // Number of inputs (MUST BE EVEN)
    float   *wspace;        // Work space array [sumAVE,diffAVE,....] (Must be 2*num_inputs) 
} PhaseMeter;

// Example instantiation:
// 
// #define      NUM_INPUTS      4
// float        phmeter_wspace[PHMETER_WSPACE_SZ(NUM_INPUTS)];
// PhaseMeter   phase_meter = {inputs,NUM_INPUTS,phmeter_wspace};

// --------------------------------------------------
// Functions
// --------------------------------------------------
void PhaseMeterCalc(PhaseMeter *info);
ushort PhaseMeterGet(PhaseMeter *info,ushort input);

#else

// ------------------------------
// PhaseMeter structure offsets
// ------------------------------
#define PHMETER_INPUTS      0
#define PHMETER_NUM_INPUTS  1
#define PHMETER_WSPACE      2
#define PHMETER_SZ          3

#endif
#endif


