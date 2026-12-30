LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
use	ieee.std_logic_arith.all;
use	ieee.std_logic_unsigned.all;

 ENTITY ps2_mouse9 IS                                      -- 顶层设计
    PORT (       CLK1 : IN STD_LOGIC;
               CODE1  : OUT std_logic_vector(3 downto 0);
                SPKS  : OUT STD_LOGIC  ;

               reset  :   in std_logic;
               clk    :   in std_logic;		-- 750kHz
             ps2_clk  :  IN  STD_LOGIC;
             ps2_data :  IN  STD_LOGIC;
    -------------------------------------------
          enk_1       :  out  std_logic;
         countout     :  out std_logic_vector(3 downto 0);
    -------------------------------------------
           ps2_data1  :  out  std_logic_vector(7 downto 0);
           ps2_data2  :  out  std_logic_vector(7 downto 0);
           ps2_data4  :  out  std_logic_vector(7 downto 0) );
 END ps2_mouse9;
ARCHITECTURE bdf_type OF ps2_mouse9 IS
  SIGNAL   PreCLK , FullSpkS : STD_LOGIC;
  signal   TONE :  INTEGER RANGE 0 TO 16#7FF#;

  signal	  senddata    :  STD_LOGIC_VECTOR(11 DOWNTO 0);
  constant    ps2_f4      : std_logic_vector(10 downto 0) := B"10_11110100_0";
  signal    ps2_data_s    : std_logic;
  signal    ps2_clk_s     : std_logic;
  signal      enk         : std_logic;
  signal     lowtimecount : std_logic_vector(6 downto 0);
  signal     ps2_clk_r    : std_logic;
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
    SIGNAL INDEXV : STD_LOGIC_VECTOR(7 DOWNTO 0);

  -----------------------------------
   BEGIN
  ps2_data_s <= senddata(0);
--------------------------------------------------------
  process(reset)  begin
       if  reset'event and reset='0'  then  flag<='1';  end if;
         end process;
----------------------------------------------------------
u1: process(clk,reset) begin
      if reset = '1' then
         lowtimecount <= (others => '0');
         enk <= '0';  ps2_clk_s <= '1';
      elsif falling_edge(clk) then
----------------------
      if  flag='1'  then
---------------------
         if lowtimecount < 100 then
            lowtimecount <= lowtimecount + 1;	ps2_clk_s <= '0';
         elsif lowtimecount <120 then
            lowtimecount <= lowtimecount + 1;	enk <= '1';
         else	ps2_clk_s <= '1';	enk <= '0'; 	end if;
    end if;
end if;
    end process;

u2:process(clk) begin
    if falling_edge(clk) then	ps2_clk_r <= ps2_clk;
    end if;
    end process;

u3:process(ps2_clk_r,enk) begin
     if enk = '1' then 	senddata <= '1' & ps2_f4 ;
     elsif falling_edge(ps2_clk_r) then
        senddata(11 downto 0) <= '1' & senddata(11 downto 1);	 end if;
   end process;

------------------------------------------------Receve part--------------------------
         countout<=count;

    con: process( enk,ps2_clk_r)
         begin
          if enk='1' then   count<=(others=>'0');   --count
          elsif(falling_edge(ps2_clk_r)) then         --receive at rising_edfe
             if count<15 then  count<=count+1;
             end if;
          end if;
        end process;

  u4:  process(clk)
       begin
          if(rising_edge(clk))  then  m2_state<=m2_nexts;
          end if;
       end process;
 u5:   process(ps2_clk_r,count,ps2_data)
       begin
      if(count<10)  then  m2_nexts<=m2_st0;
      elsif( rising_edge(ps2_clk_r) ) then
           case m2_state is
       when  m2_st0=>   m2_nexts<=m2_st1;
       when  m2_st1=>   m2_nexts<=m2_st3;
  ------------------------------
       when  m2_st3=>   m2_nexts<=m2_st4;                        --start
       when  m2_st4=>   m2_nexts<=m2_st5;  q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st5=>   m2_nexts<=m2_st6;  q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st6=>   m2_nexts<=m2_st7;  q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st7=>   m2_nexts<=m2_st8;  q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st8=>   m2_nexts<=m2_st9;  q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st9=>   m2_nexts<=m2_st10; q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st10=>  m2_nexts<=m2_st11; q_data1_x<=ps2_data&q_data1_x(8 downto 1);
       when  m2_st11=>  m2_nexts<=m2_st12; q_data1_x<=ps2_data&q_data1_x(8 downto 1);        --data7
       when  m2_st12=>  m2_nexts<=m2_st13; q_data1_x<=ps2_data&q_data1_x(8 downto 1);
                                           q_data1<=q_data1_x(8 downto 1);
       when  m2_st13=>  m2_nexts<=m2_st14;
       when  m2_st14=>  m2_nexts<=m2_st15;
       when  m2_st15=>  m2_nexts<=m2_st16; q_data2_x<=ps2_data&q_data2_x(8 downto 1);        --data0
       when  m2_st16=>  m2_nexts<=m2_st17; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
       when  m2_st17=>  m2_nexts<=m2_st18; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
       when  m2_st18=>  m2_nexts<=m2_st19; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
                                            always_one<=ps2_data;
       when  m2_st19=>  m2_nexts<=m2_st20; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
       when  m2_st20=>  m2_nexts<=m2_st21; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
       when  m2_st21=>  m2_nexts<=m2_st22; q_data2_x<=ps2_data&q_data2_x(8 downto 1);
       when  m2_st22=>  m2_nexts<=m2_st23; q_data2_x<=ps2_data&q_data2_x(8 downto 1);          --data7
       when  m2_st23=>  m2_nexts<=m2_st24; q_data2_x<=ps2_data&q_data1_x(8 downto 1);
                                           q_data2<=q_data2_x(8 downto 1);
       when  m2_st24=> if(always_one='1')  then   m2_nexts<=m2_st25;                --stop2
                            else                   m2_nexts<=m2_st14;     end if;
       when  m2_st25=>  m2_nexts<=m2_st26;
       when  m2_st26=>  m2_nexts<=m2_st27;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);            --data0
       when  m2_st27=>  m2_nexts<=m2_st28;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st28=>  m2_nexts<=m2_st29;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st29=>  m2_nexts<=m2_st30;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st30=>  m2_nexts<=m2_st31;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st31=>  m2_nexts<=m2_st32;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st32=>  m2_nexts<=m2_st33;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);
       when  m2_st33=>  m2_nexts<=m2_st34;  q_data3_x<=ps2_data&q_data3_x(8 downto 1);        --data7
       when  m2_st34=>  m2_nexts<=m2_st35;  q_data3_x<=ps2_data&q_data1_x(8 downto 1);
                                            q_data3<=q_data3_x(8 downto 1);
       when  m2_st35=>  m2_nexts<=m2_st36;                                                              --stop3
       when  m2_st36=>  m2_nexts<=m2_st37;   --start
       when  m2_st37=>  m2_nexts<=m2_st38;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);        --data0
       when  m2_st38=>  m2_nexts<=m2_st39;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st39=>  m2_nexts<=m2_st40;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st40=>  m2_nexts<=m2_st41;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st41=>  m2_nexts<=m2_st42;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st42=>  m2_nexts<=m2_st43;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st43=>  m2_nexts<=m2_st44;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);
       when  m2_st44=>  m2_nexts<=m2_st45;  q_data4_x<=ps2_data&q_data4_x(8 downto 1);     --data7
       when  m2_st45=>  m2_nexts<=m2_st46;  q_data4_x<=ps2_data&q_data1_x(8 downto 1);
                                            q_data4<=q_data4_x(8 downto 1);
       when  m2_st46=>  m2_nexts<=m2_st14;                     --stop4
       when others => null;
       end case;
    end if;
    end process;
 u6: process(reset,q_data1,q_data2,q_data3,q_data4)
       begin
         if( reset='1')  then
                   ps2_data1 <=(others=>'0');
                   ps2_data2 <=(others=>'0');
                   ps2_data4 <=(others=>'0');
        else       ps2_data1 <=q_data1;
                   ps2_data2 <=q_data2;
                   ps2_data4 <=q_data4;       end if;
     end process;
---------------------------------------------------rabish part---------------------------

  PROCESS( q_data2 )
    BEGIN
        CASE q_data2 IS
          WHEN "00010110" =>  INDEXV <= "00000001" ;
          WHEN "00011110" =>  INDEXV <= "00000010" ;
          WHEN "00100110" =>  INDEXV <= "00000100" ;
          WHEN "00100101" =>  INDEXV <= "00001000" ;
          WHEN "00101110" =>  INDEXV <= "00010000" ;
          WHEN "00110110" =>  INDEXV <= "00100000" ;
          WHEN "00111101" =>  INDEXV <= "01000000" ;
          WHEN "00111110" =>  INDEXV <= "10000000" ;
          WHEN "01000101" =>  INDEXV <= "11111110" ;
          WHEN OTHERS =>      INDEXV <= "11111110" ;
        END CASE ;
    END PROCESS ;

    Search : PROCESS(INDEXV)
    BEGIN
        CASE INDEXV IS              -- 译码电路，查表方式，控制音调的预置数
            WHEN "00000001"  => TONE <= 773;  CODE1 <= "0001";
            WHEN "00000010"  => TONE <= 912;  CODE1 <= "0010";
            WHEN "00000100"  => TONE <= 1036; CODE1 <= "0011";
            WHEN "00001000"  => TONE <= 1116; CODE1 <= "0100";
            WHEN "00010000"  => TONE <= 1197; CODE1 <= "0101";
            WHEN "00100000"  => TONE <= 1290; CODE1 <= "0110";
            WHEN "01000000"  => TONE <= 1372; CODE1 <= "0111";
            WHEN "10000000"  => TONE <= 1410; CODE1 <= "1000";
            WHEN "11111110"  => TONE <= 2047; CODE1 <= "0000";
            WHEN   OTHERS    => TONE <= 2047; CODE1 <= "0000";
        END CASE;
    END PROCESS;
-------------------------------------------------------------------------------

    GenSpkS : PROCESS(clk1, TONE)
        VARIABLE Count11 : INTEGER RANGE 0 TO 16#7FF#;
               BEGIN            -- 11位可预置计数器
        IF rising_edge(clk1) THEN
          IF   Count11=16#7FF# THEN  Count11 := TONE; SPKS <= '1';
            ELSE Count11:=Count11 + 1; SPKS <= '0';
            END IF;
        END IF;
    END PROCESS;
   END;
