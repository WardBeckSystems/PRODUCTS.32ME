LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY brightness_ctl IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		set					: IN	STD_LOGIC;
		brightness			: in	STD_LOGIC_VECTOR(7 DOWNTO 0);
		out1				: out	STD_LOGIC);
		
END brightness_ctl;

ARCHITECTURE a OF brightness_ctl IS
	SIGNAL counter : STD_LOGIC_VECTOR(8 DOWNTO 0);
	SIGNAL shifter : STD_LOGIC_VECTOR(10 DOWNTO 0);

	BEGIN
	process (FS256X)
	BEGIN
	
	IF rising_edge(FS256X) THEN
			 counter<=counter+1;
	end if;
	end process;
	
	process (counter(7),set)
	BEGIN
	IF set='1' THEN
			shifter(10 DOWNTO 3)<=brightness(7 DOWNTO 0);
			shifter(2 DOWNTO 0)<="111";
	elsIF rising_edge(counter(7)) THEN
			 shifter(9 DOWNTO 0)<=shifter(10 DOWNTO 1);
			 shifter(10)<=shifter(0);
	end if;
	end process;
	out1<=shifter(0);
END a;
