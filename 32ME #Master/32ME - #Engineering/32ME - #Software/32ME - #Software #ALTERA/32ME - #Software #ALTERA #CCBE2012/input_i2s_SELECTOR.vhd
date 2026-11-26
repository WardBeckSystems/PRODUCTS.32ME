LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY input_i2s_SELECTOR IS
		PORT(
		lrckin1			: IN	STD_LOGIC;
		sclkin1			: IN	STD_LOGIC;
		lrckin2			: IN	STD_LOGIC;
		sclkin2			: IN	STD_LOGIC;
		by1				: IN	STD_LOGIC;
		by2				: IN	STD_LOGIC;
		by3				: IN	STD_LOGIC;
		by4				: IN	STD_LOGIC;
		lrck1			: out	STD_LOGIC;
		sclk1			: out	STD_LOGIC;
		lrck2			: out	STD_LOGIC;
		sclk2			: out	STD_LOGIC;
		lrck3			: out	STD_LOGIC;
		sclk3			: out	STD_LOGIC;
		lrck4			: out	STD_LOGIC;
		sclk4			: out	STD_LOGIC);
		
		
		
END input_i2s_SELECTOR;

ARCHITECTURE a OF input_i2s_SELECTOR IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
lrck1 <= (lrckin1 and not by1) or (lrckin2 and  by1);
sclk1 <= (sclkin1 and not by1) or (sclkin2 and  by1);

lrck2 <= (lrckin1 and not by2) or (lrckin2 and  by2);
sclk2 <= (sclkin1 and not by2) or (sclkin2 and  by2);

lrck3 <= (lrckin1 and not by3) or (lrckin2 and  by3);
sclk3 <= (sclkin1 and not by3) or (sclkin2 and  by3);

lrck4 <= (lrckin1 and not by4) or (lrckin2 and  by4);
sclk4 <= (sclkin1 and not by4) or (sclkin2 and  by4);

END a;
