library ieee;
use ieee.std_logic_1164.all;

entity PS2Interface is
    port(
        CLK: in std_logic; -- 25MHz
        PS2CLK, PS2Data: in std_logic;

        ScanCode: out std_logic_vector(7 downto 0);
        OutputEnable: out std_logic
    );
end PS2Interface;

architecture PS2Interface of PS2Interface is
    type State is (stWaiting, stReading, stOutputing);
    signal CurS: State;
    signal FilteredPS2CLK: std_logic;

    signal DataRegister: std_logic_vector(8 downto 0);
    signal InternOutputEnable: std_logic;
begin
    process(CLK)
        variable CLKRegister: std_logic_vector(8 downto 0);
    begin
        if CLK'event and CLK = '1' then
            CLKRegister(7 downto 0) := CLKRegister(8 downto 1);
            CLKRegister(8) := PS2CLK;
            if CLKRegister(7 downto 0) = "11111111" then
                FilteredPS2CLK <= '1';
            end if;
            if CLKRegister(7 downto 0) = "00000000" then
                FilteredPS2CLK <= '0';
            end if;
        end if;
    end process;

    process(FilteredPS2CLK)
        variable DataCounter: integer range 0 to 8;
    begin
        if FilteredPS2CLK'event and FilteredPS2CLK = '1' then
            case CurS is
            when stWaiting =>
                if PS2Data = '0' then
                    CurS <= stReading;
                    DataCounter := 0;
                end if;
            when stReading =>
                if DataCounter = 8 then
                    CurS <= stOutputing;
                else
                    DataCounter := DataCounter + 1;
                    DataRegister(7 downto 0) <= DataRegister(8 downto 1);
                    DataRegister(8) <= PS2Data;
                end if;
            when stOutputing =>
                CurS <= stWaiting;
            end case;
        end if;
    end process;

    process(CurS)
    begin
        case CurS is
        when stOutputing =>
            InternOutputEnable <= '1';
        when others =>
            InternOutputEnable <= '0';
        end case;
    end process;

    process(CLK)
    begin
        if CLK'event and CLK = '1' then
            if InternOutputEnable = '1' then
                ScanCode <= DataRegister(8 downto 1);
            end if;
        end if;
    end process;
    OutputEnable <= InternOutputEnable;
end PS2Interface;
