----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 10:42:32
-- Design Name: 
-- Module Name: RGB - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RGB is
    port(
    CLK :in std_logic;
    RESET :in std_logic;
    ENABLE :in std_logic;--salida de la mauqina de estados color
    INC :in std_logic;--salida del acondicionador de botones up
    DEC :in std_logic;--salida del acondicionador de botones down
    COUNT_OUT :out std_logic_vector(3 downto 0)--grado de instensidad del brillo que se le pasa al pwm
    );
    
end RGB;

architecture Behavioral of RGB is
    signal count_reg : unsigned(3 downto 0) := (others => '0');--registro del contador, representa numeros del 0 al 15

begin
    process(CLK,RESET)
    begin
 -- Reset activo a nivel bajo
        if RESET = '0' then
            count_reg <= (others => '0');

        elsif rising_edge(CLK) then

             if ENABLE = '1' then--esta es la variable COLOR que recibe como entrada la instancia del RGB

                -- Incrementar sin superar 15
                if INC = '1' and DEC = '0' then

                    if count_reg < 15 then--evita desbordamiento 
                        count_reg <= count_reg + 1;
                    end if;

                -- Decrementar sin bajar de 0
                elsif DEC = '1' and INC = '0' then

                    if count_reg > 0 then--evita desbordamiento 
                        count_reg <= count_reg - 1;
                    end if;

                end if;

            end if;

        end if;

    end process;

    -- Salida de intensidad del color
    COUNT_OUT <= std_logic_vector(count_reg);

end Behavioral;
