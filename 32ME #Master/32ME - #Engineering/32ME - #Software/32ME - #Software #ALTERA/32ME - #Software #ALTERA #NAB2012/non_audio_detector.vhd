LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--detect IEC61934/smpte337m compressed audio synch
--0x0000/0x0000/0x0000/0x0000/0xf872/0x4e1f
ENTITY non_audio_detector IS
	
	PORT
	(
		LRCLK, SCLK,I2S_1,I2S_2		: IN	STD_LOGIC;
		PA1							: OUT	STD_LOGIC_VECTOR(7 DOWNTO 0);
		PA2							: OUT	STD_LOGIC_VECTOR(7 DOWNTO 0)
		
	);
END non_audio_detector;


ARCHITECTURE a OF non_audio_detector IS
	SIGNAL x1,x2,x3,x4,x5,x6,x7,x8,x9,x10 : STD_LOGIC_VECTOR(23 DOWNTO 0);
	SIGNAL x21,x22,x23,x24,x25,x26,x27,x28,x29,x210 : STD_LOGIC_VECTOR(23 DOWNTO 0);
	SIGNAL shift_in_1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL count1 : STD_LOGIC_VECTOR(14 DOWNTO 0);
	SIGNAL count2 : STD_LOGIC_VECTOR(14 DOWNTO 0);
	--SIGNAL cd : STD_LOGIC_VECTOR;--compressed data
	SIGNAL detect1 : STD_LOGIC;--compressed data flag
	SIGNAL detect2 : STD_LOGIC;--compressed data
	
	SIGNAL detect1_r : STD_LOGIC;--compressed data flag reset
	SIGNAL detect2_r : STD_LOGIC;--compressed data
	constant count	:STD_LOGIC_VECTOR(14 DOWNTO 0):="111111111111111";
	
BEGIN
PROCESS (LRCLK, SCLK)
BEGIN
	
	if rising_edge(sclk) then
		shift_in_1(0)<=I2S_1;
		shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
		shift_in_2(0)<=I2S_2;
		shift_in_2(63 downto 1)<=shift_in_2(62 downto 0);
	end if;
	
	if falling_edge(LRCLK) then
	
		x9<=shift_in_1(62 downto 39);
		x10<=shift_in_1(30 downto 7);
		x7<=x9;
		x8<=x10;
		x5<=x7;
		x6<=x8;
		x3<=x5;
		x4<=x6;
		x1<=x3;
		x2<=x4;
		
		x29<=shift_in_2(62 downto 39);
		x210<=shift_in_2(30 downto 7);
		x27<=x29;
		x28<=x210;
		x25<=x27;
		x26<=x28;
		x23<=x25;
		x24<=x26;
		x21<=x23;
		x22<=x24;
	end if;
	
	END PROCESS ;
	
	
	PROCESS (LRCLK)
	BEGIN
	if rising_edge(LRCLK) then
	-----------------------
		if(x1 = X"000000" and x2 = X"000000" and x3 = X"000000" and x4 = X"000000" ) then
				if  ((x5 = X"f87200" and x6 = X"4e1f00") 
				or (x5 = X"6f8720" and x6 = X"54e1f0") 
				or (x5 = X"96f872" and x6 = X"a54e1f")) then
				pa1(6 downto 0)<=x7(14 downto 8);
				detect1<='1';
				end if;
		end if;
	--------------------------	
		if(x2 = X"000000" and x3 = X"000000" and x4 = X"000000" and x5 = X"000000" ) then
				if  ((x6 = X"f87200" and x7 = X"4e1f00") 
					or (x6 = X"6f8720" and x7 = X"54e1f0") 
					or (x6 = X"96f872" and x7 = X"a54e1f")) then
					pa1(6 downto 0)<=x8(14 downto 8);
					
					detect1<='1';
				end if;
		end if;
	-------------------------------	
	
		if(x21 = X"000000" and x22 = X"000000" and x23 = X"000000" and x24 = X"000000" ) then
				if  ((x25 = X"f87200" and x26 = X"4e1f00") 
					or (x25 = X"6f8720" and x26 = X"54e1f0") 
					or (x25 = X"96f872" and x26 = X"a54e1f")) then
					pa2(6 downto 0)<=x27(14 downto 8);
					
					detect2<='1';
				end if;
		end if;
	-------------------------------------	
			if(x22 = X"000000" and x23 = X"000000" and x24 = X"000000" and x25 = X"000000" ) then
					if  ((x26 = X"f87200" and x27 = X"4e1f00") 
						or (x26 = X"6f8720" and x27 = X"54e1f0") 
						or (x26 = X"96f872" and x27 = X"a54e1f")) then
						pa2(6 downto 0)<=x28(14 downto 8);
						
						detect2<='1';
					end if;
			end if;
	end if;
	
		
			
			
			if falling_edge(LRCLK) then
				if (detect1='1') then
				count1<=count;
				detect1_r<='1';
				elsif (count1="000000000000000") then
				pa1(6 downto 0)<="0000000";
				else 
				count1 <= count1-1;
				end if;
				
				if (detect2='1') then
				count2<=count;
				detect2_r<='1';
				pa2(7)<='1';
				elsif (count2="000000000000000") then
				pa2(6 downto 0)<="0000000";
				pa2(7)<='0';
				else 
				count2 <= count2-1;
				end if;
			end if;	
			
			if rising_edge(LRCLK) then
				if (detect1_r='1') then
					detect1_r<='0';
					detect1<='0';
				end if;
				
				if (detect2_r='1') then
					detect2_r<='0';
					detect2<='0';
				end if;	
			end if;	
				
		if (count1/="000000000000000") then
		pa1(7)<='1';	
		else 	
		pa1(7)<='0';
		end if;	
				
END PROCESS ;


	
END a;
