LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--detect IEC61934/smpte337m compressed audio synch
--0x0000/0x0000/0x0000/0x0000/0xf872/0x4e1f
ENTITY CATMAPERR IS
	
	PORT
	(
		LRCLK, SCLK,I2S_1,I2S_2,I2S_3		: IN	STD_LOGIC;
		CATERR							: OUT	STD_LOGIC;
		ZERO							: OUT	STD_LOGIC
		
	);
END CATMAPERR;


ARCHITECTURE a OF CATMAPERR IS
	SIGNAL x1,x2,x3,x4,x5,x6 : STD_LOGIC_VECTOR(23 DOWNTO 0);
	
	SIGNAL shift_in_1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_3 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL zero_int : STD_LOGIC;

	
	
	
BEGIN
PROCESS (LRCLK, SCLK)
BEGIN
	
	if rising_edge(sclk) then
		shift_in_1(0)<=I2S_1;
		shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
		shift_in_2(0)<=I2S_2;
		shift_in_2(63 downto 1)<=shift_in_2(62 downto 0);
		shift_in_3(0)<=I2S_3;
		shift_in_3(63 downto 1)<=shift_in_3(62 downto 0);
	end if;
	
	if falling_edge(LRCLK) then
	
		x1<=shift_in_1(62 downto 39);
		x2<=shift_in_1(30 downto 7);
		
		x3<=shift_in_2(62 downto 39);
		x4<=shift_in_2(30 downto 7);
		
		x5<=shift_in_3(62 downto 39);
		x6<=shift_in_3(30 downto 7);
		
	end if;
	
	END PROCESS ;
	
	
PROCESS (LRCLK)
	BEGIN
	if rising_edge(LRCLK) then
		if x1="000000000000000000000000" and x2="000000000000000000000000" then
		zero<='1';
		zero_int<='1';
		else
		zero<='0';
		zero_int<='0';
		end if;
		
		if ((x3/="000000000000000000000000" and x4/="000000000000000000000000" and x5/="000000000000000000000000" and x6/="000000000000000000000000") and zero_int='1') then
		caterr<='1';
		
		else
		caterr<='0';
		
		end if;
		
		
		
		
	end if;			
END PROCESS ;


	
END a;
