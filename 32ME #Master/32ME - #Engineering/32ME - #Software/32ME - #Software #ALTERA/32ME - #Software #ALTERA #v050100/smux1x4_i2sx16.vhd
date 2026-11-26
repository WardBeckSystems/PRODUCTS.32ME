-----------------------------------------------------------------------------
-- Desc: Converts audio data from I64 MADI interface module to I2S format  --
--			I64 interface module provides 8 parallel data pins each with 		--
--			8 channels of 24 bit audio + aux = 32bits.  therefore; mclk = 256 fsync		--
--							
--		audio Serial in -> buffer1
--		
--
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

	test_smux1_fsync			: out STD_LOGIC;
	sw_32_64						: in STD_LOGIC;	-- selector toggles between input channels 1 - 32 (sw_32_64 = 0), or 33 - 64 (sw_32_64 = 1).
	smux_select				: in STD_LOGIC_VECTOR (1 downto 0); -- 00 smux1, 01 smux2, 10 smux4
	
	smux1_mclk					: in	STD_LOGIC;
	smux1_fsyncin_oneshot	: in	STD_LOGIC;	-- fsync frequency is at sample rate frequency.  Request a single pulse of mclk width, from low to high.  This single pulse occurs on falling edge of
															-- smux1 FSYNC.  Falling edge of smux1 FSYNC indicates beginning of new/ end of old sample).
	i2s_fsyncin_oneshot		: in STD_LOGIC;	-- fsync pulse input required to be high for 1 sclk pulse.  synchronized with smux1_fsyncin_oneshot
	
	smux1_data1					: in STD_LOGIC;	-- smux1 data inputs 1-8
	smux1_data2					: in STD_LOGIC;
	smux1_data3					: in STD_LOGIC;
	smux1_data4					: in STD_LOGIC;
	smux1_data5					: in STD_LOGIC;
	smux1_data6					: in STD_LOGIC;
	smux1_data7					: in STD_LOGIC;
	smux1_data8					: in STD_LOGIC;
	
	i2s_sclk						: out	STD_LOGIC;	-- i2s sclk output
	i2s_lrclk					: out	STD_LOGIC;  -- i2s lrclk output
	
	i2s1							: out	STD_LOGIC;	-- i2s data output 1 - 16
	i2s2							: out	STD_LOGIC;
	i2s3							: out	STD_LOGIC;
	i2s4							: out	STD_LOGIC;
	i2s5							: out	STD_LOGIC;
	i2s6							: out STD_LOGIC;
	i2s7							: out STD_LOGIC;
	i2s8							: out STD_LOGIC;
	i2s9							: out	STD_LOGIC;
	i2s10							: out	STD_LOGIC;
	i2s11							: out	STD_LOGIC;
	i2s12							: out	STD_LOGIC;
	i2s13							: out	STD_LOGIC;
	i2s14							: out STD_LOGIC;
	i2s15							: out STD_LOGIC;
	i2s16							: out STD_LOGIC;
	
	-- testing purposes
	outreg1_out					: out STD_LOGIC_VECTOR(47 DOWNTO 0); -- copy of i2s output data buffer
	madiChanActive		   : out STD_LOGIC_VECTOR(15 DOWNTO 0); -- 
	
	error							: out STD_LOGIC
	
);		
END smux1x4_i2sx16;

ARCHITECTURE a OF smux1x4_i2sx16 IS

	SIGNAL tdm_counter		: STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL ptdm_counter		: STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	SIGNAL outreg1 			: STD_LOGIC_VECTOR(47 DOWNTO 0); -- i2s audio output buffers 1 - 16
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

	SIGNAL inreg1 				: STD_LOGIC_VECTOR(255 DOWNTO 0); -- smux1 input buffers 1 -8
	SIGNAL inreg2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg3 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg4 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg1_smux2 				: STD_LOGIC_VECTOR(255 DOWNTO 0); -- smux2 input buffers 1 - 4
	SIGNAL inreg2_smux2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg3_smux2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg4_smux2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL inreg1_smux4 				: STD_LOGIC_VECTOR(255 DOWNTO 0); -- smux4 input buffers 1 -2
	SIGNAL inreg2_smux4 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	
	SIGNAL intermbuff1 				: STD_LOGIC_VECTOR(255 DOWNTO 0); -- intermediate smux1 buffers 1 - 8
	SIGNAL intermbuff2 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff3 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff4 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff5 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff6 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff7 				: STD_LOGIC_VECTOR(255 DOWNTO 0);
	SIGNAL intermbuff8 				: STD_LOGIC_VECTOR(255 DOWNTO 0);		
	
	--SIGNAL madiChanNotActive 				: STD_LOGIC_VECTOR(15 DOWNTO 0);
	
	SIGNAL i2s1_delay1		: STD_LOGIC;	-- i2s audio data output delay
	SIGNAL i2s2_delay1		: STD_LOGIC;
	SIGNAL i2s3_delay1		: STD_LOGIC;
	SIGNAL i2s4_delay1		: STD_LOGIC;
	SIGNAL i2s5_delay1		: STD_LOGIC;
	SIGNAL i2s6_delay1		: STD_LOGIC;
	SIGNAL i2s7_delay1		: STD_LOGIC;
	SIGNAL i2s8_delay1		: STD_LOGIC;
	SIGNAL i2s9_delay1		: STD_LOGIC;
	SIGNAL i2s10_delay1		: STD_LOGIC;
	SIGNAL i2s11_delay1		: STD_LOGIC;
	SIGNAL i2s12_delay1		: STD_LOGIC;
	SIGNAL i2s13_delay1		: STD_LOGIC;
	SIGNAL i2s14_delay1		: STD_LOGIC;
	SIGNAL i2s15_delay1		: STD_LOGIC;
	SIGNAL i2s16_delay1		: STD_LOGIC;
	
	SIGNAL smux1_dataa_psel	: STD_LOGIC; -- smux1_data 1 - 4 post switch selector (1 - 32 or 33 - 64)
	SIGNAL smux1_datab_psel	: STD_LOGIC;
	SIGNAL smux1_datac_psel	: STD_LOGIC;
	SIGNAL smux1_datad_psel	: STD_LOGIC;
	
	SIGNAL smux1_data1_delay1 : STD_LOGIC;	-- Data delay for smux2, smux4
	SIGNAL smux1_data2_delay1 : STD_LOGIC;
	SIGNAL smux1_data3_delay1 : STD_LOGIC;
	SIGNAL smux1_data4_delay1 : STD_LOGIC;
	SIGNAL smux1_data5_delay1 : STD_LOGIC;
	SIGNAL smux1_data6_delay1 : STD_LOGIC;
	SIGNAL smux1_data7_delay1 : STD_LOGIC;
	SIGNAL smux1_data8_delay1 : STD_LOGIC;
	
	
	
	SIGNAL i2s_sclk_sig    	:std_logic:='0';	-- internal i2s_sclk to core
	SIGNAL i2sdataout_bitcount	:std_logic_vector (6 downto 0):= (others =>'0'); -- i2s output data bit count.  used to put 24 bits of audio in correct position amongst the total 32 bit space.
																										 
	-- test onwards
	
	SIGNAL outreg1_test	  	: STD_LOGIC_VECTOR(47 DOWNTO 0); -- testing
	
	
BEGIN


	outreg1_out(47 downto 0) <= outreg1_test(47 downto 0); -- testing purposes
	
	-----------------------------------------------------------------
	-- 	Desc: PRocess generates neccessary clocks for i2s output --
	--
	--
	------------------------------------------------------------------
	clockGen: process (smux1_mclk)
	BEGIN
		if falling_edge (smux1_mclk) then
			i2s_lrclk <= tdm_counter(7);  -- lrclk = mclk / 256
			i2s_sclk <= tdm_counter(1);	 -- i2s sclk = mclk / 4
			i2s_sclk_sig <= tdm_counter(1);
			
		
		end if;
		
	end process clockGen; 
	
	--------------------------------------------------------------------
	--		Desc: process uses generated i2s clocks to send i2s clocks 	--
	--				and data out.	Output buffer is sampled					--
	--				everytime smux1_fsync goes high for 1 mclk pulse		--
	--------------------------------------------------------------------
	i2sDataOut: process (i2s_sclk_sig)
	BEGIN
		if falling_edge(i2s_sclk_sig) then 
		
			if (i2s_fsyncin_oneshot = '1') then
			-- buffer 24bit audio data only
				outreg1(47 DOWNTO 24)<=intermbuff1(255 DOWNTO 232);
				outreg1(23 DOWNTO 0) <=intermbuff1(223 DOWNTO 200);
				madiChanActive(0) <= intermbuff1(230) or intermbuff1(198);  -- set madi channel active flag for audio pair 1
				
				-- test plo
				outreg1_test(47 downto 24) <= intermbuff1(255 downto 232);
				outreg1_test(23 downto 0) <= intermbuff1(223 downto 200);
				--
				
				
				outreg2(47 DOWNTO 24)<=intermbuff1(191 DOWNTO 168);
				outreg2(23 DOWNTO 0)<=intermbuff1(159 DOWNTO 136);
				madiChanActive(1) <= intermbuff1(166) or intermbuff1(134);
				
				outreg3(47 DOWNTO 24)<=intermbuff1(127 DOWNTO 104);
				outreg3(23 DOWNTO 0)<=intermbuff1(95 DOWNTO 72);
				madiChanActive(2) <= intermbuff1(102) or intermbuff1(70);
				
				outreg4(47 DOWNTO 24)<=intermbuff1(63 DOWNTO 40);
				outreg4(23 DOWNTO 0)<=intermbuff1(31 DOWNTO 8);
				madiChanActive(3) <= intermbuff1(38) or intermbuff1(6);
				
				outreg5(47 DOWNTO 24)<=intermbuff2(255 DOWNTO 232);
				outreg5(23 DOWNTO 0) <=intermbuff2(223 DOWNTO 200);
				madiChanActive(4) <= intermbuff2(230) or intermbuff2(198);
				
				outreg6(47 DOWNTO 24)<=intermbuff2(191 DOWNTO 168);
				outreg6(23 DOWNTO 0)<=intermbuff2(159 DOWNTO 136);
				madiChanActive(5) <= intermbuff2(166) or intermbuff2(134);
				
				outreg7(47 DOWNTO 24)<=intermbuff2(127 DOWNTO 104);
				outreg7(23 DOWNTO 0)<=intermbuff2(95 DOWNTO 72);
				madiChanActive(6) <= intermbuff2(102) or intermbuff2(70);
				
				outreg8(47 DOWNTO 24)<=intermbuff2(63 DOWNTO 40);
				outreg8(23 DOWNTO 0)<=intermbuff2(31 DOWNTO 8);
				madiChanActive(7) <= intermbuff2(38) or intermbuff2(6);
				
				outreg9(47 DOWNTO 24)<=intermbuff3(255 DOWNTO 232);
				outreg9(23 DOWNTO 0) <=intermbuff3(223 DOWNTO 200);
				madiChanActive(8) <= intermbuff3(230) or intermbuff3(198);
				
				outreg10(47 DOWNTO 24)<=intermbuff3(191 DOWNTO 168);
				outreg10(23DOWNTO 0)<=intermbuff3(159 DOWNTO 136);
				madiChanActive(9) <= intermbuff3(166) or intermbuff3(134);
				
				outreg11(47 DOWNTO 24)<=intermbuff3(127 DOWNTO 104);
				outreg11(23DOWNTO 0)<=intermbuff3(95 DOWNTO 72);
				madiChanActive(10) <= intermbuff3(102) or intermbuff3(70);
				
				outreg12(47 DOWNTO 24)<=intermbuff3(63 DOWNTO 40);
				outreg12(23 DOWNTO 0)<=intermbuff3(31 DOWNTO 8);
				madiChanActive(11) <= intermbuff3(38) or intermbuff3(6);
				
				outreg13(47 DOWNTO 24)<=intermbuff4(255 DOWNTO 232);
				outreg13(23 DOWNTO 0) <=intermbuff4(223 DOWNTO 200);
				madiChanActive(12) <= intermbuff4(230) or intermbuff4(198);
				
				outreg14(47 DOWNTO 24)<=intermbuff4(191 DOWNTO 168);
				outreg14(23 DOWNTO 0)<=intermbuff4(159 DOWNTO 136);
				madiChanActive(13) <= intermbuff4(166) or intermbuff4(134);
				
				outreg15(47 DOWNTO 24)<=intermbuff4(127 DOWNTO 104);
				outreg15(23 DOWNTO 0)<=intermbuff4(95 DOWNTO 72);
				madiChanActive(14) <= intermbuff4(102) or intermbuff4(70);
				
				outreg16(47 DOWNTO 24)<=intermbuff4(63 DOWNTO 40);
				outreg16(23 DOWNTO 0)<=intermbuff4(31 DOWNTO 8);
				madiChanActive(15) <= intermbuff4(38) or intermbuff4(6);
				
				i2sdataout_bitcount <="0000000";
				i2s1<= '0';
		
		
			-- only output i2s data on first 24bits of 32 bit packet.
			elsif (((i2sdataout_bitcount >= "000000") and (i2sdataout_bitcount <= "0010111")) or ((i2sdataout_bitcount >= "0100000") and (i2sdataout_bitcount <= "0110111"))) then
				
				outreg1(47 DOWNTO 1)<=outreg1(46 DOWNTO 0);
				i2s1<=outreg1(47);		
				outreg2(47 downto 1) <= outreg2 (46 downto 0);
				i2s2 <= outreg2(47);
				outreg3(47 downto 1) <= outreg3 (46 downto 0);
				i2s3 <= outreg3(47);
				outreg4(47 downto 1) <= outreg4 (46 downto 0);
				i2s4 <= outreg4(47);
				outreg5(47 downto 1) <= outreg5 (46 downto 0);
				i2s5 <= outreg5(47);
				outreg6(47 downto 1) <= outreg6 (46 downto 0);
				i2s6 <= outreg6(47);
				outreg7(47 downto 1) <= outreg7 (46 downto 0);
				i2s7 <= outreg7(47);
				outreg8(47 downto 1) <= outreg8 (46 downto 0);
				i2s8 <= outreg8(47);
				outreg9(47 downto 1) <= outreg9 (46 downto 0);
				i2s9 <= outreg9(47);
				outreg10(47 downto 1) <= outreg10 (46 downto 0);
				i2s10 <= outreg10(47);
				outreg11(47 downto 1) <= outreg11 (46 downto 0);
				i2s11 <= outreg11(47);
				outreg12(47 downto 1) <= outreg12 (46 downto 0);
				i2s12 <= outreg12(47);
				outreg13(47 downto 1) <= outreg13 (46 downto 0);
				i2s13 <= outreg13(47);
				outreg14(47 downto 1) <= outreg14 (46 downto 0);
				i2s14 <= outreg14(47);
				outreg15(47 downto 1) <= outreg15 (46 downto 0);
				i2s15 <= outreg15(47);
				outreg16(47 downto 1) <= outreg16 (46 downto 0);
				i2s16 <= outreg16(47);
				
				
				i2sdataout_bitcount <= i2sdataout_bitcount +1;
				
			-- non audio data bit locations here.  between bit 24 - 31.
			else
				i2sdataout_bitcount <= i2sdataout_bitcount +1;
				i2s1 <= '0';
				
			end if; --if (i2sdataout_bitcount (6 downto 0) >= "011111") then
			
		end if; -- if falling_edge(i2s_sclk_sig) then
		
	end process i2sDataOut;
	
	-------------------------------------------------------------------
	--		Desc: move data to intermediate buffer upon fsync pulse. 	--
	--				Data stored here to accomodate sampling on sclk pulse --
	--																						--
	--------------------------------------------------------------------
	-- move data to intermediate buffer ingreg -> intermbuff on fsync pulse
	intermediateBuffer: process (smux1_mclk)
	begin
		if falling_edge (smux1_mclk) then
			if (smux1_fsyncin_oneshot = '1') then
			
				-- smux1
				if (smux_select = "00") then
					intermbuff1(255 DOWNTO 0)<=inreg1(255 DOWNTO 0);
					intermbuff2(255 DOWNTO 0)<=inreg2(255 DOWNTO 0);
					intermbuff3(255 DOWNTO 0)<=inreg3(255 DOWNTO 0);
					intermbuff4(255 DOWNTO 0)<=inreg4(255 DOWNTO 0);
				
				-- smux2
				elsif (smux_select = "01") then
					intermbuff1(255 DOWNTO 0)<=inreg1_smux2(255 DOWNTO 0);
					intermbuff2(255 DOWNTO 0)<=inreg2_smux2(255 DOWNTO 0);
					intermbuff3(255 DOWNTO 0)<=inreg3_smux2(255 DOWNTO 0);
					intermbuff4(255 DOWNTO 0)<=inreg4_smux2(255 DOWNTO 0);
				
				--smux 4
				else 
					intermbuff1(255 DOWNTO 0)<=inreg1_smux4(255 DOWNTO 0);
					intermbuff2(255 DOWNTO 0)<=inreg2_smux4(255 DOWNTO 0);
					intermbuff3(255 DOWNTO 0) <= X"0000000000000000000000000000000000000000000000000000000000000000";
					intermbuff4(255 DOWNTO 0) <= X"0000000000000000000000000000000000000000000000000000000000000000";
					
					
				end if;	
			end if;
		end if;
	end process intermediateBuffer;
	
	
	--------------------------------------------------------------------
	--		Desc: Buffers smux1 data into a buffer inreg1 - 8 				--
	--																						--
	--																						--
	--------------------------------------------------------------------
	
	-- input switching between channels 0-32 or 33 - 64
	smux1_dataa_psel <= ((smux1_data1 and (not sw_32_64)) or (smux1_data5 and sw_32_64));
	smux1_datab_psel <= ((smux1_data2 and (not sw_32_64)) or (smux1_data6 and sw_32_64));
	smux1_datac_psel <= ((smux1_data3 and (not sw_32_64)) or (smux1_data7 and sw_32_64));
	smux1_datad_psel <= ((smux1_data4 and (not sw_32_64)) or (smux1_data8 and sw_32_64));
	
	smux1InBuffer: process (smux1_mclk)
	BEGIN
		IF falling_edge(smux1_mclk) THEN
	
			-- Upon falling edge of fsync, sample is complete.  ready to buffer
			IF (smux1_fsyncin_oneshot = '1') then

				tdm_counter<="0000000000";
				
				-- sample bit
				inreg1(0)<=smux1_dataa_psel;
				inreg2(0)<=smux1_datab_psel;
				inreg3(0)<=smux1_datac_psel;
				inreg4(0)<=smux1_datad_psel;
				
			
			-- buffer inreg1-4 smux data for one sample or 256 mclk pulses  
			ELSIF tdm_counter<="0011111111" THEN
				
				tdm_counter<=tdm_counter+1; -- count clock pulse
				
				inreg1(0)<=smux1_dataa_psel;
				inreg1(255 downto 1)<=inreg1(254 downto 0);
				
				inreg2(0)<=smux1_datab_psel;
				inreg2(255 downto 1)<=inreg2(254 downto 0);
				
				inreg3(0)<=smux1_datac_psel;
				inreg3(255 downto 1)<=inreg3(254 downto 0);
				
				inreg4(0)<=smux1_datad_psel;
				inreg4(255 downto 1)<=inreg4(254 downto 0);
				
			
					
			ELSE
				tdm_counter<=tdm_counter+1;
			 
			end if;
		end if;	
	end process smux1InBuffer;
	
	-----------------------------------------------------------------------
	--	Desc: Delays data by one mclk cycle											--
	--																							--
	-----------------------------------------------------------------------
	smuxDataDelay: process (smux1_mclk)
	BEGIN
		if falling_edge(smux1_mclk) then
			smux1_data1_delay1 <= smux1_data1;
			smux1_data2_delay1 <= smux1_data2;
			smux1_data3_delay1 <= smux1_data3;
			smux1_data4_delay1 <= smux1_data4;
			smux1_data5_delay1 <= smux1_data5;
			smux1_data6_delay1 <= smux1_data6;
			smux1_data7_delay1 <= smux1_data7;
			smux1_data8_delay1 <= smux1_data8;
		end if;
		
	end process smuxDataDelay;
	
	-----------------------------------------------------------------------------
	-- Desc: Smux4 input buffering															--
	--
	-----------------------------------------------------------------------------
	smux4InBuffer: process (smux1_mclk)
	BEGIN
		IF falling_edge(smux1_mclk) THEN
			
			-- Upon falling edge of fsync, sample is complete.  ready to buffer
			IF (smux1_fsyncin_oneshot = '1') then
				
				-- sample bit
				inreg1_smux4(192)<=smux1_data1_delay1;
				inreg1_smux4(128) <= smux1_data2_delay1;
				
				inreg1_smux4(64)<=smux1_data3_delay1;
				inreg1_smux4(0) <= smux1_data4_delay1;
				
				inreg2_smux4(192)<=smux1_data5_delay1;
				inreg2_smux4(128) <= smux1_data6_delay1;
				
				inreg2_smux4(64)<=smux1_data7_delay1;
				inreg2_smux4(0) <= smux1_data8_delay1;
				
			
			-- buffer inreg1-4 smux data for one sample or 256 mclk pulses  
			ELSIF tdm_counter<="0011111111" THEN
								
				if ((tdm_counter >= X"000" and tdm_counter <= X"01f") or (tdm_counter >=X"080" and tdm_counter <=X"09F")) then
					inreg1_smux4(192)<=smux1_data1_delay1;
					inreg1_smux4(255 downto 193)<=inreg1_smux4(254 downto 192);
					inreg1_smux4(128)<=smux1_data2_delay1;
					inreg1_smux4(191 downto 129)<=inreg1_smux4(190 downto 128);
					
					inreg1_smux4(64)<=smux1_data3_delay1;
					inreg1_smux4(127 downto 65)<=inreg1_smux4(126 downto 64);
					inreg1_smux4(0)<=smux1_data4_delay1;
					inreg1_smux4(63 downto 1)<=inreg1_smux4(62 downto 0);
					
					inreg2_smux4(192)<=smux1_data5_delay1;
					inreg2_smux4(255 downto 193)<=inreg2_smux4(254 downto 192);
					inreg2_smux4(128)<=smux1_data6_delay1;
					inreg2_smux4(191 downto 129)<=inreg2_smux4(190 downto 128);
					
					inreg2_smux4(64)<=smux1_data7_delay1;
					inreg2_smux4(127 downto 65)<=inreg2_smux4(126 downto 64);
					inreg2_smux4(0)<=smux1_data8_delay1;
					inreg2_smux4(63 downto 1)<=inreg2_smux4(62 downto 0);
				
				end if;			 
			end if;
		end if;	
	end process smux4InBuffer;
	
	
	smux2InBuffer: process (smux1_mclk)
	BEGIN
		IF falling_edge(smux1_mclk) THEN
			
			-- Upon falling edge of fsync, sample is complete.  ready to buffer
			IF (smux1_fsyncin_oneshot = '1') then
				
				-- sample bit
				inreg1_smux2(0)<=smux1_data2_delay1;
				inreg1_smux2(128) <= smux1_data1_delay1;
				
				inreg2_smux2(0)<=smux1_data4_delay1;
				inreg2_smux2(128) <= smux1_data3_delay1;
				
				inreg3_smux2(0)<=smux1_data6_delay1;
				inreg3_smux2(128) <= smux1_data5_delay1;
				
				inreg4_smux2(0)<=smux1_data8_delay1;
				inreg4_smux2(128) <= smux1_data7_delay1;
				
			
			-- buffer inreg1-4 smux data for one sample or 256 mclk pulses  
			ELSIF tdm_counter<="0011111111" THEN
				
				if (tdm_counter(5) = '0') then
					inreg1_smux2(128)<=smux1_data1_delay1;
					inreg1_smux2(255 downto 129)<=inreg1_smux2(254 downto 128);
					inreg1_smux2(0)<=smux1_data2_delay1;
					inreg1_smux2(127 downto 1)<=inreg1_smux2(126 downto 0);
					
					inreg2_smux2(128)<=smux1_data3_delay1;
					inreg2_smux2(255 downto 129)<=inreg2_smux2(254 downto 128);
					inreg2_smux2(0)<=smux1_data4_delay1;
					inreg2_smux2(127 downto 1)<=inreg2_smux2(126 downto 0);
					
					inreg3_smux2(128)<=smux1_data5_delay1;
					inreg3_smux2(255 downto 129)<=inreg3_smux2(254 downto 128);
					inreg3_smux2(0)<=smux1_data6_delay1;
					inreg3_smux2(127 downto 1)<=inreg3_smux2(126 downto 0);
					
					inreg4_smux2(128)<=smux1_data7_delay1;
					inreg4_smux2(255 downto 129)<=inreg4_smux2(254 downto 128);
					inreg4_smux2(0)<=smux1_data8_delay1;
					inreg4_smux2(127 downto 1)<=inreg4_smux2(126 downto 0);
				
					
				
				end if;	 
			end if;
		end if;	
	end process smux2InBuffer;
	       
		
END a;
