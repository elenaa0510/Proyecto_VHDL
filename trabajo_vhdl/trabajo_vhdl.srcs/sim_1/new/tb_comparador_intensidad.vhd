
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

constant delay : time := 10 ns; --para darle tiempo a las señales a cambiar correctamente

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

-- TEST 01: Comprobacion del reset
-- se mantiene el reset a nivel bajo y se comprueba que la salida 
-- PWM_out permanece a cero, independiente de las entradas
   
 RESET <= '0';
 PWM_COUNT <= "0010";
 DUTY_IN <= "1000";

 wait for delay;

 assert PWM_OUT = '0'
     report "TEST 01: PWM_OUT no permanece a cero durante el reset"
     severity failure;

-- TEST 02: Comprobacion cuando PWM_COUNT < DUTY_IN
-- se desactiva el reseet y se comprueba que la salida se pone
-- a uno cuando PMW_COUNT es menor que DUTY_IN

 RESET <= '1';
 PWM_COUNT <= "0010";
 DUTY_IN <= "1000";

 wait for delay;

assert PWM_OUT = '1'
 report "TEST 02: PWM_OUT no se activa cuando PWM_COUNT < DUTY_IN"
 severity failure;

-- TEST 03: Comprobacion PWM_COUNT = DUTY_IN
-- se comprueba que la salida permanece a cero cuando ambas
-- entradas tienen el mismo valor

 PWM_COUNT <= "0101";
 DUTY_IN <= "0101";

 wait for delay;

 assert PWM_OUT = '0'
   report "TEST 03: PWM_OUT no se desactiva cuando las entradas son iguales"
   severity failure;

-- TEST 04: Comprobacion PWM_COUNT > DUTY_IN
-- se comprueba que la salida permanece a cero cuando
-- PWM es mayor que DUTY_IN

 PWM_COUNT <= "1000";
 DUTY_IN <= "0010";

 wait for delay;

 assert PWM_OUT = '0'
     report "TEST 04: PWM_OUT no se desactiva cuando PWM_COUNT > DUTY_IN"
     severity failure;

-- TEST 05: Comprobacion del valor minimo
-- se comprueba que cuando PMW_COUNT vale cero y DURY_IN vale uno
-- la salida PWM_OUT se activa

 PWM_COUNT <= "0000";
 DUTY_IN <= "0001";

 wait for delay;

 assert PWM_OUT = '1'
     report "TEST 05: PWM_OUT no se activa con PWM_COUNT = 0"
     severity failure;

--TEST 06: Comprobacion del valor maximo
-- se comprueba que cuando ambas entradas valen 15
-- la salida PWM_OUT permanece a cero al ser iguales

 PWM_COUNT <= "1111";
 DUTY_IN <= "1111";

 wait for delay;

 assert PWM_OUT = '0'
     report "TEST 06: PWM_OUT no se desactiva con ambas entradas a 15"
     severity failure;

-- FIN DEL TESTBENCH
 assert false
     report "[OKEY]: simulacion completa"
     severity failure;

    end process;

end test;
