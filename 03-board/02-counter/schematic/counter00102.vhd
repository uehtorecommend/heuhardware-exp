library ieee;
use ieee.std_logic_1164.all;
library lpm;
use lpm.lpm_components.all;

-- Textbook 3.1.4: 8-bit up counter, asynchronous clear and load.
-- aclr has priority over aload. aload=1 makes q follow data.
entity counter00102 is
    port (clock, aclr, aload : in std_logic;
          data : in std_logic_vector(7 downto 0);
          q : out std_logic_vector(7 downto 0));
end entity counter00102;

architecture rtl of counter00102 is
begin
    counter_inst : lpm_counter
        generic map (lpm_width => 8, lpm_direction => "UP",
                     lpm_type => "LPM_COUNTER")
        port map (clock => clock, aclr => aclr, aload => aload,
                  data => data, q => q);
end architecture rtl;
