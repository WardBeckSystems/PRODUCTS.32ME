
--V101 fixed L/R reversal during load, line 298. Fixed parity reset generator code.


LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2sx4_aes IS
		PORT(
		mclk	: in	STD_LOGIC;
		lrclk	: in	STD_LOGIC;
		sclk	: in	STD_LOGIC;
		i2s1	: in	STD_LOGIC;
		i2s2	: in	STD_LOGIC;
		i2s3	: in	STD_LOGIC;
		i2s4	: in	STD_LOGIC;
		u1	: in	STD_LOGIC;--,u2,u3,u4	
		c1	: in	STD_LOGIC;--,c2,c3,c4	
		v1	: in	STD_LOGIC;--,v2,v3,v4 
		aes1	: out	STD_LOGIC;
		aes2	: out	STD_LOGIC;
		aes3	: out	STD_LOGIC;
		aes4	: out	STD_LOGIC;
		tcb	: out	STD_LOGIC;--channel status transfer control block out
		test  	: out	STD_LOGIC);
		
END i2sx4_aes;

ARCHITECTURE a OF i2sx4_aes IS

	SIGNAL block_counter	  : STD_LOGIC_VECTOR(7 DOWNTO 0);--0 t0 192 for channel status
	SIGNAL bit_counter	  : STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL bit_counter_r	  : STD_LOGIC_VECTOR(7 DOWNTO 0);--ripple counter
	SIGNAL in_reg1		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg2		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg3		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL in_reg4		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer1		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer2		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer3		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer4		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg1		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg2		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg3		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL out_reg4		  : STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal reset1		  : STD_LOGIC;
	signal reset2		  : STD_LOGIC;
	SIGNAL preamble		  : STD_LOGIC; --pre-amble pulse
	SIGNAL fsynch		  : STD_LOGIC;--aes lr frame synch
	signal x,y,z		  : STD_LOGIC; --pre-amble signals
	signal bitx1		  : STD_LOGIC; --bitx1 = toggle clock on bit boundries
	signal bitx2		  : STD_LOGIC; --bitx2 = toggle clock x2 for mid bit transitions -'1's
	signal tcb_int		  : STD_LOGIC; --for internal use aes template
	signal tcb_int2		  : STD_LOGIC; --for internal use crc
	signal aes_template	  : STD_LOGIC; --aes temp,ate with all 0 data
	signal data1		  : STD_LOGIC; --aes1 data and bit2x
	signal data2		  : STD_LOGIC; --aes2 data and bit2x
	signal data3		  : STD_LOGIC; --aes3 data and bit2x
	signal data4		  : STD_LOGIC; --aes4 data and bit2x
	signal load		  : STD_LOGIC; --load output reg
	signal aes1_pt		  : STD_LOGIC; --aes1 pulse train
	signal aes2_pt		  : STD_LOGIC; --aes2 pulse train
	signal aes3_pt		  : STD_LOGIC; --aes3 pulse train
	signal aes4_pt		  : STD_LOGIC; --aes3 pulse train
	signal aes1_pt_t	  : STD_LOGIC; --aes1 pulse train toggled = aes signal
	signal aes2_pt_t	  : STD_LOGIC; --aes2 pulse train
	signal aes3_pt_t	  : STD_LOGIC; --aes3 pulse train
	signal aes4_pt_t	  : STD_LOGIC; --aes3 pulse train
	signal parity1		  : STD_LOGIC; --parity1 counter
	signal parity_b1	  : STD_LOGIC; --parity1 buffer
	signal parity2		  : STD_LOGIC; --parity2 counter
	signal parity_b2	  : STD_LOGIC; --parity2 buffer
	signal parity3		  : STD_LOGIC; --parity3 counter
	signal parity_b3	  : STD_LOGIC; --parity3 buffer
	signal parity4		  : STD_LOGIC; --parity4 counter
	signal parity_b4	  : STD_LOGIC; --parity4 buffer
	signal parity5		  : STD_LOGIC; --parity5 counter
	signal parity_b5	  : STD_LOGIC; --parity5 buffer
	signal parity6		  : STD_LOGIC; --parity6 counter
	signal parity_b6	  : STD_LOGIC; --parity6 buffer
	signal parity7		  : STD_LOGIC; --parity7 counter
	signal parity_b7	  : STD_LOGIC; --parity7 buffer
	signal parity8		  : STD_LOGIC; --parity8 counter
	signal parity_b8	  : STD_LOGIC; --parity8 buffer
	signal parity_reset	  : STD_LOGIC; --parity reset pulse
	signal parity_reset_reset : STD_LOGIC; --parity reset pulse reset
	
BEGIN

------------------------------------------------------------------
--shift I2S data into buffers
	--process (lrclk)
	--BEGIN
				
	--	IF falling_edge(lrclk) THEN
		--reset1<='1';
	--	buffer1(63 DOWNTO 2)<=in_reg1(63 DOWNTO 2);
	--	buffer1(1)<=parity2;
	--	buffer1(0)<=parity1;
	--	buffer2(63 DOWNTO 0)<=in_reg2(63 DOWNTO 0);
	--	buffer3(63 DOWNTO 0)<=in_reg3(63 DOWNTO 0);
	--	buffer4(63 DOWNTO 0)<=in_reg4(63 DOWNTO 0);
		
		--parity_reset<='1';
		--parity2<='0';
		--parity3<='0';
		--parity4<='0';
	--	end if;
	--end process;
--count bits fo parity	
	process (sclk,lrclk)--parity
	BEGIN
	IF falling_edge(lrclk) THEN
		buffer1(63 DOWNTO 2)<=in_reg1(63 DOWNTO 2);
		buffer1(1)<=parity2;
		buffer1(0)<=parity1;
		buffer2(63 DOWNTO 2)<=in_reg2(63 DOWNTO 2);
		buffer2(1)<=parity4;
		buffer2(0)<=parity3;
		buffer3(63 DOWNTO 2)<=in_reg3(63 DOWNTO 2);
		buffer3(1)<=parity6;
		buffer3(0)<=parity5;
		buffer4(63 DOWNTO 2)<=in_reg4(63 DOWNTO 2);
		buffer4(1)<=parity8;
		buffer4(0)<=parity7;
	--parity_b1<=parity1;--save parity bit cha1
	--parity_b2<=parity2;--chb1
	end if;
	
	--if falling_edge(sclk) then
	--parity_reset_reset<=parity_reset;
	
	--end if;
	
		if rising_edge(sclk) then
			if 	parity_reset='1'  then
										
				parity1<='0';
				parity2<='0';
				parity3<='0';
				parity4<='0';
				parity5<='0';
				parity6<='0';
				parity7<='0';
				parity8<='0';
										
			elsif lrclk='1' then
				if i2s1='1' then
				parity1<=not parity1;
				end if;
				if i2s2='1' then
				parity3<=not parity3;
				end if;
				if i2s3='1' then
				parity5<=not parity5;
				end if;
				if i2s4='1' then
				parity7<=not parity7;
				end if;
				
			elsif lrclk='0' then
				if i2s1='1' then
				parity2<=not parity2;
				end if;
				if i2s2='1' then
				parity4<=not parity4;
				end if;
				if i2s3='1' then
				parity6<=not parity6;
				end if;
				if i2s4='1' then
				parity8<=not parity8;
				end if;
				--if parity_reset_reset='1' then
				--parity_reset<='0';
				--end if;
				
			end if;
		end if;
	
	---generate parity_reset pulse 
			if falling_edge(lrclk) THEN
		 	parity_reset<='1';
			end if;	
		
			if lrclk='1' then
			parity_reset_reset<='0';
			elsif rising_edge(sclk) and parity_reset='1' THEN
		 	parity_reset_reset<='1';
			end if;
			
			if parity_reset_reset='1' then
			parity_reset<='0';
			end if;
			
			end process;
-----------------------------------------
	--------------------------------------------------------------
	
	process (sclk)--shift in I2S and store in inreg's
	BEGIN
		if rising_edge(sclk) then
		in_reg1(63 DOWNTO 1)<=in_reg1(62 DOWNTO 0);
		in_reg1( 0)<=i2s1;
		
		in_reg2(63 DOWNTO 1)<=in_reg2(62 DOWNTO 0);
		in_reg2( 0)<=i2s2;
		
		in_reg3(63 DOWNTO 1)<=in_reg3(62 DOWNTO 0);
		in_reg3( 0)<=i2s3;
		
		in_reg4(63 DOWNTO 1)<=in_reg4(62 DOWNTO 0);
		in_reg4( 0)<=i2s4;
		end if;
	end process;
	
	
----********* Geneate AES template************************		
-------------------------------------------------------------------	
	process (bit_counter(7))-- tcbl, count 192 channel status blocks
	BEGIN
		IF falling_edge(bit_counter(7)) THEN
			if block_counter="10111111" then
				block_counter<="00000000";
				tcb_int<='1';--used in aes template and sets pro mode
			elsif block_counter="10111000"  then--manually setting crc
			block_counter<=block_counter+1;
			tcb_int2<='1';
			elsif block_counter="10111100"  then--manually setting crc
			block_counter<=block_counter+1;
			tcb_int2<='1';
			elsif block_counter="10111011"  then--manually setting crc
			block_counter<=block_counter+1;
			tcb_int2<='1';
			else 
				block_counter<=block_counter+1;
				tcb_int<='0';
				tcb_int2<='0';
			end if;
			end if;
	end process;
	
	
	process (mclk)--bit clocks
	BEGIN
	IF rising_edge(mclk) THEN
			bit_counter_r<=bit_counter_r+1;
			end if;
			
	IF falling_edge(mclk) THEN			
			bit_counter<=bit_counter_r;
	end if;
	end process;

preamble<=(not bit_counter(6) and not bit_counter(5) and not bit_counter(4));

bitx1<= mclk and not bit_counter(0) and not bit_counter(1);
bitx2<= mclk and not bit_counter(0) and  bit_counter(1);
x<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and not bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and  bit_counter(1)and not  bit_counter(0))
										));--this is x
										
y<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  bit_counter(2)and  not bit_counter(1)and not  bit_counter(0))
										));--this is y
										
z<=preamble and (bitx1 or bitx2) and ((
		(not bit_counter(3) and not bit_counter(2)and not bit_counter(1)and not bit_counter(0))			
		or( not bit_counter(3)and  bit_counter(2)and bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  bit_counter(1)and not  bit_counter(0)) or
		(bit_counter(3)and  not bit_counter(2)and  not bit_counter(1)and not  bit_counter(0))
										));--this is z			
										
	--changed polarity of (7) here xyz																							
aes_template<=(x and  not bit_counter(7)and not tcb_int) or (z and  not bit_counter(7)and  tcb_int) or (y and   bit_counter(7))or (not preamble and bitx1);
----------------------------------------------------------------------------------------------------------------
tcb<=tcb_int;--parity1;
test<=bit_counter(7);--load;-- and bit_counter(0);
----- Generate AES pulse trains------------------------------------------------	
aes1_pt<=aes_template or (not preamble and data1 and bitx2);
aes2_pt<=aes_template or (not preamble and data2 and bitx2);
aes3_pt<=aes_template or (not preamble and data3 and bitx2);
aes4_pt<=aes_template or (not preamble and data4 and bitx2);

load<=not(bit_counter(6) or bit_counter(5)or bit_counter(4) or bit_counter(3)or bit_counter(2)or bit_counter(1)or bit_counter(0))and preamble and not bit_counter(7);

	process (bitx1)--transfer data from buffers to outreg's on preamble
	BEGIN
	if rising_edge(bitx1) THEN
		IF load='1' THEN
			out_reg1(58 downto 35)<=buffer1(30 downto 7);
			out_reg1(59)<=v1;
			out_reg1(60)<=u1;
			out_reg1(61)<=c1 or tcb_int or tcb_int2;
			out_reg1(62)<=buffer1(0) xor (c1 or tcb_int or tcb_int2);	--parity
			out_reg1(26 downto 3)<=buffer1(62 downto 39);
			out_reg1(27)<=v1;
			out_reg1(28)<=u1;
			out_reg1(29)<=c1 or tcb_int or tcb_int2;
			out_reg1(30)<=buffer1(1) xor (c1 or tcb_int or tcb_int2);	--parity
----out2		
			

			out_reg2(58 downto 35)<=buffer2(30 downto 7);
			out_reg2(59)<=v1;
			out_reg2(60)<=u1;
			out_reg2(61)<=c1 or tcb_int or tcb_int2;
			out_reg2(62)<=buffer2(0) xor (c1 or tcb_int or tcb_int2);	--parity
			out_reg2(26 downto 3)<=buffer2(62 downto 39);
			out_reg2(27)<=v1;
			out_reg2(28)<=u1;
			out_reg2(29)<=c1 or tcb_int or tcb_int2;
			out_reg2(30)<=buffer2(1) xor (c1 or tcb_int or tcb_int2);	--parity
---	out3		
			out_reg3(58 downto 35)<=buffer3(30 downto 7);
			out_reg3(59)<=v1;
			out_reg3(60)<=u1;
			out_reg3(61)<=c1 or tcb_int or tcb_int2;
			out_reg3(62)<=buffer3(0) xor (c1 or tcb_int or tcb_int2);	--parity
			out_reg3(26 downto 3)<=buffer3(62 downto 39);
			out_reg3(27)<=v1;
			out_reg3(28)<=u1;
			out_reg3(29)<=c1 or tcb_int or tcb_int2;
			out_reg3(30)<=buffer3(1) xor (c1 or tcb_int or tcb_int2);	--parity
--out4			
			out_reg4(58 downto 35)<=buffer4(30 downto 7);
			out_reg4(59)<=v1;
			out_reg4(60)<=u1;
			out_reg4(61)<=c1 or tcb_int or tcb_int2;
			out_reg4(62)<=buffer4(0) xor (c1 or tcb_int or tcb_int2);	--parity
			out_reg4(26 downto 3)<=buffer4(62 downto 39);
			out_reg4(27)<=v1;
			out_reg4(28)<=u1;
			out_reg4(29)<=c1 or tcb_int or tcb_int2;
			out_reg4(30)<=buffer4(1) xor (c1 or tcb_int or tcb_int2);	--parity
		else	
		out_reg1(62 downto 0)<=out_reg1(63 downto 1);
		data1<=out_reg1(0);
		
		out_reg2(62 downto 0)<=out_reg2(63 downto 1);
		data2<=out_reg2(0);
		
		out_reg3(62 downto 0)<=out_reg3(63 downto 1);
		data3<=out_reg3(0);
		
		out_reg4(62 downto 0)<=out_reg4(63 downto 1);
		data4<=out_reg4(0);
		end if;
	end if;
	end process;
--------------- Generate AES Outputs-------------------------	
---toggle pulse trains
	process (aes1_pt)
	BEGIN
	if rising_edge(aes1_pt) THEN
	aes1_pt_t<=not aes1_pt_t;
	end if;
	end process;
	aes1<=aes1_pt_t;
	
	process (aes2_pt)
	BEGIN
	if rising_edge(aes2_pt) THEN
	aes2_pt_t<=not aes2_pt_t;
	end if;
	end process;
	aes2<=aes2_pt_t;
	
	process (aes3_pt)
	BEGIN
	if rising_edge(aes3_pt) THEN
	aes3_pt_t<=not aes3_pt_t;
	end if;
	end process;
	aes3<=aes3_pt_t;
	
	process (aes4_pt)
	BEGIN
	if rising_edge(aes4_pt) THEN
	aes4_pt_t<=not aes4_pt_t;
	end if;
	end process;
	aes4<=aes4_pt_t;
END a;
