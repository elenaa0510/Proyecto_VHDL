----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 12:54:14
-- Design Name: 
-- Module Name: divisor_de_frecuencia - Behavioral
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

entity divisor_de_frecuencia is
    Port ( 
    CLK :in std_logic;
    RESET :in std_logic;
    CE :out std_logic--indica cuantos pulsos debe tener para intensidad
    );
end divisor_de_frecuencia;

architecture Behavioral of divisor_de_frecuencia is
    constant divisor : integer :=6667;--constante necesaria para la division del ciclo: frecuencia de reloj/frecuencia PWM(1kHz)x numero de divisiones (15), y cada 'divisor' ciclos del reloj se avanza el contador
    signal contador:integer range 0 to divisor-1 :=0;--almacena el numero de ciclos transcurridos 

begin
    process (CLK,RESET)
    begin
    --reset activo a nivel ajo y asincrono
        if RESET = '0' then
            contador <= 0;
            elsif rising_edge(CLK) then--si hay flanco positivo en el reloj de la FPGA
          
            if contador = divisor-1 then
                contador <= 0;--contador ciclico
            else
                contador <= contador + 1;--ocurre en cada ciclo de reloj 
            end if;
        end if;
    end process;
     -- Pulso de habilitacion de un ciclo de reloj
    CE <= '1' when contador = DIVISOR-1
                   and RESET = '1'
          else '0';
end Behavioral;
