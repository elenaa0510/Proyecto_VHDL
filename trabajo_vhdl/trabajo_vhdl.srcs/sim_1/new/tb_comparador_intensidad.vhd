library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_comparador_intensidad is
end tb_comparador_intensidad;

architecture test of tb_comparador_intensidad is

component comparador_intensidad
   Port (
       RESET     : in  STD_LOGIC;
       PWM_COUNT : in  STD_LOGIC_VECTOR(3 downto 0);
       DUTY_IN   : in  STD_LOGIC_VECTOR(3 downto 0);
       PWM_OUT   : out STD_LOGIC
   );
end component;

constant delay : time := 10 ns;

--entradas
signal RESET     : STD_LOGIC := '0';
signal PWM_COUNT : STD_LOGIC_VECTOR(3 downto 0) := "0000";
signal DUTY_IN   : STD_LOGIC_VECTOR(3 downto 0) := "0000";
--salidas
signal PWM_OUT   : STD_LOGIC;

begin

uut: comparador_intensidad
   port map (
    RESET     => RESET,
    PWM_COUNT => PWM_COUNT,
    DUTY_IN   => DUTY_IN,
    PWM_OUT   => PWM_OUT
  );

stim_gen: process
begin

 -- Comprobacion del reset
 RESET <= '0';
 PWM_COUNT <= "0010";
 DUTY_IN <= "1000";
 wait for delay;

 assert PWM_OUT = '0'
     report "[ERROR]: PWM_OUT debe ser 0 durante el reset"
     severity failure;

 -- Activacion del reset
 RESET <= '1';

 -- Comprobacion cuando PWM_COUNT es menor que DUTY_IN
 PWM_COUNT <= "0010";
 DUTY_IN <= "1000";
 wait for delay;

assert PWM_OUT = '1'
 report "[ERROR]: PWM_OUT debe ser 1 cuando PWM_COUNT < DUTY_IN"
 severity failure;

  -- Comprobacion cuando ambos valores son iguales
 PWM_COUNT <= "0101";
 DUTY_IN <= "0101";
 wait for delay;

 assert PWM_OUT = '0'
     report "[ERROR]: PWM_OUT debe ser 0 cuando los valores sean ="
    severity failure;

 -- Comprobacion cuando PWM_COUNT es mayor que DUTY_IN
 PWM_COUNT <= "1000";
 DUTY_IN <= "0010";
 wait for delay;

 assert PWM_OUT = '0'
     report "[ERROR]: PWM_OUT debe ser 0 cuando PWM_COUNT > DUTY_IN"
     severity failure;

 -- Comprobacion del valor mínimo
 PWM_COUNT <= "0000";
 DUTY_IN <= "0001";
 wait for delay;

 assert PWM_OUT = '1'
     report "[ERROR]: PWM_OUT debe ser 1 cuando PWM_COUNT es 0 y DUTY_IN es 1"
     severity failure;

 -- Comprobacion del valor máximo
 PWM_COUNT <= "1111";
 DUTY_IN <= "1111";
 wait for delay;

 assert PWM_OUT = '0'
     report "[ERROR]: PWM_OUT debe ser 0 cuando los valores son 15"
     severity failure;

 assert false
     report "[OKEY]: simulacion completa"
     severity failure;

    end process;

end test;