LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY tdm_i2sx16 IS
PORT
(
	mclk				: IN	STD_LOGIC;
	tdm_fsynch		: in	STD_LOGIC;
	tdm_data			: in	STD_LOGIC;
	sclk				: out	STD_LOGIC;
	lrclk				: out	STD_LOGIC;
	
	i2s1				: out	STD_LOGIC;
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

	sync				: out	STD_LOGIC
);		
END tdm_i2sx16;

ARCHITECTURE a OF tdm_i2sx16 IS

	SIGNAL tdm_counter		: STD_LOGIC_VECTOR(11 DOWNTO 0);
	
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

	SIGNAL inreg 				: STD_LOGIC_VECTOR(767 DOWNTO 0);
BEGIN

------------------------------------------------------------------

	process (mclk)
	BEGIN
		IF falling_edge(mclk) THEN
	
			IF tdm_fsynch='1' then
				tdm_counter<="000000000000";
				inreg(0)<=tdm_data;
				outreg1(47 DOWNTO 0)<=inreg(767 DOWNTO 720);
				outreg2(47 DOWNTO 0)<=inreg(719 DOWNTO 672);
				outreg3(47 DOWNTO 0)<=inreg(671 DOWNTO 624);
				outreg4(47 DOWNTO 0)<=inreg(623 DOWNTO 576);
				outreg5(47 DOWNTO 0)<=inreg(575 DOWNTO 528);
				outreg6(47 DOWNTO 0)<=inreg(527 DOWNTO 480);
				outreg7(47 DOWNTO 0)<=inreg(479 DOWNTO 432);
				outreg8(47 DOWNTO 0)<=inreg(431 DOWNTO 384);

				outreg9(47 DOWNTO 0)<=inreg(383 DOWNTO 336);
				outreg10(47 DOWNTO 0)<=inreg(335 DOWNTO 288);
				outreg11(47 DOWNTO 0)<=inreg(287 DOWNTO 240);
				outreg12(47 DOWNTO 0)<=inreg(239 DOWNTO 192);
				outreg13(47 DOWNTO 0)<=inreg(191 DOWNTO 144);
				outreg14(47 DOWNTO 0)<=inreg(143 DOWNTO 96);
				outreg15(47 DOWNTO 0)<=inreg(95 DOWNTO 48);
				outreg16(47 DOWNTO 0)<=inreg(47 DOWNTO 0);
			ELSIF tdm_counter<"001011111111" THEN
				tdm_counter<=tdm_counter+1;
				inreg(0)<=tdm_data;
				inreg(767 downto 1)<=inreg(766 downto 0);
			else
				tdm_counter<=tdm_counter+1;
			end if;
	
		
			if (tdm_counter(8 DOWNTO 4)>"00000" and tdm_counter(8 DOWNTO 4)<"11001") then
				if tdm_counter(3 DOWNTO 0)="0000" then
								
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
				
					outreg6(47 DOWNTO 1)<=outreg6(46 DOWNTO 0);
					i2s6<=outreg6(47);	
				
					outreg7(47 DOWNTO 1)<=outreg7(46 DOWNTO 0);
					i2s7<=outreg7(47);	
				
					outreg8(47 DOWNTO 1)<=outreg8(46 DOWNTO 0);
					i2s8<=outreg8(47);	

					outreg9(47 DOWNTO 1)<=outreg9(46 DOWNTO 0);
					i2s9<=outreg9(47);	
					
					outreg10(47 DOWNTO 1)<=outreg10(46 DOWNTO 0);
					i2s10<=outreg10(47);
					
					outreg11(47 DOWNTO 1)<=outreg11(46 DOWNTO 0);
					i2s11<=outreg11(47);
				
					outreg12(47 DOWNTO 1)<=outreg12(46 DOWNTO 0);
					i2s12<=outreg12(47);	
				
					outreg13(47 DOWNTO 1)<=outreg13(46 DOWNTO 0);
					i2s13<=outreg13(47);	
				
					outreg14(47 DOWNTO 1)<=outreg14(46 DOWNTO 0);
					i2s14<=outreg14(47);	
				
					outreg15(47 DOWNTO 1)<=outreg15(46 DOWNTO 0);
					i2s15<=outreg15(47);	
				
					outreg16(47 DOWNTO 1)<=outreg16(46 DOWNTO 0);
					i2s16<=outreg16(47);	
				end if;	
			end if;	
			
			if tdm_counter(8 DOWNTO 4)="11001" then	
				sync<='0';
				i2s1<='0';	
				i2s2<='0';			
				i2s3<='0';				
				i2s4<='0';				
				i2s5<='0';
				i2s6<='0';
				i2s7<='0';
				i2s8<='0';
				i2s9<='0';	
				i2s10<='0';			
				i2s11<='0';				
				i2s12<='0';				
				i2s13<='0';
				i2s14<='0';
				i2s15<='0';
				i2s16<='0';
			end if;	
		end if;	
	end process;
	lrclk<=tdm_counter(9);
	sclk<=tdm_counter(3);	
		
END a;
