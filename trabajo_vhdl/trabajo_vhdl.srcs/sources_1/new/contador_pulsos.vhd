----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 13:33:13
-- Design Name: 
-- Module Name: contador_pulsos - Behavioral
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

entity contador_pulsos is
    Port (
    CLK :in std_logic;
    RESET : in std_logic;
    CE : in std_logic;--habilita incrementar el contador/salida del divisor de frecuencia
    COUNT_OUT : out std_logic_vector(3 downto 0)--valor actual de la cuenta
     );
end contador_pulsos;

architecture Behavioral of contador_pulsos is
    signal contador : unsigned(3 downto 0) := (others => '0');--almacena el valor actual de la cuenta
begin
    process(CLK,RESET)
    begin
    if RESET = '0' then
            contador <= (others => '0');

        elsif rising_edge(CLK) then

            if CE = '1' then--si hay flanco de reloj y ademas tenemos habilitacion increentamos el contador

                if contador = 14 then--logica del contador ciclico
                    contador <= (others => '0');
                else
                    contador <= contador + 1;
                end if;

            end if;

        end if;
    end process;
 COUNT_OUT <= std_logic_vector(contador);
 
end Behavioral;
