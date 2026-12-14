----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 17.11.2026 16:17:55
-- Design Name: 
-- Module Name: debounce - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity debounce is
    Port (
        CLK : in std_logic;
        RESET : in std_logic;
        BOTON_ENTRADA : in std_logic;
        BOTON_SALIDA : out std_logic 
     );
end debounce;

architecture Behavioral of debounce is
 --contamos hasta 1.000.000 de ciclos de reloj
    constant MAX_COUNT : integer := 1000000;
    signal count       : integer range 0 to MAX_COUNT := 0;
    signal flipflops   : std_logic_vector(1 downto 0) := "00"; 
    signal debounced   : std_logic := '0';
begin
    BOTON_SALIDA <= debounced;
    process(CLK, RESET)
    begin
        if RESET = '0' then
            count<=0;
            flipflops<="00";
            debounced<='0';
        elsif rising_edge(CLK) then
            flipflops <=flipflops(0) & BOTON_ENTRADA;
            if (flipflops(0) /= debounced) then
                if count < MAX_COUNT then
                    count <= count + 1;
                else
                    -- Si pasa el tiempo requerido, aceptamos el nuevo valor
                    debounced <= flipflops(0);
                    count <= 0;
                end if;
            else
                -- Si se mantiene estable, reseteamos el contador
                count <= 0;
            end if;
        end if;
    end process;
end Behavioral;
