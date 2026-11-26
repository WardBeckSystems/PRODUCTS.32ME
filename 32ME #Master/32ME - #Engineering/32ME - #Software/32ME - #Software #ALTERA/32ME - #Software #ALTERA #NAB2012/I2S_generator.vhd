LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_Generator IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		FSYNCH				: out	STD_LOGIC;
		SCLK				: out	STD_LOGIC);
		
END I2S_Generator;

ARCHITECTURE a OF I2S_Generator IS
	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (FS256X,reset)
	BEGIN
	
	IF rising_edge(FS256X) THEN
		if reset='0' then
		counter<="00000000";
		else
			 counter<=counter+1;
			if counter(7)='1' then
			FSYNCH<='1';
			else
			FSYNCH<='0';
		end if;
	end if;
		if counter(1)='1' then
		SCLK<='1';
		else
		SCLK<='0';
		end if;
	end if;
	end process;
	
END a;
