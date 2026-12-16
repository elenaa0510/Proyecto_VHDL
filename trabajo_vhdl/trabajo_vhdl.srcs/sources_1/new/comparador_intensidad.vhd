----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 16.12.2026 13:53:10
-- Design Name: 
-- Module Name: comparador_intensidad - Behavioral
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

entity comparador_intensidad is
  Port (
  RESET : in std_logic;
  PWM_COUNT : in std_logic_vector(3 downto 0);--salida del contador de pulsos
  DUTY_IN : in std_logic_vector(3 downto 0);--intensidad objetivo del RGB
  PWM_OUT : out std_logic--señal que se le manda al RGB (duracion que tiene que estar encendido)
   );
end comparador_intensidad;

architecture Dataflow of comparador_intensidad is
    
begin
--le asignamos un 1 a la salida no estemos reseteando, y el pulso en el que estemos sea menor que la intensidad que queremos del rgb
PWM_OUT <= '1' when (RESET = '1') and
                        (unsigned(PWM_COUNT) < unsigned(DUTY_IN))
               else '0';

end Dataflow;
