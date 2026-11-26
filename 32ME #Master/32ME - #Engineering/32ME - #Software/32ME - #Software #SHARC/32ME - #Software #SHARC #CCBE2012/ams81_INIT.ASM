#include "def21065L.h"
#include "new65Ldefs.h"

// Define the system stacks. Note: A primary and alternate stack is used so
// that the interrupt routines can use a full register context switch. 
#define STACK_SIZE      100
.section /DM dmblock1;
.var    _stack[STACK_SIZE];
.var    _alt_stack[STACK_SIZE];

.section /PM pmblock0;
.GLOBAL 	Init_dsp;


Init_dsp:

	//ROUND32,SATURATE ALU OPERATIONS,
	bit set mode1 RND32|ALUSAT;nop;
    
	// Init secondary registers.
    bit set mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop;
    call init_registers;

    // Init the stack registers.
    l7 = STACK_SIZE;
    b7 = _alt_stack;
    i7 = _alt_stack+STACK_SIZE-1;
    i6 = i7;

    // Init primary registers.
    bit clr mode1 SRD1H|SRD1L|SRD2H|SRD2L|SRRFL|SRRFH;nop; //main DAGS/registers
    call init_registers;

    // Init the stack registers.
    l7 = STACK_SIZE;
    b7 = _stack;
    i7 = _stack+STACK_SIZE-1;
    i6 = i7;

	// timer 0 setup,generates MCLK for Internal reference
	// generates 24Mhz clock
	r0 = 2; dm(TPERIOD0) = r0;
	r0 = 1; dm(TPWIDTH0) = r0;	
	bit set mode2 PWMOUT0;NOP;
	bit set mode2 TIMEN0;NOP;
		
	// timer 1 setup,generates mux rate
	r0 = 12000; dm(TPERIOD1) = r0;
	r0 = 5000; dm(TPWIDTH1) = r0;	
	bit set mode2 PWMOUT1;NOP;
	bit set mode2 TIMEN1|INT_HI0;NOP; 
	bit clr mode2 INT_HI1;	//low priority interrupt

	
	// sport0 initialization
	// Audio TDM, 32 channels 
	// SRCTL0:
	//			DTYPE   = 01 => right-justified, sign extented MSB
	//			SENDN   = 0  => MSB first
	//			SLEN    = 23 => data word length = 23 + 1 = 24
	//			PACK    = 0  => no pack
	//			ICLK    = 0  => clock source external
	//			OPMODE  = 0  => non-I2S
	//			CKRE    = 1  => active clock edge is rising
	//			IRFS    = 0  => RFS source external
	//			IMODE   = 0  => receive compare disabled
	//			LRFS    = 0  => RFS is active high
	//			SDEN_A  = 1  => receive DMA enabled
	//			SCHEN_A = 1  => receive DMA Chaining enabled
	//			IMAT    = 0  => receive compare data(don't care)
	//			MCE		= 1	 => multi channel mode enabled
	//			NCH		= 31 => number of channels = 31 + 1 = 32
	//
	// STCTL0:
	//			DTYPE   = 00 => right-justified, fill MSB with 0 
	//			SENDN   = 0  => MSB first
	//			SLEN    = 23 => data word length = 23 + 1 = 24
	//			PACK    = 0  => no pack
	//			OPMODE  = 0  => non-I2S
	//			CKRE    = 1  => active clock edge is rising
	//			DITFS   = 0  => generate TFS only on new data(don't care)
	//			LTFS    = 0  => TFS is active high
	//			SDEN_A  = 1  => transmit DMA enabled
	//			SCHEN_A = 1  => transmit DMA Chaining enabled
	//			MFD		= 0  => no frame delay
	//
	r0=0xffffffff;dm(MRCS0)=r0;dm(MTCS0)=r0;	//select all channels in multi mode
	r0=0;dm(MRCCS0)=r0;	dm(MTCCS0)=r0;			//disable companding
	bit set imask SPR0I; 						//interrupt enabled
	r0=0x1F8C1172;dm(SRCTL0) = R0;		
	r0=0x000C1170;dm(STCTL0) = R0;		

	// sport1 initialization 
	// Control TDM, 20 Channels(control words)
	// SRCTL1:
	//			DTYPE   = 0 => right-justified, fill MSB 
	//			SENDN   = 0  => MSB first
	//			SLEN    = 31 => data word length = 31 + 1 = 32
	//			PACK    = 0  => no pack
	//			ICLK    = 0  => clock source external
	//			OPMODE  = 0  => non-I2S
	//			CKRE    = 1  => active clock edge is rising
	//			IRFS    = 0  => RFS source external
	//			IMODE   = 0  => receive compare disabled
	//			LRFS    = 0  => RFS is active high
	//			SDEN_A  = 1  => receive DMA enabled
	//			SCHEN_A = 1  => receive DMA Chaining enabled
	//			IMAT    = 0  => receive compare data(don't care)
	//			MCE		= 1	 => multi channel mode enabled
	//			NCH		= 19 => number of channels = 19 + 1 = 20
	//
	// STCTL1:
	//			DTYPE   = 00 => right-justified, fill MSB with 0 
	//			SENDN   = 0  => MSB first
	//			SLEN    = 31 => data word length = 31 + 1 = 32
	//			PACK    = 0  => no pack
	//			OPMODE  = 0  => non-I2S
	//			CKRE    = 1  => active clock edge is rising
	//			DITFS   = 0  => generate TFS only on new data(don't care)
	//			LTFS    = 0  => TFS is active high
	//			SDEN_A  = 1  => transmit DMA enabled
	//			SCHEN_A = 1  => transmit DMA Chaining enabled
	//			MFD		= 0  => no frame delay
	//

	bit clr imask SPR1I; 	//masks 1=unmasked
	r0=0x00fffff;dm(MRCS1)=r0;dm(MTCS1)=r0;	//select all channels in multi mode
	r0=0;dm(MRCCS1)=r0;	dm(MTCCS1)=r0;		//disable companding
	r0=0x138C11f0;dm(SRCTL1) = R0;			/* sport1 receive control register */	
	r0=0x000C11f0;dm(STCTL1) = R0;			/* sport1 transmit control register */

	// DMA initialization for sport0 
	r0 = tcb0_rx0a + 7;dm(CP0) = r0;	//CP0 = tcb0_rx0a[7]
	r0 = tcb4_tx0a + 7;dm(CP4) = r0;	//CP4 = tcb4_tx0a[7]

	// DMA initialization for sport1 
	r0 = tcb2_rx1a + 7;dm(CP2) = r0;	//CP2 = tcb2_rx1a[7]
	r0 = tcb6_tx1a + 7;dm(CP6) = r0;	//CP6 = tcb6_tx1a[7]
	
	bit set mode2 FLG3O|FLG2O|FLG1O|FLG0O;	//flag0 ~ 3 = outputs
	bit clr astat FLG3|FLG2|FLG1|FLG0;		//flga0 ~ 3 = 0

	// flag4 ~ 7 = output 
	USTAT1=DM(IOCTL)  ;
	BIT SET USTAT1 FLG4O|FLG5O|FLG6O|FLG7O;
	DM(IOCTL)=USTAT1;

	// flag4 ~ 7 = 0 
	USTAT1=DM(IOSTAT);
	BIT CLR USTAT1 FLG4|FLG5|FLG6|FLG7; 
	DM(IOSTAT)=USTAT1;

	IRPTL = 0x00000000;		/* clear pending interrupts */

	rts;
	
	
// ---------------------------------------------------------
// Initialize 'C' envir registers.
// ---------------------------------------------------------
init_registers:
    m5  = 0;
    m13 = 0;
    m6  = 1;
    m14 = 1;
    m7  = -1;
    m15 = -1;

    l0 = 0;
    l1 = 0;
    l2 = 0;
    l3 = 0;
    l4 = 0;
    l5 = 0;
    l6 = 0;
    l7 = 0;
    l8 = 0;
    l9 = 0;
    l10 = 0;
    l11 = 0;
    l12 = 0;
    l13 = 0;
    l14 = 0;
    l15 = 0;

    b0	= 0;
	b1	= 0;
	b2	= 0;
	b3	= 0;
	b4	= 0;
	b5	= 0;
	b6	= 0;
	b8	= 0;
	b9	= 0;
	b10	= 0;
	b11	= 0;
	b12	= 0;
	b13	= 0;
	rts (db);
	b14	= 0;
	b15	= 0;



