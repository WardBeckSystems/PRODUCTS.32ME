LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY tdm_i2sx5 IS
		PORT(
		mclk				: IN	STD_LOGIC;
		tdm_fsynch			: in	STD_LOGIC;
		tdm_data			: in	STD_LOGIC;
		sclk				: out	STD_LOGIC;
		lrclk				: out	STD_LOGIC;
		i2s1				: out	STD_LOGIC;
		i2s2				: out	STD_LOGIC;
		i2s3				: out	STD_LOGIC;
		i2s4				: out	STD_LOGIC;
		i2s5				: out	STD_LOGIC;
		sync				: out	STD_LOGIC);
		
END tdm_i2sx5;

ARCHITECTURE a OF tdm_i2sx5 IS

	SIGNAL tdm_counter		: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL sclk_counter		: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL outreg1 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg2 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg3 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg4 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL outreg5 			: STD_LOGIC_VECTOR(47 DOWNTO 0);
	SIGNAL inreg 			: STD_LOGIC_VECTOR(239 DOWNTO 0);
	--SIGNAL	clk1			:STD_LOGIC;--internal sclk
	--SIGNAL	reset2			:STD_LOGIC;

BEGIN

------------------------------------------------------------------

	process (mclk)
	BEGIN
		IF rising_edge(mclk) THEN
	
			IF tdm_fsynch='1' then
			tdm_counter<="00000000";
			--sclk_counter<="00000000";
			inreg(0)<=tdm_data;
			outreg1(47 DOWNTO 0)<=inreg(239 DOWNTO 192);
			outreg2(47 DOWNTO 0)<=inreg(191 DOWNTO 144);
			outreg3(47 DOWNTO 0)<=inreg(143 DOWNTO 96);
			outreg4(47 DOWNTO 0)<=inreg(95 DOWNTO 48);
			outreg5(47 DOWNTO 0)<=inreg(47 DOWNTO 0);
			
			ELSIF tdm_counter<"11101111" THEN
			tdm_counter<=tdm_counter+1;
			inreg(0)<=tdm_data;
			inreg(239 downto 1)<=inreg(238 downto 0);
			else
			tdm_counter<=tdm_counter+1;
			end if;
	
		
		if (tdm_counter(6 DOWNTO 2)>"00000" and tdm_counter(6 DOWNTO 2)<"11001") or (tdm_counter(7 DOWNTO 2)>"100000" and tdm_counter(7 DOWNTO 2)<"111001")then	
			--sync<='1';
				if tdm_counter(1 DOWNTO 0)="00" then
								
				outreg1(47 DOWNTO 1)<=outreg1(46 DOWNTO 0);
				i2s1<=outreg1(47);	
					
				outreg2(47 DOWNTO 1)<=outreg2(46 DOWNTO 0);
				i2s2<=outreg2(47);
					
				outreg3(47 DOWNTO 1)<=outreg3(46 DOWNTO 0);
				i2s3<=outreg3(47);
				
				outreg4(47 DOWNTO 1)<=outreg4(46 DOWNTO 0);
				i2s4<=outreg4(47);	
				
				outreg5(47 DOWNTO 1)<=outreg5(46 DOWNTO 0);
				i2s5<=outreg5(47);	
				end if;	
			end if;	
			
			if tdm_counter(6 DOWNTO 2)="11001" then	
					sync<='0';
					i2s1<='0';	
					i2s2<='0';			
					i2s3<='0';				
					i2s4<='0';				
					i2s5<='0';	
			end if;	
		end if;	
		end process;
	lrclk<=tdm_counter(7);
	sclk<=tdm_counter(1);	
		
END a;
