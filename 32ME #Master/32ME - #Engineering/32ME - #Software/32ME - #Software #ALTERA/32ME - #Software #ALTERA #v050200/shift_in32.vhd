LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_in32 IS
		PORT(
		data_in				: IN	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		q					: out	STD_LOGIC_VECTOR(31 DOWNTO 0);
		serial_out			: out	STD_LOGIC);
END shift_in32;

ARCHITECTURE a OF shift_in32 IS
		SIGNAL data : STD_LOGIC_VECTOR(31 DOWNTO 0);
begin
process (clock,strobe)--bit 0 is first in
	BEGIN
	
	IF rising_edge(clock)  THEN
		IF strobe='1'  THEN
			q(31 downto 0)<=data(31 downto 0);
			data (0)<=data_in;	
		else
			data(31 downto 1)<=data(30 downto 0);
			data (0)<=data_in;		
	end if;
	end if;
	end process;
	serial_out<=data(31);
END a;