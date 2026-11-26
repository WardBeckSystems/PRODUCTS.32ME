-----------------------------------------------------------------------------
-- Desc: Converts audio data from I64 MADI interface module to I2S format  --
--			I64 interface module provides 8 parallel data pins each with 		--
--			8 channels of 32 bit audio + aux.  therefore; mclk = 256 fsync		--
--																									--
--																									--
--  Rev:		Peter Lo July 5, 2012 Created												--
----------------------------------------------------------------------------- 

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY smux1x4_i2sx16 IS
PORT
(

	test_smux1_fsync: out STD_LOGIC;
	
	smux1_mclk		: in	STD_LOGIC;
	smux1_fsync		: in	STD_LOGIC;	-- fsync frequency is at sample rate frequency.  Request a single pulse of mclk width, from low to high.  This single pulse occurs on falling edge of
												-- smux1 FSYNC.  Falling edge of smux1 FSYNC indicates beginning of new/ end of old sample).
	smux1_data1		: in	STD_LOGIC;
	smux1_data2		: in STD_LOGIC;
	smux1_data3		: in STD_LOGIC;
	smux1_data4		: in STD_LOGIC;
	
	i2s_sclk			: out	STD_LOGIC;	-- i2s sclk output
	i2s_lrclk		: out	STD_LOGIC;  -- i2s lrclk output
	
	i2s1				: out	STD_LOGIC;	-- i2s data output
	i2s2				: out	STD_LOGIC;
	i2s3				: out	STD_LOGIC;
	i2s4				: out	STD_LOGIC;
	i2s5				: out	STD_LOGIC;
	i2s6				: out STD_LOGIC;
	i2s7				: out STD_LOGIC;
	i2s8				: out STD_LOGIC;
	
	i2s9				: out	STD_LOGIC;
	i2s10				: out	STD_LOGIC;
	i2s11				: out	STD_LOGIC;
	i2s12				: out	STD_LOGIC;
	i2s13				: out	STD_LOGIC;
	i2s14				: out STD_LOGIC;
	i2s15				: out STD_LOGIC;
	i2s16				: out STD_LOGIC;
	
	tdmcounter_out	: out std_logic_vector (9 downto 0);
	outreg1_out		: out STD_LOGIC_VECTOR(47 DOWNTO 0);
	--inreg1_out		: out std_logic_vector(47 downto 0);
	
	test1out : out std_logic:='0';
	test2out : out std_logic:='0';
	test3out : out std_logic:='0';

	sync				: out	STD_LOGIC
	
	
);		
END smux1x4_i2sx16;

ARCHITECTURE a OF smux1x4_i2sx16 IS

	SIGNAL tdm_counter		: STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	SIGNAL outreg1 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg2 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg3 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg4 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg5 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg6				: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg7				: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg8				: STD_LOGIC_VECTOR(47 DOWNTO 0);
	
	SIGNAL outreg9 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg10 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg11 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg12 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg13 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg14			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg15			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg16			: STD_LOGIC_VECTOR(47 DOWNTO 0);

	SIGNAL inreg1 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg3 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg4 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg5 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg6 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg7 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg8 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	
	SIGNAL i2s1_delay1		: STD_LOGIC;
	
	-- test onwards
	SIGNAL psmux1_fsync		: STD_LOGIC:='0';
	SIGNAL pi2s_lrclk      	: STD_LOGIC:='0';
	SIGNAL i2s_sclk_sig    	:std_logic:='0';
	SIGNAL i2s_lrclk_sig   	: std_logic:='0';
	SIGNAL i2s_lrclk_sig1  	: std_logic:='0';
	SIGNAL i2s_lrclk_sig2  	: std_logic:='0';
	
	SIGNAL i2soutreg1 		: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg1_test	  	: STD_LOGIC_VECTOR(47 DOWNTO 0);
	
	SIGNAL test1 	         : std_logic:='0';
	SIGNAL test2   	      : std_logic:='0';
	SIGNAL test3      	   : std_logic:='0';
	
	
	SIGNAL i2scount 			: std_logic_vector (7 DOWNTO 0);
	SIGNAL i2sdataout_bitcount	:std_logic_vector (6 downto 0);
	
BEGIN

------------------------------------------------------------------

	outreg1_out (47 downto 0) <= outreg1_test (47 downto 0);
	
	-----------------------------------------------------------------
	-- 	Desc: PRocess generates neccessary clocks for i2s output --
	--
	--
	------------------------------------------------------------------
	clockGEn: process (smux1_mclk)
	BEGIN
		if falling_edge (smux1_mclk) then
			i2s_lrclk <= tdm_counter(7);  -- lrclk = mclk / 256
			i2s_lrclk_sig <= tdm_counter(7);
			i2s_sclk <= tdm_counter(1);	 -- i2s sclk = mclk / 4
			i2s_sclk_sig <= tdm_counter(1);
		
		end if;
		
	end process; 
	
	--------------------------------------------------------------------
	--		Desc: process uses generated i2s clocks to send i2s clocks 	--
	--				and data out.	Output buffer is sampled					--
	--				everytime smux1_fsync goes high for 1 mclk pulse		--
	--------------------------------------------------------------------
	i2sDataOut: process (i2s_sclk_sig, smux1_fsync)
	BEGIN
		if falling_edge(i2s_sclk_sig) then
			if (smux1_fsync = '1') then
				-- buffer 24bit audio data only
					outreg1(47 DOWNTO 24)<=inreg1(251 DOWNTO 228);
					outreg1(23 DOWNTO 0) <=inreg1(219 DOWNTO 196);
				
					-- test plo
					outreg1_test(47 downto 24) <= inreg1(251 downto 228);
					outreg1_test(23 downto 0) <= inreg1(219 downto 196);
					--
				
				
					outreg2(47 DOWNTO 24)<=inreg1(187 DOWNTO 164);
					outreg2(23 DOWNTO 0)<=inreg1(155 DOWNTO 132);
				
					outreg3(47 DOWNTO 24)<=inreg1(123 DOWNTO 100);
					outreg3(23 DOWNTO 0)<=inreg1(91 DOWNTO 68);
				
					outreg4(47 DOWNTO 24)<=inreg1(59 DOWNTO 36);
					outreg4(23 DOWNTO 0)<=inreg1(27 DOWNTO 4);
				
				
					outreg5(47 DOWNTO 24)<=inreg2(251 DOWNTO 228);
					outreg5(23 DOWNTO 0) <=inreg2(219 DOWNTO 196);
				
					outreg6(47 DOWNTO 24)<=inreg2(187 DOWNTO 164);
					outreg6(23 DOWNTO 0)<=inreg2(155 DOWNTO 132);
				
					outreg7(47 DOWNTO 24)<=inreg2(123 DOWNTO 100);
					outreg7(23 DOWNTO 0)<=inreg2(91 DOWNTO 68);
				
					outreg8(47 DOWNTO 24)<=inreg2(59 DOWNTO 36);
					outreg8(23 DOWNTO 0)<=inreg2(27 DOWNTO 4);
				
				
					outreg9(47 DOWNTO 24)<=inreg3(251 DOWNTO 228);
					outreg9(23 DOWNTO 0) <=inreg3(219 DOWNTO 196);
				
					outreg10(47 DOWNTO 24)<=inreg3(187 DOWNTO 164);
					outreg10(23DOWNTO 0)<=inreg3(155 DOWNTO 132);
					
					outreg11(47 DOWNTO 24)<=inreg3(123 DOWNTO 100);
					outreg11(23DOWNTO 0)<=inreg3(91 DOWNTO 68);
				
					outreg12(47 DOWNTO 24)<=inreg3(59 DOWNTO 36);
					outreg12(23 DOWNTO 0)<=inreg3(27 DOWNTO 4);
				
				
					outreg13(47 DOWNTO 24)<=inreg4(251 DOWNTO 228);
					outreg13(23 DOWNTO 0) <=inreg4(219 DOWNTO 196);
				
					outreg14(47 DOWNTO 24)<=inreg4(187 DOWNTO 164);
					outreg14(23 DOWNTO 0)<=inreg4(155 DOWNTO 132);
				
					outreg15(47 DOWNTO 24)<=inreg4(123 DOWNTO 100);
					outreg15(23 DOWNTO 0)<=inreg4(91 DOWNTO 68);
				
					outreg16(47 DOWNTO 24)<=inreg4(59 DOWNTO 36);
					outreg16(23 DOWNTO 0)<=inreg4(27 DOWNTO 4);
					
					i2sdataout_bitcount <= i2sdataout_bitcount +1;
	      
			-- reset 64 bit
			elsif (i2sdataout_bitcount (6 downto 0) >= "0111111") then
				i2sdataout_bitcount <= "0000000";
				
			elsif ((i2sdataout_bitcount <= "0010111") or ((i2sdataout_bitcount >= "0100000") and (i2sdataout_bitcount <= "0110111"))) then
				outreg1(47 DOWNTO 1)<=outreg1(46 DOWNTO 0);
				i2s1_delay1<=outreg1(47);
				i2s1<=i2s1_delay1;
				i2sdataout_bitcount <= i2sdataout_bitcount +1;
			
			else
				i2sdataout_bitcount <= i2sdataout_bitcount +1;
			
			end if; --if (i2sdataout_bitcount (6 downto 0) >= "011111") then
			
		end if; -- elsif falling_edge(i2s_sclk_sig) then
		
	end process i2sDataOut;
	
	
	tdmcounter_out (9 downto 0) <= tdm_counter (9 downto 0);
	
	smux1InBuffer: process (smux1_mclk)
	BEGIN
		IF falling_edge(smux1_mclk) THEN
	
			-- Upon falling edge of fsync, sample is complete.  ready to buffer
			IF (smux1_fsync = '1') then

				tdm_counter<="0000000000";
				
				-- sample bit
				inreg1(0)<=smux1_data1;
				inreg2(0)<=smux1_data2;
				inreg3(0)<=smux1_data3;
				inreg4(0)<=smux1_data4;
				
			
			-- buffer inreg1-4 smux data for one sample or 256 mclk pulses  
			ELSIF tdm_counter<"0011111111" THEN
				
				tdm_counter<=tdm_counter+1; -- count clock pulse

				
				inreg1(0)<=smux1_data1;
				inreg1(255 downto 1)<=inreg1(254 downto 0);
				
				inreg2(0)<=smux1_data2;
				inreg2(255 downto 1)<=inreg2(254 downto 0);
				
				inreg3(0)<=smux1_data3;
				inreg3(255 downto 1)<=inreg3(254 downto 0);
				
				inreg4(0)<=smux1_data4;
				inreg4(255 downto 1)<=inreg4(254 downto 0);
				
			
					
			ELSE
				tdm_counter<=tdm_counter+1;
			 
			 
			end if;
			
			-- generate i2s clocks
			
			
			--if (tdm_counter(8 DOWNTO 4)>"00000" and tdm_counter(8 DOWNTO 4)<"11001") then
				--if tdm_counter(3 DOWNTO 0)="0000" then
								
				--	outreg1(47 DOWNTO 1)<=outreg1(46 DOWNTO 0);
					--i2s1<=outreg1(47);	
					
				--	outreg2(47 DOWNTO 1)<=outreg2(46 DOWNTO 0);
				--	i2s2<=outreg2(47);
					
				--	outreg3(47 DOWNTO 1)<=outreg3(46 DOWNTO 0);
					--i2s3<=outreg3(47);
				
				--	outreg4(47 DOWNTO 1)<=outreg4(46 DOWNTO 0);
				--	i2s4<=outreg4(47);	
				
				--	outreg5(47 DOWNTO 1)<=outreg5(46 DOWNTO 0);
				--	i2s5<=outreg5(47);	
				
				--	outreg6(47 DOWNTO 1)<=outreg6(46 DOWNTO 0);
				--	i2s6<=outreg6(47);	
				
				--	outreg7(47 DOWNTO 1)<=outreg7(46 DOWNTO 0);
				--	i2s7<=outreg7(47);	
				
				--	outreg8(47 DOWNTO 1)<=outreg8(46 DOWNTO 0);
				--	i2s8<=outreg8(47);	

				--	outreg9(47 DOWNTO 1)<=outreg9(46 DOWNTO 0);
				--	i2s9<=outreg9(47);	
					
				--	outreg10(47 DOWNTO 1)<=outreg10(46 DOWNTO 0);
				--	i2s10<=outreg10(47);
					
				--	outreg11(47 DOWNTO 1)<=outreg11(46 DOWNTO 0);
				--	i2s11<=outreg11(47);
				
				--	outreg12(47 DOWNTO 1)<=outreg12(46 DOWNTO 0);
				--	i2s12<=outreg12(47);	
				
				--	outreg13(47 DOWNTO 1)<=outreg13(46 DOWNTO 0);
				--	i2s13<=outreg13(47);	
				
				--	outreg14(47 DOWNTO 1)<=outreg14(46 DOWNTO 0);
				--	i2s14<=outreg14(47);	
				
				--	outreg15(47 DOWNTO 1)<=outreg15(46 DOWNTO 0);
				--	i2s15<=outreg15(47);	
				
				--	outreg16(47 DOWNTO 1)<=outreg16(46 DOWNTO 0);
				--	i2s16<=outreg16(47);	
			--	end if;	
			--end if;	
			
	--		if tdm_counter(8 DOWNTO 4)="11001" then	
		--		sync<='0';
		--		i2s1<='0';	
		--		i2s2<='0';			
		--		i2s3<='0';				
		--		i2s4<='0';				
		--		i2s5<='0';
		--		i2s6<='0';
		--		i2s7<='0';
		--		i2s8<='0';
		--		i2s9<='0';	
		--		i2s10<='0';			
		--		i2s11<='0';				
		--		i2s12<='0';				
		--		i2s13<='0';
		--		i2s14<='0';
		--		i2s15<='0';
		--		i2s16<='0';
		--	end if;	
		end if;	
	end process smux1InBuffer;
	       
		
END a;
