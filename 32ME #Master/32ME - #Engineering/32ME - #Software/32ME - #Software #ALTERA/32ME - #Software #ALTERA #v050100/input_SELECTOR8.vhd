LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY input_selector8 IS
		PORT(
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		in3				: IN	STD_LOGIC;
		in4				: IN	STD_LOGIC;
		in5				: IN	STD_LOGIC;
		in6				: IN	STD_LOGIC;
		in7				: IN	STD_LOGIC;
		in8				: IN	STD_LOGIC;
		sel0			: IN	STD_LOGIC;
		sel1			: IN	STD_LOGIC;
		sel2			: IN	STD_LOGIC;
		out1			: out	STD_LOGIC);
		
		
		
END input_selector8;

ARCHITECTURE a OF input_selector8 IS
--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
out1 <= (in1 and (not sel0 and not sel1 and not sel2))
	 or (in2 and ( sel0 and not sel1 and not sel2))
	or (in3 and (not sel0 and  sel1 and not sel2))
	or (in4 and ( sel0 and  sel1 and not sel2))
	or (in5 and (not sel0 and not sel1 and  sel2))
	or (in6 and ( sel0 and not sel1 and  sel2))
	or (in7 and (not sel0 and  sel1 and  sel2))
	or (in8 and ( sel0 and  sel1 and  sel2));
END a;
