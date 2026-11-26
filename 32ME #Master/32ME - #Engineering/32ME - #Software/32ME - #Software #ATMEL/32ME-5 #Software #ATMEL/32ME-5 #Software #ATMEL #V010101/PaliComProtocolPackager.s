	.module PaliComProtocolPackager.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\PaliComProtocolPackager.c
	.dbfunc e paliPackInit _paliPackInit fV
;              i -> R16,R17
	.even
_paliPackInit::
	.dbline -1
	.dbline 9
; #include "PaliComProtocolPackager.h"
; 
; static int arrayCounter;
; unsigned char paliPackTxArrayGlobal[MAXPACKETLENGTH];
; 
; 
; 
; void paliPackInit(void)
; {
	.dbline 10
;  	 int i=0;
	.dbline 11
; 	 arrayCounter = 0;
	clr R2
	clr R3
	sts _arrayCounter+1,R3
	sts _arrayCounter,R2
	.dbline 14
; 	 	 
; 	 // initialize all elements within array to 0
; 	 for (i= MAXPACKETLENGTH; i>= 0; i--)
	ldi R16,12
L2:
	.dbline 15
; 	 {
	.dbline 16
; 	  	 paliPackTxArrayGlobal[i] = 0;
	ldi R24,<_paliPackTxArrayGlobal
	ldi R25,>_paliPackTxArrayGlobal
	movw R30,R16
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 17
; 	 }
L3:
	.dbline 14
	subi R16,1
	sbci R17,0
	.dbline 14
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brge L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 I
	.dbend
	.dbfunc e paliPackager _paliPackager fV
;           data -> R18
;        address -> R16
	.even
_paliPackager::
	.dbline -1
	.dbline 32
; 	 
; 
; }
; 
; /******************************************************************************/
; /*  Name paliPackager														  */
; /*  Desc: packages data and address into an packet array conforming to the pali 
; /* 		  protocol
; /*  	  		   						 		   		 			   	   	  */
; /*																			  */
; /*																			  */
; /******************************************************************************/
; 
; void paliPackager(unsigned char address, unsigned char data)
; {
	.dbline 37
;  	  //unsigned char DTindex;
; 	  //unsigned char *packetArrayPointer;
; 	 
; 	 
; 	  paliPackTxArrayGlobal[0] = SYNCSTART0;
	ldi R24,254
	sts _paliPackTxArrayGlobal,R24
	.dbline 38
; 	  paliPackTxArrayGlobal[1] = SYNCSTART1;
	ldi R24,181
	sts _paliPackTxArrayGlobal+1,R24
	.dbline 39
; 	  paliPackTxArrayGlobal[2] = SYNCSTART2;
	ldi R24,202
	sts _paliPackTxArrayGlobal+2,R24
	.dbline 40
; 	  paliPackTxArrayGlobal[3] = SYNCSTART3;
	ldi R24,180
	sts _paliPackTxArrayGlobal+3,R24
	.dbline 41
; 	  paliPackTxArrayGlobal[4] = ADDRESSLENGTH;
	ldi R24,1
	sts _paliPackTxArrayGlobal+4,R24
	.dbline 42
; 	  paliPackTxArrayGlobal[5] = address;
	sts _paliPackTxArrayGlobal+5,R16
	.dbline 43
; 	  paliPackTxArrayGlobal[6] = DATALENGTH;
	sts _paliPackTxArrayGlobal+6,R24
	.dbline 44
; 	  paliPackTxArrayGlobal[7] = data;
	sts _paliPackTxArrayGlobal+7,R18
	.dbline 45
; 	  paliPackTxArrayGlobal[8] = SYNCEND0;
	ldi R24,254
	sts _paliPackTxArrayGlobal+8,R24
	.dbline 46
; 	  paliPackTxArrayGlobal[9] = SYNCEND1;
	ldi R24,181
	sts _paliPackTxArrayGlobal+9,R24
	.dbline 47
; 	  paliPackTxArrayGlobal[10] = SYNCEND2;
	ldi R24,202
	sts _paliPackTxArrayGlobal+10,R24
	.dbline 48
; 	  paliPackTxArrayGlobal[11] = SYNCEND3;
	ldi R24,180
	sts _paliPackTxArrayGlobal+11,R24
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbsym r data 18 c
	.dbsym r address 16 c
	.dbend
	.dbfunc e paliPackTransmit _paliPackTransmit fV
;           data -> R10
	.even
_paliPackTransmit::
	st -y,R10
	.dbline -1
	.dbline 73
; 	 
; 	 
; 	  /*
;   	  DataTransmit[0] = SYNCSTART0;
; 	  DataTransmit[1] = SYNCSTART1;
; 	  DataTransmit[2] = SYNCSTART2;
; 	  DataTransmit[3] = SYNCSTART3;
; 	  DataTransmit[4] = AddressLength;
; 	  DataTransmit[5] = address;
; 	  DataTransmit[6] = DataLength;
; 	  DataTransmit[7] = data;
; 	  DataTransmit[8] = SYNCEND0;
; 	  DataTransmit[9] = SYNCEND1;
; 	  DataTransmit[10] = SYNCEND2;
; 	  DataTransmit[11] = SYNCEND3;
; 	  */
; 	
; 	  
; 	 // return DataTransmit;	  
; } 
; 
; 
; 
; void paliPackTransmit(void)
; {
	.dbline 77
;  	 
; 	 unsigned char data;
; 	 
; 	 if (arrayCounter == 12)
	lds R24,_arrayCounter
	lds R25,_arrayCounter+1
	cpi R24,12
	ldi R30,0
	cpc R25,R30
	brne L19
X1:
	.dbline 78
; 	 {
	.dbline 79
; 	  	arrayCounter = 0;
	clr R2
	clr R3
	sts _arrayCounter+1,R3
	sts _arrayCounter,R2
	.dbline 80
; 	 }
L19:
	.dbline 82
; 	 
; 	 data = paliPackTxArrayGlobal[arrayCounter];
	ldi R24,<_paliPackTxArrayGlobal
	ldi R25,>_paliPackTxArrayGlobal
	lds R30,_arrayCounter
	lds R31,_arrayCounter+1
	add R30,R24
	adc R31,R25
	ldd R10,z+0
	.dbline 85
; 	 
; 	 
;  	 UARTV2TransmitByte(data);
	mov R16,R10
	xcall _UARTV2TransmitByte
	.dbline 87
; 
;  	 arrayCounter++;	 
	lds R24,_arrayCounter
	lds R25,_arrayCounter+1
	adiw R24,1
	sts _arrayCounter+1,R25
	sts _arrayCounter,R24
	.dbline -2
L18:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\PaliComProtocolPackager.c
_arrayCounter:
	.blkb 2
	.dbsym s arrayCounter _arrayCounter I
_paliPackTxArrayGlobal::
	.blkb 12
	.dbsym e paliPackTxArrayGlobal _paliPackTxArrayGlobal A[12:12]c
_time:
	.blkb 1
	.dbfile C:\DOCUME~1\IRINAZ~1\Desktop\Adam\32MEFP~1\AES\Atmel\FRONTP~1\V010100\TimerLib.h
	.dbsym s time _time c
_timerSel:
	.blkb 1
	.dbsym s timerSel _timerSel c
; 
; }
; 
; 
; 
; 
; 
; 
; 
; 
; 
; 
; 
; 
; 
; 
; /*
; package WBSLoggingApplicationProtocol;
; 
; /*import NetworkNTPUDP.NetworkNTPUDP;
; import OGP.OGPCard;
; import java.io.IOException;
; import java.net.UnknownHostException;
; import java.nio.ByteBuffer;
; 
; import java.util.Date;
; 
; 
; public class WBSLAPPackager {
;     
; // PROTOCOL CONSTANTS//
;     
; // State machine States
;     private static final int STATE_LOGSYNC0  = 13;
;     private static final int STATE_LOGSYNC1 = 14;
;     private static final int STATE_LOGSYNC2 = 15;
;     private static final int STATE_LOGSYNC3 = 16;
;     private static final int STATE_ALEN = 17;
;     private static final int STATE_ADDR = 18;
;     private static final int STATE_ADLEN = 19;
;     private static final int STATE_ADATA = 20;
;     private static final int STATE_ENDLOGSYNC0 = 21;
;     private static final int STATE_ENDLOGSYNC1 = 22;
;     private static final int STATE_ENDLOGSYNC2 = 23;
;     private static final int STATE_ENDLOGSYNC3 = 24;
;     
; // WBS Logging software protocol constatns
;     private static final byte ENDLOGSYNC0 = (byte)0xFE;
;     private static final byte ENDLOGSYNC1 = (byte)0xB5;
;     private static final byte ENDLOGSYNC2 = (byte)0xCA;
;     private static final byte ENDLOGSYNC3 = (byte)0xB4;
;     private static final byte LOGSYNC0 = (byte)0xFE;
;     private static final byte LOGSYNC1 = (byte)0xB5;
;     private static final byte LOGSYNC2 = (byte)0xCA;
;     private static final byte LOGSYNC3 = (byte)0xB4;
;     
;     private static final int BUFFERSIZE = 255;
;     private static final int ENDOFINITINDEX = 27;
;    
;     
; // Data type data packaging routine constants //
;     // NTP : setRequestNTP
;     private static final int NTPADDRESSINDEX = 18;
;     private static final byte NTPADLEN = 0x08;
;      private static final int NTPLENGTH  = 8;
;     
;     
; // Open gear protocol constants
;     private static final byte TCPIPSYNC0 = (byte)0xBA;
;     private static final byte TCPIPSYNC1 = (byte)0xD2;
;     private static final byte TCPIPSYNC2 = (byte)0xAC;
;     private static final byte TCPIPSYNC3 = (byte)0xE5;
;     private static final byte SOURCEADDRESS = (byte)0x00;
;     private static final byte INITDESTADDRESS = (byte)0x1E;
;     private static final byte GET_PARAM_RESPONSE = (byte)0xC9;
;     private static final byte GET_PARAM_REQUEST = (byte)0x49;
;     private static final byte LOGREQOID0 = (byte)0x61;
;     private static final byte LOGREQOID1 = (byte)0x0F;
;     private static final byte RC = (byte)0x00;
;     
;     //d ebugging
;     // NTPDataToDateString
;     private static final byte NTPADDR = (byte)0x01;
;     private static final int NTPDATALENGTH = 8;
;     private static final int NTPDATAOFFSET = 0;
;     
;     
;     /**
;      * Desc: function calculates the total length of the WBS logging application protocol
;      *       Logging Data Request.  This function assumes that the initial data is ENDOFINITINDEX+1
;      *       bytes long which includes the NTP data.
;      * @param datatypeaddressarray
;      * @return int requestlength
;      */
; /*
;     public int getTotalRequestLength(byte [] datatypeaddressarray){
;         int requestlength = 0;
;         int i, alen = 0;
;         
;         for(i = 0; datatypeaddressarray[i]!=(byte)0x00; i++){
;            alen = i;
;         }
;         
;         requestlength = (ENDOFINITINDEX + 1) + (alen*2) + 4;
;         return requestlength;
;         
;     }
;     
;     
;     
;     /**
;      * 
;      * @param datatypeaddressarray
;      * @return 
;      *//*
;     public byte getAlenByte(byte[] datatypeaddressarray){
;         int requestlength = 0;
;         int i, alen = 0;
;         Integer aleninteger;
;         byte alenbyte;
;         
;         for(i = 0; datatypeaddressarray[i]!=(byte)0x00; i++){
;            alen++;
;         }
;         // calculate alen
;         aleninteger = new Integer (alen);
;         alenbyte = aleninteger.byteValue();
;         
;         return alenbyte;
;         
;     }
;     
;     /**
;      * desc: converts int slot number (0 - 20) into OGP protocol (0x10 + slotnumber) byte value
;      *       for slot address
;      * @param slotaddress
;      * @return slotaddressbyte
;      *//*
;     public byte getOGPSlotAddressByte(int slotaddress){
;         Integer slotaddressinteger;
;         byte slotaddressbyte;
;         
;         slotaddress = slotaddress + 16;
;         slotaddressinteger = new Integer(slotaddress);
;         slotaddressbyte = slotaddressinteger.byteValue();
;         return slotaddressbyte;
;                 
;     }
;     
;     
;     /**
;      * Desc: !!maximum # of datatype addresses in request is 120!! 
;      * @param datatypeaddressarray
;      * @return 
;      *//*
;     public byte[] setRequest(byte[] datatypeaddressarray, int slotaddress){
;         
;         int i, alenint; // loop counter
;         int arrayindex;  // counts data to be written to request.  used to calculate the OGP
;                          // length0 and length1 values
;         int datatypeaddressarrayindex; // keeps track of current index within request array
;         
;         int currentstate, nextstate; // keeps track of state within state machine
;         
;         byte alenbyte; // used to store alen value (address length)
;         Integer aleninteger; // used for conversoin of alen value into an byte from int
;         boolean continuerequestpackaging;
;         byte data = 0x00; 
;         
;         int lengthint;
;         Integer lengthinteger;
;         byte lengthbyte;
;         
;         byte dlen;
;         
;         int totalrequestlength = 0; // total length of Logging Data Request array
;         byte[] array; // 
;         
;         totalrequestlength = getTotalRequestLength(datatypeaddressarray);
;         array = new byte[totalrequestlength];
;         
;         // calculate length (array[8]) for OGP protocol
;         lengthint = totalrequestlength - 9;
;         lengthinteger = new Integer(lengthint);
;         lengthbyte = lengthinteger.byteValue();
;         // calculate dlen
;         lengthint = lengthint - 4;
;         lengthinteger = new Integer (lengthint);
;         dlen = lengthinteger.byteValue();
;         
;         // setup array for initial logging data request data
;         array[0] = TCPIPSYNC0; // BA
;         array[1] = TCPIPSYNC1; // D2
;         array[2] = TCPIPSYNC2; // AC
;         array[3] = TCPIPSYNC3; // E5
;         array[4] = SOURCEADDRESS; // source
;         array[5] = getOGPSlotAddressByte(slotaddress); // dest - WILL need to change according to card
;         array[6] = GET_PARAM_REQUEST; // message type
;         
;         array[7] = (byte)0x00; // length[1] will change according to length of address array
;         array[8] = lengthbyte; // length[0] will change according to length of address array
;         array[9] = RC; // return code
;         array[10] = LOGREQOID1; // oid[0]
;         array[11] = LOGREQOID0; // oid[1]
;         
;         array[12] = dlen; // dlen - will change according to length fo address array
;         array[13] = LOGSYNC0; // Log protocol SYNC
;         array[14] = LOGSYNC1;
;         array[15] = LOGSYNC2;
;         array[16] = LOGSYNC3; // End of SYNC
;         array[17] = getAlenByte(datatypeaddressarray); // alen Address Request length will change according to length of address array
;         array[18] = (byte)0x01; // Address for NTP
;         array[19] = (byte)0x08; // adlen of 8bytes for NTP
;         array[20] = (byte)0x00; // NTP data
;         array[21] = (byte)0x00;
;         array[22] = (byte)0x00;
;         array[23] = (byte)0x00;
;         array[24] = (byte)0x00;
;         array[25] = (byte)0x00;
;         array[26] = (byte)0x00;
;         array[ENDOFINITINDEX] = (byte)0x00; // end of NTP data
;         
;        
;         
;         // initialize variables before entering state machine
;         datatypeaddressarrayindex = 0;
;         i = 0;
;         continuerequestpackaging = true;
;         currentstate = STATE_ADDR;
;         nextstate = STATE_ADDR;
;         arrayindex = ENDOFINITINDEX + 1; // leave off at next available index in array[arraycounter];
;         
;         while (continuerequestpackaging){
;             
;             // beginning of state machine used to package WBS logging application 
;             // protocol reequest
;             data = datatypeaddressarray[datatypeaddressarrayindex];
;             currentstate = nextstate;
;             
;             switch (currentstate){
;                   
;                 case STATE_ADDR:
;                     // When no more data is within datatypeaddressarray the state
;                     // machine goes to endlogsync state.
;                     if (data == (byte)0x00){
;                         nextstate = STATE_ENDLOGSYNC0;
;                     }
;                     // NTP time data type address is ignored in state machine when putting
;                     // together a request, because this data has already been written in
;                     // this function prior to state machine.  NTP is always the
;                     // first piece of data in request!!  NTP is mandatory!
;                     else if(data == (byte)0x01){
;                         datatypeaddressarrayindex++;
;                         nextstate = STATE_ADDR;
;                     }
;                     else{
;                         array[arrayindex] = data;
;                         arrayindex++;
;                         datatypeaddressarrayindex++;
;                         nextstate = STATE_ADLEN;
;                     }
;                     break;
;                     
;                 case STATE_ADLEN: 
;                     // adlen of request always set to zero. except for NTP data
;                     array[arrayindex] = (byte)0x00;
;                     arrayindex++;
;                     nextstate = STATE_ADDR;
;                     break;
;                     
;                 case STATE_ENDLOGSYNC0:
;                     
;                     array[arrayindex]= ENDLOGSYNC0;
;                     arrayindex++;
;                     nextstate = STATE_ENDLOGSYNC1;
;                     break;
;                     
;                 case STATE_ENDLOGSYNC1:
;                     
;                     array[arrayindex]= ENDLOGSYNC1;
;                     nextstate = STATE_ENDLOGSYNC2;
;                     arrayindex++;
;                     break;
;                     
;                 case STATE_ENDLOGSYNC2:
;                     array[arrayindex]= ENDLOGSYNC2;
;                     nextstate = STATE_ENDLOGSYNC3;
;                     arrayindex++;
;                     break;
;                     
;                 case STATE_ENDLOGSYNC3:
;                     array[arrayindex]= ENDLOGSYNC3;
;                     continuerequestpackaging = false;
;                     arrayindex++;
;                     break;
;                     
;                 default:
;                     continuerequestpackaging = false;
;                     break;
;             }
;         
;         }
;         return array;
;     }
;     
;     
;     /*************************************************************************/
;     // BEGINNING OF DATA TYPE DATA PACKAGING ROUTINES                        //
;     /*************************************************************************/
;     
;     /**
;      * Desc: Updates NTP time and writes it to request array.
;      * @param array: Logging Data Request array data
;      * @param addressindex: index location of NTP address
;      * @param ntpsourceaddressarray: IP address from where the ntp data originates.
;      *        Array element [0] is the most significant byte of the ip address 
;      *        ie. 192.168.0.1 (msbyte = 192)
;      * @return
;      * @throws UnkownHostException
;      * @throws IOException 
;      *//*
;     public byte[] setRequestNTP(byte[] array, byte[] ntpsourceaddressarray) throws UnknownHostException, IOException{
;         int i, j; // for loop counters
;         byte[] datetimebyte = new byte[8];
;         
;         NetworkNTPUDP ntpobject = new NetworkNTPUDP();
;         
;         datetimebyte = ntpobject.getDateTime(ntpsourceaddressarray); 
;         
;         array[NTPADDRESSINDEX+1] = NTPADLEN;
;         
;         for (i=0; i<NTPLENGTH; i++){
;             array[NTPADDRESSINDEX+2+i] = datetimebyte[i];
;         }
;         
;         // DEBUGGING
;         long ntpdatalong = 0;
;         byte[] ntpbyte = new byte[8]; 
;         Date ntptodate;
;         String ntpdatestring;
;         
;      
;         // convert 8 byte ntp data into a type Long variable
;         ByteBuffer bufferntp = ByteBuffer.wrap(ntpbyte);
;         bufferntp = ByteBuffer.allocate(8);
;         bufferntp.put(datetimebyte, 0, 8);
;         ntpdatalong = bufferntp.getLong(0);
;         
;         // convert the ntp long data into a type Date data and convert into a 
;         // human readable string.
;         ntptodate = new Date(ntpdatalong);
;         ntpdatestring = ntptodate.toString();
;         
;        // return ntpdatestring;
;        // end debugging
;         
;         
;         
;         return array;
;         
;     }
;     
;  */
;     
;     
