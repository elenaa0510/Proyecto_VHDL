
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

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
