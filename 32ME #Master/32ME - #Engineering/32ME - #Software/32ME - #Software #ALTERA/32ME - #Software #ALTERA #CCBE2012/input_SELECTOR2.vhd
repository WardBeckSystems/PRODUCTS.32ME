LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY input_SELECTOR2 IS
		PORT(
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		sel				: IN	STD_LOGIC;
		out1			: out	STD_LOGIC);
		
	
		
END input_SELECTOR2;

ARCHITECTURE a OF input_SELECTOR2 IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
out1 <= (in1 and not sel) or (in2 and sel);

END a;
