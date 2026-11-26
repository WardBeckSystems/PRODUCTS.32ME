LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY I2S_DSP_SELECTOR IS
		PORT(
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		in3				: IN	STD_LOGIC;
		in4				: IN	STD_LOGIC;
		in5				: IN	STD_LOGIC;
		in_dd1			: IN	STD_LOGIC;
		in_dd2			: IN	STD_LOGIC;
		in_dd3			: IN	STD_LOGIC;
		in_dd4			: IN	STD_LOGIC;
		in_ddaux		: IN	STD_LOGIC;
		CAT_552_SEL		: IN	STD_LOGIC;
		SWAP			: IN	STD_LOGIC;
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC;
		out3			: out	STD_LOGIC;
		out4			: out	STD_LOGIC;
		out5			: out	STD_LOGIC);
		
		
END I2S_DSP_SELECTOR;

ARCHITECTURE a OF I2S_DSP_SELECTOR IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
out1 <= (in1 and not CAT_552_SEL) or (in_dd1 and  CAT_552_SEL);
out2 <= (in2 and not CAT_552_SEL) or (in_dd2 and  CAT_552_SEL);
out3 <= (in3 and not CAT_552_SEL) or (in_dd3 and  CAT_552_SEL);
out4 <= (in4 and not CAT_552_SEL and not swap) or (in_dd4 and  CAT_552_SEL and not swap)or (in2 and  swap);
-- for dd voice over swap dd4 for in4--mix in 4 with 5.1 audio on 1,2,3;
out5 <= (in5 and not CAT_552_SEL and not swap) or (in_ddaux and  CAT_552_SEL and not swap)or (in4 and  swap);
END a;
