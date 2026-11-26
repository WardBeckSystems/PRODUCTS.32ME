LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY quad_selector IS
		PORT(
		in1_1				: IN	STD_LOGIC;
		in1_2				: IN	STD_LOGIC;
		in1_3				: IN	STD_LOGIC;
		in1_4				: IN	STD_LOGIC;
		in2_1				: IN	STD_LOGIC;
		in2_2				: IN	STD_LOGIC;
		in2_3				: IN	STD_LOGIC;
		in2_4				: IN	STD_LOGIC;
		sel				: IN	STD_LOGIC;
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC;
		out3			: out	STD_LOGIC;
		out4			: out	STD_LOGIC);
	
		
END quad_selector;

ARCHITECTURE a OF quad_selector IS
--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);
BEGIN
out1 <= (in1_1 and not sel) or (in2_1 and sel);
out2 <= (in1_2 and not sel) or (in2_2 and sel);
out3 <= (in1_3 and not sel) or (in2_3 and sel);
out4 <= (in1_4 and not sel) or (in2_4 and sel);

END a;
