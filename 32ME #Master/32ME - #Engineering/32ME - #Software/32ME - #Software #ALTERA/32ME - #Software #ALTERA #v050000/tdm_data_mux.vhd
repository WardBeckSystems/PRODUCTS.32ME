LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY tdm_data_mux IS
		PORT(
		d_in1				: IN	STD_LOGIC;
		d_in2				: IN	STD_LOGIC;
		d_in3				: IN	STD_LOGIC;
		d_in4				: IN	STD_LOGIC;
		d_in5				: IN	STD_LOGIC;
		en_in1				: IN	STD_LOGIC;
		en_in2				: IN	STD_LOGIC;
		en_in3				: IN	STD_LOGIC;
		en_in4				: IN	STD_LOGIC;
		en_in5				: IN	STD_LOGIC;
		data_out			: out	STD_LOGIC;
		TEST_out			: out	STD_LOGIC);
		
		
END tdm_data_mux;

ARCHITECTURE a OF tdm_data_mux IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
data_out <= (d_in1 and en_in1) or (d_in2 and en_in2)or (d_in3 and en_in3)or (d_in4 and en_in4)or (d_in5 and en_in5);
TEST_OUT <= en_in2  ;

-- or en_in2 or en_in4 or en_in3 or en_in5
END a;
