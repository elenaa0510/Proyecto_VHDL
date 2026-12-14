
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.std_logic_unsigned.ALL;
use IEEE.NUMERIC_STD.ALL;

entity counter is
    Port ( 
        clk   : in std_logic;
        CE    : in std_logic;
        reset : in std_logic;
        code  : out std_logic_vector(3 downto 0)
    );
end counter;

architecture Behavioral of counter is
    signal count_reg : std_logic_vector(3 downto 0) := (others => '0');
begin
    process(clk, reset)
    begin
        if reset = '0' then
           count_reg <= (others => '0');
        elsif rising_edge(clk) then
            if CE = '1' then
                if count_reg = "1001" then
                   count_reg <= "0000";
                else
                  count_reg <= count_reg + 1;
                end if;
          end if;
        end if;
    end process;
    code <= count_reg;
end Behavioral;
