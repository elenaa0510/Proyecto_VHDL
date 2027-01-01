
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity refresh_display is
  Port ( 
    CLK : in std_logic;
    RESET : in std_logic;  --activo a nivel bajo
    DIGIT_SEL : out integer range 0 to 2
  );
end refresh_display;

architecture Behavioral of refresh_display is
constant REFRESH_MAX : integer :=100000; --milisegundo por digito a 100Mhz
signal contador_sig : integer range 0 to REFRESH_MAX -1 := 0;
signal digit_sig : integer range 0 to 2 := 0;

begin

-- TEMPORIZADO PARA ALTERNAR ENTRE LOS 3 DISPLAYS
process(CLK, RESET)
    begin
        if RESET = '0' then
            contador_sig <= 0;
            digit_sig   <= 0;
        elsif rising_edge(CLK) then
            if contador_sig = REFRESH_MAX - 1 then
                contador_sig <= 0;
                if digit_sig = 2 then
                    digit_sig <= 0;
                else
                    digit_sig <= digit_sig + 1;
                end if;
            else
                contador_sig <= contador_sig + 1;
            end if;
        end if;
    end process; 
    
    DIGIT_SEL <= digit_sig;

end Behavioral;
