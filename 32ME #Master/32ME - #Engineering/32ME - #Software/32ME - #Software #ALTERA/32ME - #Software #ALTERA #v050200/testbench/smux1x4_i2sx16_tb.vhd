LIBRARY ieee  ; 
USE ieee.std_logic_1164.all  ; 
USE ieee.std_logic_unsigned.all  ; 
ENTITY smux1x4_i2sx16_tb  IS 
END ; 
 
ARCHITECTURE smux1x4_i2sx16_tb_arch OF smux1x4_i2sx16_tb IS
   COMPONENT i2sx16_tdm 
      PORT (

	          sclk				: IN	STD_LOGIC;
		        lrclk				: IN	STD_LOGIC;
		        mclk				: IN	STD_LOGIC;
	
		        i2s1				: IN	STD_LOGIC;
		        i2s2				: IN	STD_LOGIC;
		        i2s3				: IN	STD_LOGIC;
		        i2s4				: IN	STD_LOGIC;
		        i2s5				: IN	STD_LOGIC;
		        i2s6				: IN 	STD_LOGIC;
		        i2s7				: IN	STD_LOGIC;
		        i2s8				: IN  STD_LOGIC;
		        i2s9				: IN	STD_LOGIC;
		        i2s10				: IN	STD_LOGIC;
		        i2s11				: IN	STD_LOGIC;
		        i2s12				: IN	STD_LOGIC;
		        i2s13				: IN	STD_LOGIC;
		        i2s14				: IN 	STD_LOGIC;
		        i2s15				: IN	STD_LOGIC;
		        i2s16				: IN  STD_LOGIC;
		
		        tdm_fsynch		: out	STD_LOGIC;
		        tdm_data			: out	STD_LOGIC;
		        sync				: out	STD_LOGIC
	     );	 
    END COMPONENT ; 
  
    SIGNAL mclkGen   : std_logic:='0' ; 
    SIGNAL fsyncGen  : std_logic:='0' ;
    SIGNAL sclkGen     : std_logic:='0';
  
    SIGNAL smux1_data1  : std_logic ;
    SIGNAL smux1_data2  : std_logic;
    SIGNAL smux1_data3  : std_logic;
    SIGNAL smux1_data4  : std_logic;
    SIGNAL i2s1         : std_logic:='0';
    SIGNAL divider_counter : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL pflag        : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL flag         : std_logic_vector (7 downto 0):=(others =>'0');
    SIGNAL data_counter : std_logic_vector (7 downto 0):= (others =>'0');
    SIGNAL test1out   : std_logic:='0';
	  SIGNAL test2out   : std_logic:='0';
	  SIGNAL test3out   : std_logic:='0';
	  
	  SIGNAL tdm_fsynch : std_logic:='0';
	  SIGNAL tdm_data : std_logic:='0';
	  SIGNAL sync: std_logic:='0';


    BEGIN
      DUT  : i2sx16_tdm 
        PORT MAP ( 
          mclk   => mclkGen,
          lrclk => fsyncGen,
          sclk => sclkGen,
          
          i2s1	=> smux1_data1,
		      i2s2	=> '0',
		      i2s3	=> '0',
		      i2s4	=> '0',
		      i2s5	=> '0',
		      i2s6	=> '0',
		      i2s7	=> '0',
		      i2s8	=> '0',
		      i2s9	=> '0',
		      i2s10	=> '0',
		      i2s11	=> '0',
		      i2s12	=> '0',
		      i2s13	=> '0',
		      i2s14	=> '0',
		      i2s15	=> '0',
		      i2s16	=> '0',
          
          tdm_fsynch => tdm_fsynch,
          tdm_data => smux1_data1,
          sync => sync
        
         -- smux1_data2   => smux1_data2  ,
         -- smux1_data3   => smux1_data3  ,
         -- smux1_data4   => smux1_data4  ,
        
          
        
        
        ); 

    mclk_gen: PROCESS
    BEGIN
     
      -- 40.5ns = 12.288Mhz mclk
      wait for 40 ns; 
      mclkGen <= not mclkGen;
         
    END PROCESS mclk_gen;
    
   
      
    audclk_gen: PROCESS 
    BEGIN
      
      
        fsyncGen <= divider_counter(7);
        sclkGen <= divider_counter(1);
        divider_counter <= divider_counter+1;
        
        wait for 80 ns;
     
         
    END PROCESS audclk_gen;
    
    
    
    reset_gen: PROCESS
    BEGIN
    
      --reset <= '0';
      --wait for 3 ns;
      --wait for 6 ns;
      --wait for 6 ns;
      --reset <= '1';
      wait;
      
    END PROCESS reset_gen;
    
    data_gen: PROCESS
    BEGIN
      wait for 40 ns;
      smux1_data1 <= data_counter (3);
      data_counter <= data_counter +1;
      wait for 40 ns;
    
    END PROCESS data_gen;
  
  
    smux1: PROCESS
    BEGIN
    
      wait for 3 ns; 
      -- y_data_in <= "0000000000"; --ADF1
      wait for 6 ns; 
      --y_data_in <= "1111111111"; --ADF2
      wait for 6 ns; 
      --y_data_in <= "1111111111"; --ADF3
      wait for 6 ns; 
      --y_data_in <= "1001000001"; --DID
      wait for 6 ns; 
      --y_data_in <= "0100000001"; --SDID
   
    
      wait for 3 ns;
      wait;
   
    END PROCESS smux1;
  
  
END smux1x4_i2sx16_tb_arch; 

