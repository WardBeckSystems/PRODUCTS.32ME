-----------------------------------------------------------------------------
-- Desc: Converts audio data from I64 MADI interface module to I2S format  --
--			I64 interface module provides 8 parallel data pins each with 		--
--			8 channels of 32 bit audio + aux.  therefore; mclk = 256 fsync		--
--																									--
--																									--
--  Rev:		Peter Lo July 5, 2012 Created												--
----------------------------------------------------------------------------- 

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY smux1Gen IS
PORT
(

	smux1_mclk		: in	STD_LOGIC;
	smux1_fsync		: in	STD_LOGIC;
	smux1_data1		: out	STD_LOGIC;
	smux1_data2		: out STD_LOGIC;
	smux1_data3		: out STD_LOGIC;
	smux1_data4		: out STD_LOGIC;
	smux1_data5		: out STD_LOGIC;
	smux1_data6		: out STD_LOGIC;
	smux1_data7		: out STD_LOGIC;
	smux1_data8		: out STD_LOGIC;
	
	smux1_mclk_out			: out	STD_LOGIC;
	smux1_fsync_out		: out	STD_LOGIC;
	
	start_flag_out			: out STD_LOGIC;
	
	
	
	toggle		  : out STD_LOGIC;
	smux1_counter : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);	
	test1out : out std_logic;
	test2out : out std_logic;
	test3out : out std_logic
	
);
  
END smux1Gen;

ARCHITECTURE a OF smux1Gen IS

    SIGNAL smux1_pfsync   : STD_LOGIC:='0' ; 
	 SIGNAL start_flag	  : STD_LOGIC:='0';
	 SIGNAL data_counter	  : STD_LOGIC_VECTOR(7 DOWNTO 0);
	 SIGNAL toggle_sig	  : STD_LOGIC:='0';
	 SIGNAL fsync_count	  : STD_LOGIC_VECTOR (7 DOWNTO 0);
	 signal smux1_fsync_out_sig : std_logic;
	 SIGNAL data1_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data2_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data3_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data4_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data5_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data6_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data7_24bit		: std_logic_vector (23 downto 0);
	 SIGNAL data8_24bit		: std_logic_vector (23 downto 0);
	 
    BEGIN
      
		smux1_mclk_out <= smux1_mclk;
		smux1_counter (7 downto 0) <= data_counter (7 downto 0);
		
		process (smux1_mclk)		
		BEGIN
			if rising_edge(smux1_mclk) then --rising edge smux1_mclk
--				if (fsync_count(7 downto 0) = "11111111") then
--					
--					data_counter <= "000000000";
--					fsync_count (7 downto 0) <= "00000000";
--					smux1_fsync_out_sig <= '0';
--					smux1_data1 <= '0';
--					
--				elsif (data_counter (8 downto 0) = "000000101") then
--					data_counter <= data_counter +1;
--					fsync_count <= fsync_count +1;
--					smux1_data1 <= '1';
--
--				
--				elsif (fsync_count( 7 downto 0) = "01111111") then
--					fsync_count <= fsync_count +1;
--					smux1_fsync_out_sig <= '1';
--					data_counter <= data_counter +1;
--					smux1_data1 <= data_counter(3);
--					
--				
--				else
--				
--					data_counter <= data_counter +1;
--					fsync_count <= fsync_count +1;
--					smux1_data1 <= data_counter(3);
--				
--				end if;
				
				-- fsync pulse falls
				if (data_counter (7 downto 0) = X"FF") then
					
					toggle_sig <= not toggle_sig;
					
					data_counter <= X"00";
					smux1_fsync_out_sig <= '0';
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- fsync pulse to rise
				elsif (data_counter (7 downto 0) = X"7F") then
					data_counter <= data_counter +1;
					smux1_fsync_out_sig <= '1';
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- data count greater than 247 (non audio data for ch8).  Set data for ch1.
				elsif ((data_counter (7 downto 0) >= X"F7")) then
					data_counter <= data_counter +1; 
					data1_24bit (23 downto 0) <= X"000001";
					data2_24bit (23 downto 0) <= X"000009";
					data3_24bit (23 downto 0) <= X"000011";
					data4_24bit (23 downto 0) <= X"000019";
					data5_24bit (23 downto 0) <= X"000021";
					data6_24bit (23 downto 0) <= X"000029";
					data7_24bit (23 downto 0) <= X"000031";
					data8_24bit (23 downto 0) <= X"000039";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- data count between 24 - 31 (non audio data for ch1), set data for ch2.
				elsif ((data_counter >= X"18") and (data_counter <= X"1F")) then
					data_counter <= data_counter +1;
					data1_24bit (23 downto 0) <= X"000002";
					data2_24bit (23 downto 0) <= X"00000A";
					data3_24bit (23 downto 0) <= X"000012";
					data4_24bit (23 downto 0) <= X"00001A";
					data5_24bit (23 downto 0) <= X"000022";
					data6_24bit (23 downto 0) <= X"00002A";
					data7_24bit (23 downto 0) <= X"000032";
					data8_24bit (23 downto 0) <= X"00003A";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;
				
				-- datacount between 56 - 63 (non audio data ch2), set data for ch3
				elsif ((data_counter >= X"38") and (data_counter <=X"3F")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000003";
					data2_24bit (23 downto 0) <= X"00000B";
					data3_24bit (23 downto 0) <= X"000013";
					data4_24bit (23 downto 0) <= X"00001b";
					data5_24bit (23 downto 0) <= X"000023";
					data6_24bit (23 downto 0) <= X"00002b";
					data7_24bit (23 downto 0) <= X"000033";
					data8_24bit (23 downto 0) <= X"00003b";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;
				
				-- datacount between 88 - 95(non audio data ch3), set data for ch4
				elsif ((data_counter >= X"58") and (data_counter <=X"5F")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000004";
					data2_24bit (23 downto 0) <= X"00000C";
					data3_24bit (23 downto 0) <= X"000014";
					data4_24bit (23 downto 0) <= X"00001C";
					data5_24bit (23 downto 0) <= X"000024";
					data6_24bit (23 downto 0) <= X"00002C";
					data7_24bit (23 downto 0) <= X"000034";
					data8_24bit (23 downto 0) <= X"00003C";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- datacount between 120 - 127(non audio datat ch4), set data for ch5
				elsif ((data_counter >= X"78") and (data_counter <=X"7F")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000005";
					data2_24bit (23 downto 0) <= X"00000D";
					data3_24bit (23 downto 0) <= X"000015";
					data4_24bit (23 downto 0) <= X"00001D";
					data5_24bit (23 downto 0) <= X"000025";
					data6_24bit (23 downto 0) <= X"00002D";
					data7_24bit (23 downto 0) <= X"000035";
					data8_24bit (23 downto 0) <= X"00003D";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;
				
				-- datacount between 152 - 159(non audio data ch5), set data for ch6
				elsif ((data_counter >= X"98") and (data_counter <=X"9F")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000006";
					data2_24bit (23 downto 0) <= X"00000E";
					data3_24bit (23 downto 0) <= X"000016";
					data4_24bit (23 downto 0) <= X"00001E";
					data5_24bit (23 downto 0) <= X"000026";
					data6_24bit (23 downto 0) <= X"00002E";
					data7_24bit (23 downto 0) <= X"000036";
					data8_24bit (23 downto 0) <= X"00003E";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- datacount between 184- 191 (non audio data ch6), set data for ch7
				elsif ((data_counter >= X"B8") and (data_counter <=X"BF")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000007";
					data2_24bit (23 downto 0) <= X"00000F";
					data3_24bit (23 downto 0) <= X"000017";
					data4_24bit (23 downto 0) <= X"00001F";
					data5_24bit (23 downto 0) <= X"000027";
					data6_24bit (23 downto 0) <= X"00002F";
					data7_24bit (23 downto 0) <= X"000037";
					data8_24bit (23 downto 0) <= X"00003F";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;

				
				-- datacount between 216 - 223(non audio data ch7), set data for ch8
				elsif ((data_counter >= X"D8") and (data_counter <=X"DF")) then
					data_counter <= data_counter +1;
					
					data1_24bit (23 downto 0) <= X"000008";
					data2_24bit (23 downto 0) <= X"000010";
					data3_24bit (23 downto 0) <= X"000018";
					data4_24bit (23 downto 0) <= X"000020";
					data5_24bit (23 downto 0) <= X"000028";
					data6_24bit (23 downto 0) <= X"000030";
					data7_24bit (23 downto 0) <= X"000038";
					data8_24bit (23 downto 0) <= X"000040";
					
					smux1_data1<= toggle_sig;
					smux1_data2<= toggle_sig;
					smux1_data3<= toggle_sig;
					smux1_data4<= toggle_sig;
					smux1_data5<= toggle_sig;
					smux1_data6<= toggle_sig;
					smux1_data7<= toggle_sig;
					smux1_data8<= toggle_sig;
					
--				-- datacount between (non audio data ch8), set data for ch1
--				elsif ((data_counter >= X"FC") and (data_counter <=X"FE")) then
--					data_counter <= data_counter +1;
--					smux1_data1 <= '1';
--					data_24bit (23 downto 0) <= X"000009";
				
				else
					smux1_data1 <= data1_24bit (23);
					data1_24bit (23 downto 1) <= data1_24bit (22 downto 0);
					
					smux1_data2 <= data2_24bit (23);
					data2_24bit (23 downto 1) <= data2_24bit (22 downto 0);
					
					smux1_data3 <= data3_24bit (23);
					data3_24bit (23 downto 1) <= data3_24bit (22 downto 0);
					
					smux1_data4 <= data4_24bit (23);
					data4_24bit (23 downto 1) <= data4_24bit (22 downto 0);
					
					smux1_data5 <= data5_24bit (23);
					data5_24bit (23 downto 1) <= data5_24bit (22 downto 0);
					
					smux1_data6 <= data6_24bit (23);
					data6_24bit (23 downto 1) <= data6_24bit (22 downto 0);
					
					smux1_data7 <= data7_24bit (23);
					data7_24bit (23 downto 1) <= data7_24bit (22 downto 0);
					
					smux1_data8 <= data8_24bit (23);
					data8_24bit (23 downto 1) <= data8_24bit (22 downto 0);
					
										
					data_counter <= data_counter +1;
				
				
				end if;
				
				smux1_fsync_out <= smux1_fsync_out_sig;
				
				
			end if;	
   
		end process;
  
END a; 

