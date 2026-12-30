LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use	ieee.std_logic_arith.all;
use	ieee.std_logic_unsigned.all;

 ENTITY PS2_PIANO IS
    PORT (    RESET  :   in std_logic;
               CLK    :   in std_logic;
             PS2CLK  :  IN  STD_LOGIC;
             PS2DATA :  IN  STD_LOGIC;
             ps2DOUT  :  out  std_logic_vector(7 downto 0));

 END PS2_PIANO;
ARCHITECTURE bdf_type OF PS2_PIANO IS

  signal	  senddata    :  STD_LOGIC_VECTOR(11 DOWNTO 0);
  constant    ps2_f4      : std_logic_vector(10 downto 0) := B"10_11110100_0";
  signal    PS2DATA_s    : std_logic;
  signal    ps2_CLK_s     : std_logic;
  signal      enk         : std_logic;
  signal     lowtimecount : std_logic_vector(6 downto 0);
  signal     ps2_CLK_r    : std_logic;
-----------------------------------------------------
  signal  flag            :   std_logic;
-----------------------------------------------------
 signal   always_one  :  std_logic;
 signal   q_data1_x   :   std_logic_vector(8 downto 0);
 signal   q_data2_x   :   std_logic_vector(8 downto 0);
 signal   q_data3_x   :   std_logic_vector(8 downto 0);
 signal   q_data4_x   :   std_logic_vector(8 downto 0);
 signal   q_data1     :   std_logic_vector(7 downto 0);
 signal   q_data2     :   std_logic_vector(7 downto 0);
 signal   q_data3     :   std_logic_vector(7 downto 0);
 signal   q_data4     :   std_logic_vector(7 downto 0);
 signal   count         :   std_logic_vector(3 downto 0);
----------------------------------------------
 type statetype is ( m2_st0,m2_new,m2_st1,m2_st2,m2_st3,m2_st4,m2_st5,m2_st6,m2_st7,m2_st8,m2_st9,
             m2_st10,m2_st11,m2_st12,m2_st13,m2_st14,m2_st15,m2_st16,m2_st17,m2_st18,m2_st19,
             m2_st20,m2_st21,m2_st22,m2_st23,m2_st24,m2_st25,m2_st26,m2_st27,m2_st28,m2_st29,
             m2_st30,m2_st31,m2_st32,m2_st33,m2_st34,m2_st35,m2_st36,m2_st37,m2_st38,m2_st39,
                     m2_st40,m2_st41,m2_st42,m2_st43,m2_st44,m2_st45,m2_st46);
 signal  m2_state,m2_nexts  :  statetype;

    SIGNAL Tone2  : INTEGER RANGE 0 TO 16#7FF#;
      -----------------------------------
   BEGIN
  PS2DATA_s <= senddata(0);
--------------------------------------------------------
  process(RESET)  begin
       if  RESET'event and RESET='0'  then  flag<='1';  end if;
         end process;
----------------------------------------------------------
u1: process(CLK,RESET) begin
      if RESET = '1' then
         lowtimecount <= (others => '0');
         enk <= '0';  ps2_CLK_s <= '1';
      elsif falling_edge(CLK) then
----------------------
      if  flag='1'  then
---------------------
         if lowtimecount < 100 then
            lowtimecount <= lowtimecount + 1;	ps2_CLK_s <= '0';
         elsif lowtimecount <120 then
            lowtimecount <= lowtimecount + 1;	enk <= '1';
         else	ps2_CLK_s <= '1';	enk <= '0'; 	end if;
    end if;
end if;
    end process;

u2:process(CLK) begin
    if falling_edge(CLK) then	ps2_CLK_r <= PS2CLK;
    end if;
    end process;

u3:process(ps2_CLK_r,enk) begin
     if enk = '1' then 	senddata <= '1' & ps2_f4 ;
     elsif falling_edge(ps2_CLK_r) then
        senddata(11 downto 0) <= '1' & senddata(11 downto 1);	 end if;
   end process;

------------------------------------------------Receve part--------------------------


    con: process( enk,ps2_CLK_r)
         begin
          if enk='1' then   count<=(others=>'0');   --count
          elsif(falling_edge(ps2_CLK_r)) then         --receive at rising_edfe
             if count<15 then  count<=count+1;
             end if;
          end if;
        end process;

  u4:  process(CLK)
       begin
          if(rising_edge(CLK))  then  m2_state<=m2_nexts;
          end if;
       end process;
 u5:   process(ps2_CLK_r,count,PS2DATA)
       begin
      if(count<10)  then  m2_nexts<=m2_st0;
      elsif( rising_edge(ps2_CLK_r) ) then
           case m2_state is
       when  m2_st0=>   m2_nexts<=m2_st1;
       when  m2_st1=>   m2_nexts<=m2_st3;
  ------------------------------
       when  m2_st3=>   m2_nexts<=m2_st4;                        --start
       when  m2_st4=>   m2_nexts<=m2_st5;  q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st5=>   m2_nexts<=m2_st6;  q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st6=>   m2_nexts<=m2_st7;  q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st7=>   m2_nexts<=m2_st8;  q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st8=>   m2_nexts<=m2_st9;  q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st9=>   m2_nexts<=m2_st10; q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st10=>  m2_nexts<=m2_st11; q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
       when  m2_st11=>  m2_nexts<=m2_st12; q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);        --data7
       when  m2_st12=>  m2_nexts<=m2_st13; q_data1_x<=  PS2DATA&q_data1_x(8 downto 1);
                                           q_data1<=q_data1_x(8 downto 1);
       when  m2_st13=>  m2_nexts<=m2_st14;
       when  m2_st14=>  m2_nexts<=m2_st15;
       when  m2_st15=>  m2_nexts<=m2_st16; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);        --data0
       when  m2_st16=>  m2_nexts<=m2_st17; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
       when  m2_st17=>  m2_nexts<=m2_st18; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
       when  m2_st18=>  m2_nexts<=m2_st19; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
                                            always_one<=  PS2DATA;
       when  m2_st19=>  m2_nexts<=m2_st20; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
       when  m2_st20=>  m2_nexts<=m2_st21; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
       when  m2_st21=>  m2_nexts<=m2_st22; q_data2_x<=  PS2DATA&q_data2_x(8 downto 1);
       when  m2_st22=>  m2_nexts<=m2_st23; q_data2_x<=PS2DATA&q_data2_x(8 downto 1);          --data7
       when  m2_st23=>  m2_nexts<=m2_st24; q_data2_x<=PS2DATA&q_data1_x(8 downto 1);
                                           q_data2<=q_data2_x(8 downto 1);
       when  m2_st24=> if(always_one='1')  then   m2_nexts<=m2_st25;                --stop2
                            else                   m2_nexts<=m2_st14;     end if;
       when  m2_st25=>  m2_nexts<=m2_st26;
       when  m2_st26=>  m2_nexts<=m2_st27;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);            --data0
       when  m2_st27=>  m2_nexts<=m2_st28;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st28=>  m2_nexts<=m2_st29;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st29=>  m2_nexts<=m2_st30;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st30=>  m2_nexts<=m2_st31;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st31=>  m2_nexts<=m2_st32;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st32=>  m2_nexts<=m2_st33;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);
       when  m2_st33=>  m2_nexts<=m2_st34;  q_data3_x<=PS2DATA&q_data3_x(8 downto 1);        --data7
       when  m2_st34=>  m2_nexts<=m2_st35;  q_data3_x<=PS2DATA&q_data1_x(8 downto 1);
                                            q_data3<=q_data3_x(8 downto 1);
       when  m2_st35=>  m2_nexts<=m2_st36;                                                              --stop3
       when  m2_st36=>  m2_nexts<=m2_st37;   --start
       when  m2_st37=>  m2_nexts<=m2_st38;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);        --data0
       when  m2_st38=>  m2_nexts<=m2_st39;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st39=>  m2_nexts<=m2_st40;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st40=>  m2_nexts<=m2_st41;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st41=>  m2_nexts<=m2_st42;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st42=>  m2_nexts<=m2_st43;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st43=>  m2_nexts<=m2_st44;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);
       when  m2_st44=>  m2_nexts<=m2_st45;  q_data4_x<=PS2DATA&q_data4_x(8 downto 1);     --data7
       when  m2_st45=>  m2_nexts<=m2_st46;  q_data4_x<=PS2DATA&q_data1_x(8 downto 1);
                                            q_data4<=q_data4_x(8 downto 1);
       when  m2_st46=>  m2_nexts<=m2_st14;                     --stop4
       when others => null;
       end case;
    end if;
    end process;

 u6: process(RESET,q_data2)
       begin
         if( RESET='1')  then
       else       ps2DOUT <=q_data2; end if;
     end process;
---------------------------------------------------rabish part---------------------------


   END;
