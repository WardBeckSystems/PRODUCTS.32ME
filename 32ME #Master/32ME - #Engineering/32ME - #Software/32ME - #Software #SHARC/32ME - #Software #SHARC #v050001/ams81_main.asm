#include 	"def21065l.h"
#include 	"new65Ldefs.h"
#include 	"vumeter.h"
#include 	"stddef.h"
#include 	"phasemeter.h"
#include 	"MeterDisplay.h"

#define PAIR_SELECTED 	b#00000000000000000000000100000000
#define sel_1 			b#00000000000000000000000000000010
#define sel_2 			b#00000000000000000000000000000001
#define sel_3 			b#00000000000000000000000000001000
#define sel_4 			b#00000000000000000000000000000100

#define ERRORINDICATOR	b#00000000000000000000001000000000

#define NUM_INPUTS  	32

#define RAMPTIMECONST	0.009999

.global main;
.global sport0_isr;

.section /dm dmblock1;

.var TDM_IN_audio[32];			//audio in from SPORT0 TDM DMA
.var TDM_OUT_audio[32];			//audio out for SPORT1 TDM DMA
.var audio_in_float[32];		//floating point audio for processing
.var TDM_IN_ctl[20];			//control data in from SPORT1 TDM DMA
.var shift_data[32]; 			//LED data for each channel
.var shift_data2[32]; 				//test
.var mux_count2 = 0; 			//[disp_group | mux_count] counter
.var disp_group = 0; 			//display board counter (0~3)
.var mux_count = 0;				//display two-channel counter (0~3)
.var vu_results[32]; 			//VU results for 32 channels
.var pk_results[32]; 			//PK results for 32 channels
.var meter_cal = 0;				//calibration offset; 
.var output_gain = 1.0;			//volume gain old value
.var output_gain_new = 1.0;		// volume gain new value from atmel
.var astat_save;				//for saving astat during interrupts
.var selected_pair = 0;			//which pair is currently selected, 0~30 step 2
.var madiChanNotActive = 0;		// indicator that audio pair not active within MADI audio. pairs 0 - 32.

.var temp1;
.var temp2;
.var temp3;


//lookup tables
.var vu_data[256] = "ams81_vu_data.dat";//lookup table for VU data 
.var pk_data[256] = "ams81_pk_data.dat";//lookup table fot PK data
.var volume[256] = "ams81_volume_table.dat";//lookup table for volume data

// sport0 tcb initialization
//receive tdm
.global tcb0_rx0a;
.var tcb0_rx0a[8] = 0,0,0,0,tcb0_rx0a+7+0x20000,32,1,TDM_IN_audio; 

//transmit tdm
.global tcb4_tx0a;
.var tcb4_tx0a[8] = 0,0,0,0,tcb4_tx0a+7,32,1,TDM_OUT_audio; 

// sport1 tcb initialization
//receive tdm
.global tcb2_rx1a;
.var tcb2_rx1a[8] = 0,0,0,0,tcb2_rx1a+7,20,1,TDM_IN_ctl;

//transmit tdm
.global tcb6_tx1a;
.var tcb6_tx1a[8] = 0,0,0,0,tcb6_tx1a+7,20,1,TDM_IN_ctl;

// VU/PPM Meters
.var vumeter_wspace[NUM_INPUTS*VUMETER_WSPACE_SZ+VUMETER_WSPACE_ADDER];
.var vumeter_parms[VUMETER_PARMS_SZ] = 0;
.var vumeter_info[VUMETER_SZ] = audio_in_float,NUM_INPUTS,vumeter_wspace,vumeter_parms;

.section /pm pmblock0;
///////////////////////////////////////////////////////////
//////////////////////// main /////////////////////////////
//
main:
    // init vumeter
	f1 = 0.0;
	r4 = vumeter_info;
    ccall(_VUMeterInit);


	bit set mode1 RND32|ALUSAT|IRPTEN;//ROUND32,SATURATE ALU OPERATIONS,ENABLE INTERRUPTS;;;m
	bit set IMASK TMZLI;	//enable timer 2 interrupt

	main_loop: //loop for ever
 
 		b0 = vu_results;		//base address for VU results
		b1 = pk_results;		//base address for PK results
		//r3 = dm(meter_cal);		//calibration offset
		r13 = -6;				//3db correction offset
		r14 = 0;				//low clip
		r15 = 255;				//high clip
		
		// loop for 32 channels
		r5 = 0;					//channel counter (0 ~ 31)
		lcntr = 32, do vu_loop until lce;
			// get VU value
    		r4 = vumeter_info;
    		r8 = r5;
    		r12 = VUMETER_PARM_VU;
			ccall(_VUMeterGet);
    		// r0 contains the VU value (0-255)
	
    		//r0 = r0 + r3;		//add calibration offset
			r0 = r0 + r13;		//add 3db correction offset
 			r0 = max(r0,r14);	//make sure its not less than low clip
			r0 = min(r0,r15);	//make sure its not bigger than high clip
			dm(i0,1) = r0;		//save vu_result[i]
			
    		// get PK value
    		r4 = vumeter_info;
    		r8 = r5;
    		r12 = VUMETER_PARM_PPMPEAK;
   			ccall(_VUMeterGet);
   			// r0 contains the PK value (0-255) 
   			
    		//r0 = r0 + r3;		//add calibration offset
 			r0 = max(r0,r14);	//make sure its not less than low clip
			r0 = min(r0,r15);	//make sure its not bigger than high clip
			dm(i1,1) = r0;		//save pk_result[i]

		vu_loop:	
    		r5 = r5 + 1;
    
		// transform VU and PK results onto LED data
    	call translate_meter_results;

		// shift out LED data
    	call shifter;

		//which pair is selected (from atmel)
		r0 = dm(TDM_IN_ctl + 9);
		r0 = fext r0 by 0:8;
		dm(selected_pair) = r0;
		
    	// extract volume information from Atmel Data
    	b1 = volume;				//base address for volume lookup table							
    	r0 = dm(TDM_IN_ctl + 10); 	//gain data from tdm ctl in
  		r3 = fext r0 by 24:8;       //extract ch1 gain
   		m2 = r3;                    //modifier equals 8 bit gain
   		f2 = dm(m2,i1);             //f2 = float-gain from lookup table
    	dm(output_gain_new) = f2;	    //save float gain 
//		dm(output_gain) = f2;
    	
    	
    	// get channel active data from Atmel.  This data used to illuminate ERR LED on display.
    	r0 = dm(TDM_IN_ctl + 6);
    	dm(madiChanNotActive) = r0;
    	
    	
    	
		jump main_loop; //loop for ever

///////////////////////////////////////////////////////////
///////////////////////  sport0_isr ///////////////////////
//
// this is the interrupt service routine for audio tdm data 
// in this will happen every sampling rate
// each time 32 samples is ready for 32 channel
// each sample is processed for VU and PEAK
// also the selected gain is applied to the selected pair
// and the result is copied on the first output pair
// for monitoring and speakers
//
sport0_isr:

/* // timing flag ON
	USTAT1=DM(IOSTAT);
	BIT SET USTAT1 FLG7; 
	DM(IOSTAT)=USTAT1;
//*/

	// use alternate registers for interrupt
	bit set mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop;

	//save astat
	r0 = astat;
	dm(astat_save) = r0;

	b0 = TDM_IN_audio;		//base address for TDM_IN_audio
	b1 = TDM_OUT_audio;		//base address for TDM_OUT_audio
	b2 = audio_in_float;    //base address for audio_in_float

	r0 = -23;	//scaling factor for changing fixed to floating point

	//loop for channel 0 to 32
	lcntr = 32,do sport0_loop1 until lce;
		r1 = dm(i0,1);	//get TDM Input audio data
		dm(i1,1) = r1;	//set TDM Output audio data
		f1 = float r1 by r0; //change input from fixed to floating point value
	sport0_loop1:
		dm(i2,1) = f1; //save floating point value

		
		
		// RAMP output gain:  output_gain = output_gain + (output_gain_new - output_gain)*RAMPTIMECONST;
	f1 = dm(output_gain);	   // current output gain in dsp
	f2 = dm(output_gain_new);// new output gain from atmel
	f2 = f2 - f1;
	f7 = RAMPTIMECONST;
	f2 = f2 * f7;
	f1 = f1 + f2;
	
	dm(output_gain) = f1;	
		
		
	//set AES1 OUT according to pair_select and volume data 
	//this is going to be monitor output
//	r2 = dm(TDM_IN_ctl+9);		//pair select value from atmel
	r2 = dm(selected_pair);		//pair select value from atmel
	r1 = TDM_IN_audio;			//base address for TDM_IN_audio	
	r1 = r1 + r2;				//add pair offset
	i0 = r1;					
	r1 = dm(i0, 1);			//left channel sample data of the pair selected

	

	
	 

	//nop; nop; nop; nop;	 
	// apply gain to left channel
	f1 = float r1 by r0;	//change value to floating point
	f2 = dm(output_gain);	//output gain
	f1 = f1 * f2;			//apply gain
	r3 = 23;				//scaling factor for changing floating to fixed point 
	r1 = fix f1 by r3;		//change value to fixed point	
    dm(TDM_OUT_audio) = r1; //save new value for AES1 LEFT OUT (ch0)
	
	// apply gain to right channel
	r1 = dm(i0, 1);			//right channel sample data of the pair selected
	f1 = float r1 by r0;	//change value to floating point
	f1 = f1 * f2;			//apply gain
	r1 = fix f1 by r3;		//chnag value to fixed point

	dm(TDM_OUT_audio + 1) = r1;	//save new value for AES1 RIGHT OUT (ch1)

	// Do VUMeter processing
	r4 = vumeter_info;
   	ccall(_VUMeterCalc);

	//restore astat
	r0 = dm(astat_save);
	astat=r0;

/* //timing flag OFF
	USTAT1=DM(IOSTAT);
	BIT CLR USTAT1 FLG7; 
	DM(IOSTAT)=USTAT1;
//*/

	rti (db);
	// back to primary registers 
    bit clr mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop;
 	nop;
///////////////////////////////////////////////////////////

///////////////////////////////////////////////////////////
////////////// translate_meter_results ////////////////////
//
// this routine gets the VU and PK results and transforms 
// it into data ready for LEDs. It also adds the pair 
// select LED to the selected pair.
//
// TDM_IN_ctl[9] hold the pair_select from atmel
// value: 0 to 30, step 2
//
translate_meter_results:
	b0 = vu_results;		//base address for VU results
	b3 = pk_results;		//base address for PK results
	b1 = shift_data;		//base address for shift data
	b2 = vu_data; 			//base address for VU lookup table	
	b4 = pk_data;			//base address for PK lookup table

	//loop for channel 0 to 31
	lcntr=32,do trans_loop1 until lce;
		r0 = dm(I0,1);		//get VU result
		m2 = r0;			//offset for VU lookup table
		r0 = dm(m2,i2);		//get value from VU lookup table
		r3 = dm(I3,1);		//get PK result
		m2 = r3;			//offset for PK lookup table
		r3 = dm(m2,i4);		//get value from PK lookup table
		r0 = r3 or r0;		//combine VU value and PK value
	trans_loop1:	
		dm(i1,1)=r0;		//save value in shift data

	b0 = shift_data;		//base address for shift data
	
	// add selector bit for channels:
	// 0, 8 , 16, 24 : sel_1
	// 1, 9 , 17, 25 : sel_2
	// 2, 10, 18, 26 : sel_3
	// 3, 11, 19, 27 : sel_4
	lcntr = 4, do trans_loop2 until lce;
		r0 = dm(i0,0); //get shift_data[8*i]
		r1 = sel_1;
		r0 = r0 or r1; //add sel_1 value
		dm(i0,1) = r0; //save new shift_data[8*i]		

		r0 = dm(i0,0); //get shift_data[8*i + 1]
		r1 = sel_2;
		r0 = r0 or r1; //add sel_2 value
		dm(i0,1) = r0; //save new value		
		
		r0 = dm(i0,0); //get shift_data[8*i + 2]
		r1 = sel_3;
		r0 = r0 or r1; //add sel_3 value
		dm(i0,1) = r0; //save new value		
		
		r0 = dm(i0,0); //get shift_data[8*i + 3]
		r1 = sel_4;
		r0 = r0 or r1; //add sel_4 value
	trans_loop2:	
		dm(i0,5) = r0; //save new value
	
	// add pair select LED to the selected pair
//	r0 = dm(TDM_IN_ctl+9); //selected pair from atmel
	r0 = dm(selected_pair); //selected pair from atmel
	b0 = shift_data; 	   //base address for shift data
	m0 = r0;			   //offset for which pair
	r1 = dm(m0, i0);
	r0 = PAIR_SELECTED;
	r1 = r1 or r0;		   //add pair select LED

	dm(m0, i0) = r1;
	
	
	
	// add error LED shift out data.  Atmel sends DSP 16 bits of data for current 32 channels of audio.  Data for remaining 32 channels is only sent when
	// the next 32 chans are selected.
	
	b0 = shift_data+30;
	//L0 = 32;
	r0 = dm(madiChanNotActive);
	r3 = 0; // bit counter
	m3 = 0; //shift_data index counter increments by 2.
	r6 = 0; // temporary
	
	lcntr = 16, do errDataLoop until lce;
		
		r5 = dm(i0,0); // read shift data
		r3 = r3 + 1;
		
		
		r2 = lshift r0 by r3;// look at bit in madiChanNotActive register and increment to next bit.
		r6 = ERRORINDICATOR;
		
		btst r2 by 16; // test bit 16
		if sz jump doNothing; 
		
			r5 = r5 or r6;;
	
doNothing:

		
		dm(i0,-2) = r5;
		nop;
		errDataLoop: nop; nop; 	
	
	rts (db);
	nop; //dm(m0, i0) = r1;		   //save new value			
	nop;
	
		
		
	
	
	
	
	
	
///////////////////////////////////////////////////////////
		
///////////////////////////////////////////////////////////
/////////////////////// shifter ///////////////////////////
//
// This routine sends display data to the display boards
//
// FLG0 is Data
// FLG1 is Clock
// FLG3 is Output Enable (Active Low)
// FLG6 is Display 1 Latch Enable
// FLG5 is Display 2 Latch Enable
// FLG2 is Display 3 Latch Enable
// FLG4 is Display 4 Latch Enable
//
// mux_count2 = 0x0 to 0xF
//
// mux_count = mux_count2[1..0] = 0x0 to 0x3 
// mux_count determines which 2 channels out of 8 should be displayed
//
// disp_group = mux_count2[3..2] = 0x0 to 0x3
// disp_group determines which display board out of 4 boards is on
//
shifter:
	bit tst ustat2 b#00000000000000000000000000000001;
	if not tf  rts; //if not mux time, return
	
	bit clr ustat2 b#00000000000000000000000000000001;	
// dec 10 2012	bit set astat FLG3;	//oe=1 display off
	bit set MDOEIOREG MDOEIOBIT;


	//update mux_count2
	r0 = 0xF; 
	r2 = dm(mux_count2);
	r2 = r2 + 1;
	r2 = r2 and r0; //make sure the counter doesn't overflow in long term
	dm(mux_count2) = r2;

	//update mux_count
	r1 = fext r2 by 0:2;
	dm(mux_count) = r1;
	
	//update disp_group
	r3 = fext r2 by 2:2;
	dm(disp_group) = r3;	

	//jump disp_group_3; //test

	// check which display board should be updated
	r0 = 0;
	comp(r3, r0);
	if eq jump disp_group_0;
	
	r0 = 1;
	comp(r3, r0);
	if eq jump disp_group_1;

	r0 = 2;
	comp(r3, r0);
	if eq jump disp_group_2;

	jump disp_group_3;

	//update display board 1
	disp_group_0:
		// if its the first pair in this board (board 1)
		// turn off previous board (board 4)
		r1 = pass r1;
		if ne jump no_turn_off_0;
	
		idle; //wait for one interrupt before shifting out
	
		// shift out all 0s (32 is enough) 
		lcntr = 32,do shifter00 until lce;
//dec 10 2012			bit clr astat FLG0|FLG1;//assume 0 data and clock=0
//Ali-Rem			bit clr MDCLKIOREG MDCLKIOBIT;
			bit clr MDDATAINIOREG MDDATAINIOBIT;
			bit clr MDCLKIOREG MDCLKIOBIT; //Ali-Add
			
			nop;
// DEC 10 2012			bit set astat FLG1;	//clock=1
			bit set MDCLKIOREG MDCLKIOBIT;	
	
		shifter00:	
			nop;

		// latch in all 0s on board 4
		USTAT1 = DM(IOSTAT);
		BIT SET USTAT1 FLG4; //strobe=1
		DM(IOSTAT) = USTAT1;

		nop;nop;nop;nop;nop;

		USTAT1 = DM(IOSTAT);
		BIT CLR USTAT1 FLG4; //strobe=0
		DM(IOSTAT) = USTAT1;
	
		no_turn_off_0:
			r0 = shift_data; //base address for display data
			r0 = r0 + r1; //add mux_count offset
			i4 = r0;		
			m4 = 4;
			r0 = dm(i4,m4); //data for shift out

			idle; //wait for one interrupt before shifting out
	
			//shift out first 32 bits
			r1 = 0;
			lcntr = 32,do shifter01 until lce;
//dec 10 2012				bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				
				btst r0 by r1;
				if  sz  jump(pc,2);	
				bit set MDDATAINIOREG MDDATAINIOBIT;
				bit set MDCLKIOREG MDCLKIOBIT;
// dec 10 2012				bit set astat FLG0;	//data=1 
// dec 10 2012				bit set astat FLG1;	//clock=1
				
				
				
			shifter01:	
				r1 = r1 + 1;	//increment pointer

			r0 = dm(i4,m4); //data for shift out
	
			idle; //wait for one interrupt before shifting out
	
			//shift out second 32 bits
			r1 = 0;
			lcntr = 32,do shifter02 until lce;
				
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT; 
// dec 10 2012				bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				btst r0 by r1;
				if  sz  jump(pc,2);	
// DEC 10 2012	bit set astat FLG0;	//data=1 
				bit set MDDATAINIOREG MDDATAINIOBIT;	
// DEC 10 2012  bit set astat FLG1;	//clock=1
				bit set MDCLKIOREG MDCLKIOBIT;
			shifter02:	
				r1 = r1 + 1;	//increment pointer

			// latch in 64 bits on board 1
			USTAT1 = DM(IOSTAT);
			BIT SET USTAT1 FLG6; //strobe=1
			DM(IOSTAT) = USTAT1;

			nop;nop;nop;nop;nop;

			USTAT1 = DM(IOSTAT);
			BIT CLR USTAT1 FLG6; //strobe=0
			DM(IOSTAT) = USTAT1;

			jump shifter_end;
	
	//update display board 2
	disp_group_1:
		// if its the first pair in this board (board 2)
		// turn off previous board (board 1)
		r1 = pass r1;
		if ne jump no_turn_off_1;
	
		idle; //wait for one interrupt before shifting out
	
		lcntr = 32,do shifter10 until lce;
//DEC 10 2012			bit clr astat FLG0|FLG1;//assume 0 data and clock=0
			bit clr MDDATAINIOREG MDDATAINIOBIT;
			bit clr MDCLKIOREG MDCLKIOBIT;
		
			nop;
// DEC 10 2012			bit set astat FLG1;	//clock=1
			bit set MDCLKIOREG MDCLKIOBIT;
		shifter10:	
			nop;
	
		// latch in all 0s on board 1
		USTAT1 = DM(IOSTAT);
		BIT SET USTAT1 FLG6; //strobe=1
		DM(IOSTAT) = USTAT1;

		nop;nop;nop;nop;nop;

		USTAT1 = DM(IOSTAT);
		BIT CLR USTAT1 FLG6; //strobe=0
		DM(IOSTAT) = USTAT1;
	
		no_turn_off_1:
			r0 = shift_data + 8; //base address for display data
			r0 = r0 + r1; //add mux_count offset
			i4 = r0;		
			m4 = 4;
			r0 = dm(i4,m4); //data for shift out

///TEST START
		//	r1 = dm(shift_data2);
			r3 = 0xFFFFFF00;
			r1 = r1 and r3;
			r2 = r0 and r3;
			comp (r1, r2);
			if eq jump (PC,3);
		//	dm(shift_data2) = r2;

			nop;
			nop;			
///TEST END
			
			idle; //wait for one interrupt before shifting out
	
			//shift out first 32 bits
			r1 = 0;
			lcntr = 32,do shifter11 until lce;
//DEC 10 2012	bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;
				
				btst r0 by r1;
				if  sz  jump(pc,2);	
// DEC 10 2012				bit set astat FLG0;	//data=1 
				bit set MDDATAINIOREG MDDATAINIOBIT;

// DEC 10 2012				bit set astat FLG1;	//clock=1
				bit set MDCLKIOREG MDCLKIOBIT;

			shifter11:	
				r1 = r1 + 1;	//increment pointer

			r0 = dm(i4,m4); //data for shift out
	
			idle; //wait for one interrupt before shifting out
	
			//shift out second 32 bits
			r1 = 0;
			lcntr = 32,do shifter12 until lce;
// DEC 10 2012	bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				btst r0 by r1;
				if  sz  jump(pc,2);	
//DEC 10 2012	bit set astat FLG0;	//data=1 
				bit set MDDATAINIOREG MDDATAINIOBIT;

// DEC 10 2012	bit set astat FLG1;	//clock=1
				bit set MDCLKIOREG MDCLKIOBIT;


			shifter12:	
				r1 = r1 + 1;	//increment pointer
	
			//latch in 64 bits on board 2
			USTAT1 = DM(IOSTAT);
			BIT SET USTAT1 FLG5; //strobe=1
			DM(IOSTAT) = USTAT1;

			nop;nop;nop;nop;nop;

			USTAT1 = DM(IOSTAT);
			BIT CLR USTAT1 FLG5; //strobe=0
			DM(IOSTAT) = USTAT1;
	
			jump shifter_end;
			
	//update display board 3
	disp_group_2:
		// if its the first pair in this board (board 3)
		// turn off previous board (board 2)
		r1 = pass r1;
		if ne jump no_turn_off_2;
	
		idle; //wait for one interrupt before shifting out
	
		// shift out all 0s (32 is enough) 
		lcntr = 32,do shifter20 until lce;
//DEC 10 2012			bit clr astat FLG0|FLG1;//assume 0 data and clock=0
			bit clr MDDATAINIOREG MDDATAINIOBIT;
			bit clr MDCLKIOREG MDCLKIOBIT;

			nop;
// DEC 10 2012			bit set astat FLG1;	//clock=1
			bit set MDCLKIOREG MDCLKIOBIT;

		shifter20:	
			nop;

		// latch in all 0s on board 2
		USTAT1 = DM(IOSTAT);
		BIT SET USTAT1 FLG5; //strobe=1
		DM(IOSTAT) = USTAT1;

		nop;nop;nop;nop;nop;

		USTAT1 = DM(IOSTAT);
		BIT CLR USTAT1 FLG5; //strobe=0
		DM(IOSTAT) = USTAT1;
	
		no_turn_off_2:
			r0 = shift_data + 16; //base address for display data
			r0 = r0 + r1; //add mux_count offset
			i4 = r0;		
			m4 = 4;
			r0 = dm(i4,m4); //data for shift out

			idle; //wait for one interrupt before shifting out
	
			//shift out first 32 bits
			r1 = 0;
			lcntr = 32,do shifter21 until lce;
// DEC 10 2012	bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				btst r0 by r1;
				if  sz  jump(pc,2);	
// DEC 10 2012				bit set astat FLG0;	//data=1 
// DEC 10 2012				bit set astat FLG1;	//clock=1
				bit set MDDATAINIOREG MDDATAINIOBIT;
				bit set MDCLKIOREG MDCLKIOBIT;

			shifter21:	
				r1 = r1 + 1;	//increment pointer

			r0 = dm(i4,m4); //data for shift out
	
			idle; //wait for one interrupt before shifting out
	
			//shift out second 32 bits
			r1 = 0;
			lcntr = 32,do shifter22 until lce;
// dec 10 2012	bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				btst r0 by r1;
				if  sz  jump(pc,2);	
// dec 10 2012				bit set astat FLG0;	//data=1 
// dec 10 2012				bit set astat FLG1;	//clock=1
				bit set MDDATAINIOREG MDDATAINIOBIT;
				bit set MDCLKIOREG MDCLKIOBIT;

			shifter22:	
				r1 = r1 + 1;	//increment pointer

			// latch in 64 bits on board 3
// dec 10 2012			bit set astat FLG2;	//strobe=1
			bit set MDLE3IOREG MDLE3IOBIT;

			nop;nop;nop;nop;nop;
// DEC 10 2012			bit clr astat FLG2;	//strobe=0
			bit clr MDLE3IOREG MDLE3IOBIT;

			jump shifter_end;
	
	//update display board 4
	disp_group_3:
		// if its the first pair in this board (board 4)
		// turn off previous board (board 3)
		//jump no_turn_off_3; //test
		r1 = pass r1;
		if ne jump no_turn_off_3;
	
		idle; //wait for one interrupt before shifting out
	
		lcntr = 32,do shifter30 until lce;
// dec 10 2012			bit clr astat FLG0|FLG1;//assume 0 data and clock=0
			bit clr MDDATAINIOREG MDDATAINIOBIT;
			bit clr MDCLKIOREG MDCLKIOBIT;


			nop;
// dec 10 2012			bit set astat FLG1;	//clock=1
			bit set MDCLKIOREG MDCLKIOBIT;

		shifter30:	
			nop;
	
		// latch in all 0s on board 3
// dec 10 2012		bit set astat FLG2;	//strobe=1
		bit set MDLE3IOREG MDLE3IOBIT;
		nop;nop;nop;nop;nop;
// dec 10 2012		bit clr astat FLG2;	//strobe=0
		bit clr MDLE3IOREG MDLE3IOBIT;
	
		no_turn_off_3:
			r0 = shift_data + 24; //base address for display data
			r0 = r0 + r1; //add mux_count offset
			i4 = r0;		
			m4 = 4;
			r0 = dm(i4,m4); //data for shift out

			idle; //wait for one interrupt before shifting out
	
			//shift out first 32 bits
			r1 = 0;
			lcntr = 32,do shifter31 until lce;
// DEC 10 2012				bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				btst r0 by r1;
				if  sz  jump(pc,2);	
// DEC 10 2012				bit set astat FLG0;	//data=1 
// DEC 10 2012				bit set astat FLG1;	//clock=1
				bit set MDDATAINIOREG MDDATAINIOBIT;
				bit set MDCLKIOREG MDCLKIOBIT;

			shifter31:	
				r1 = r1 + 1;	//increment pointer

			r0 = dm(i4,m4); //data for shift out
	
			idle; //wait for one interrupt before shifting out
	
			//shift out second 32 bits
			r1 = 0;
			lcntr = 32,do shifter32 until lce;
// dec 10 2012				bit clr astat FLG0|FLG1;//assume 0 data and clock=0
				bit clr MDDATAINIOREG MDDATAINIOBIT;
				bit clr MDCLKIOREG MDCLKIOBIT;

				btst r0 by r1;
				if  sz  jump(pc,2);	
// dec 10 2012				bit set astat FLG0;	//data=1 
// dec 10 2012				bit set astat FLG1;	//clock=1
				bit set MDDATAINIOREG MDDATAINIOBIT;
				bit set MDCLKIOREG MDCLKIOBIT;


			shifter32:	
				r1 = r1 + 1;	//increment pointer
	
			//latch in 64 bits on board 4
			USTAT1 = DM(IOSTAT);
			BIT SET USTAT1 FLG4; //strobe=1
			DM(IOSTAT) = USTAT1;

			nop;nop;nop;nop;nop;

			USTAT1 = DM(IOSTAT);
			BIT CLR USTAT1 FLG4; //strobe=0
			DM(IOSTAT) = USTAT1;

	shifter_end:
		rts(db);
// DEC 10 2012		bit clr astat FLG3;	//oe=0 display on	
		bit clr MDOEIOREG MDOEIOBIT;

		nop;

