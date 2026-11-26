
unsigned char AppendStatusBit(int bit_position, unsigned int status, unsigned char data); 



/***********************************************************************/	  
/* Desc: Function sets the specified bit location as 1 or zero		   */
/* Vars:  int bit_location : specified bit position 0 - 7 	  		   */
/* 		  int status: value 0 or 1	   	   			  	  	  		   */
/*		  unsigned char data : the byte of data to be set and returned */
/*		  		   			   	   		   		   	  	  	  		   */
/*																	   */
/***********************************************************************/

unsigned char AppendStatusBit(int bitLocation, unsigned int status, unsigned char data)
{
	 if (status == 0)
	 {
	  	data &= ~(1<<bitLocation);  // append 1 to bit_location
	 }
	 else
	 {
	     data |= (1<<bitLocation); // append 0 to bit location "bit_location"
	 
	 }
	 return data;
}

