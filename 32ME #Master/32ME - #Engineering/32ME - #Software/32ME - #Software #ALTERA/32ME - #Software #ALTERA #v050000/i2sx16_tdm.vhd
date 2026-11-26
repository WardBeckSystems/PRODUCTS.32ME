LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2sx16_tdm IS 
	PORT
	(	
		sclk				: IN	STD_LOGIC;
		lrclk				: IN	STD_LOGIC;
		mclk				: IN	STD_LOGIC;
	
		i2s1				: IN	STD_LOGIC;
		i2s2				: IN	STD_LOGIC;
		i2s3				: IN	STD_LOGIC;
		i2s4				: IN	STD_LOGIC;
		i2s5				: IN	STD_LOGIC;
		i2s6				: IN 	STD_LOGIC;
		i2s7				: IN	STD_LOGIC;
		i2s8				: IN  STD_LOGIC;
		i2s9				: IN	STD_LOGIC;
		i2s10				: IN	STD_LOGIC;
		i2s11				: IN	STD_LOGIC;
		i2s12				: IN	STD_LOGIC;
		i2s13				: IN	STD_LOGIC;
		i2s14				: IN 	STD_LOGIC;
		i2s15				: IN	STD_LOGIC;
		i2s16				: IN  STD_LOGIC;
		
		tdm_fsynch		: out	STD_LOGIC;
		tdm_data			: out	STD_LOGIC;
		sync				: out	STD_LOGIC
	);
END i2sx16_tdm;

ARCHITECTURE a OF i2sx16_tdm IS
	SIGNAL counter 		: STD_LOGIC_VECTOR(4 DOWNTO 0);

	SIGNAL inreg1 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg2 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg3 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg4 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg5 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg6			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg7			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg8			: STD_LOGIC_VECTOR(47 DOWNTO 0);

	SIGNAL inreg9 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg10			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg11			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg12			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg13			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg14			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg15			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg16			: STD_LOGIC_VECTOR(47 DOWNTO 0);

	SIGNAL outreg 			: STD_LOGIC_VECTOR(767 DOWNTO 0);
	signal shiftin_en		: STD_LOGIC;

	SIGNAL	reset1		:STD_LOGIC;
	SIGNAL	reset2		:STD_LOGIC;
	SIGNAL	reset3		:STD_LOGIC;
	SIGNAL	reset4		:STD_LOGIC;
	SIGNAL	reset5		:STD_LOGIC;

BEGIN

------------------------------------------------------------------
--use reset signals to creat counter reset and tdm fsynch generation
	process (lrclk,sclk)
	BEGIN
				
		IF rising_edge(lrclk) THEN
			reset1<='1';
		end if;
		IF falling_edge(lrclk) THEN
			reset2<='1';
		end if;
		IF rising_edge(sclk) THEN
			reset3<=(reset1 or reset2);--counter reset pulses
		end if;
		
		if reset3='1' then
			reset1<='0';
			reset2<='0';
		end if;
	end process;
	
	
	process (reset3,mclk)
	BEGIN
		IF rising_edge(reset3) THEN
			reset4<='1';
		end if;
		
		IF falling_edge(mclk) THEN
			reset5<=reset4;
		end if;
	
		if reset5='1' then
			reset4<='0';
		end if;

	end process;
------------------------------------------------------------------			
	
------------------------------------------------------------------		
--create write pulse 24 bit wide for i2s shift in enable 
	process (sclk)
	BEGIN
		if reset1='1' or reset2='1' then
			counter<="00000";
		elsif falling_edge(sclk) then
			counter<=counter+1;
		end if;
		
		if counter="00000" then
			shiftin_en<='0';
		elsif counter<"11001" then
			shiftin_en<='1';

		elsif counter>"11000" then
			shiftin_en<='0';
		end if;
	end process;
	------------------------------------------------------------------
	
	
	------------------------------------------------------------------
	process (sclk)--shift in I2S and store in inreg's
	BEGIN
		if shiftin_en='1' and rising_edge(sclk) then
			inreg1(47 DOWNTO 1)<=inreg1(46 DOWNTO 0);
			inreg1( 0)<=i2s1;
		
			inreg2(47 DOWNTO 1)<=inreg2(46 DOWNTO 0);
			inreg2( 0)<=i2s2;
		
			inreg3(47 DOWNTO 1)<=inreg3(46 DOWNTO 0);
			inreg3( 0)<=i2s3;
		
			inreg4(47 DOWNTO 1)<=inreg4(46 DOWNTO 0);
			inreg4( 0)<=i2s4;
		
			inreg5(47 DOWNTO 1)<=inreg5(46 DOWNTO 0);
			inreg5( 0)<=i2s5;
		
			inreg6(47 DOWNTO 1)<=inreg6(46 DOWNTO 0);
			inreg6( 0)<=i2s6;
		
			inreg7(47 DOWNTO 1)<=inreg7(46 DOWNTO 0);
			inreg7( 0)<=i2s7;
		
			inreg8(47 DOWNTO 1)<=inreg8(46 DOWNTO 0);
			inreg8( 0)<=i2s8;

			inreg9(47 DOWNTO 1)<=inreg9(46 DOWNTO 0);
			inreg9( 0)<=i2s9;
		
			inreg10(47 DOWNTO 1)<=inreg10(46 DOWNTO 0);
			inreg10( 0)<=i2s10;
		
			inreg11(47 DOWNTO 1)<=inreg11(46 DOWNTO 0);
			inreg11( 0)<=i2s11;
		
			inreg12(47 DOWNTO 1)<=inreg12(46 DOWNTO 0);
			inreg12( 0)<=i2s12;
		
			inreg13(47 DOWNTO 1)<=inreg13(46 DOWNTO 0);
			inreg13( 0)<=i2s13;
		
			inreg14(47 DOWNTO 1)<=inreg14(46 DOWNTO 0);
			inreg14( 0)<=i2s14;
		
			inreg15(47 DOWNTO 1)<=inreg15(46 DOWNTO 0);
			inreg15( 0)<=i2s15;
		
			inreg16(47 DOWNTO 1)<=inreg16(46 DOWNTO 0);
			inreg16( 0)<=i2s16;
		end if;
	end process;
	------------------------------------------------------------------
	-----------------------------------------------------------
	tdm_fsynch<=reset5 and not lrclk;--reset6;	
	process (mclk)--latch tdm data and shift out
	BEGIN
		if (reset4='1' and lrclk='0') then
			outreg(767 DOWNTO 720)<=inreg1(47 DOWNTO 0);
			outreg(719 DOWNTO 672)<=inreg2(47 DOWNTO 0);
			outreg(671 DOWNTO 624)<=inreg3(47 DOWNTO 0);
			outreg(623 DOWNTO 576)<=inreg4(47 DOWNTO 0);
			outreg(575 DOWNTO 528)<=inreg5(47 DOWNTO 0);
			outreg(527 DOWNTO 480)<=inreg6(47 DOWNTO 0);
			outreg(479 DOWNTO 432)<=inreg7(47 DOWNTO 0);
			outreg(431 DOWNTO 384)<=inreg8(47 DOWNTO 0);

			outreg(383 DOWNTO 336)<=inreg9(47 DOWNTO 0);
			outreg(335 DOWNTO 288)<=inreg10(47 DOWNTO 0);
			outreg(287 DOWNTO 240)<=inreg11(47 DOWNTO 0);
			outreg(239 DOWNTO 192)<=inreg12(47 DOWNTO 0);
			outreg(191 DOWNTO 144)<=inreg13(47 DOWNTO 0);
			outreg(143 DOWNTO 96)<=inreg14(47 DOWNTO 0);
			outreg(95 DOWNTO 48)<=inreg15(47 DOWNTO 0);
			outreg(47 DOWNTO 0)<=inreg16(47 DOWNTO 0);
		elsif falling_edge(mclk) then
			outreg(767 DOWNTO 1)<=outreg(766 DOWNTO 0);
		end if;
		tdm_data <= outreg(767);
	end process;
		----------------------------------------------------------------
	sync <=reset4;--sync used as test probe 
END a;
