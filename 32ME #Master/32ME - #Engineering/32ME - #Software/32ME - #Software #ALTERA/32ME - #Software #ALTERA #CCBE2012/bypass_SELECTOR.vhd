LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY bypass_SELECTOR IS
		PORT(
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		in3				: IN	STD_LOGIC;
		in4				: IN	STD_LOGIC;
		by1				: IN	STD_LOGIC;
		by2				: IN	STD_LOGIC;
		by3				: IN	STD_LOGIC;
		by4				: IN	STD_LOGIC;
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC);
		
		
		
END bypass_SELECTOR;

ARCHITECTURE a OF bypass_SELECTOR IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
out1 <= (in1 and by1) or (in2 and by2)or (in3 and by3)or (in4 and by4);
out2 <= by1 or by2 or by3 or by4;
END a;
