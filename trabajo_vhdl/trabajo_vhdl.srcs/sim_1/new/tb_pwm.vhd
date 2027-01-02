
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_PWM is
end tb_PWM;

architecture test of tb_PWM is

component PWM
    Port (
        CLK     : in  STD_LOGIC;
        RESET   : in  STD_LOGIC;
        DUTY_IN : in  STD_LOGIC_VECTOR(3 downto 0);
        PWM_OUT : out std_logic
     );
end component;

 constant clk_period : time := 10 ns;
 constant delay      : time := 1 ns; -- para que las señales se cmabien correctamente

--entradas
signal CLK     : STD_LOGIC := '0';
signal RESET   : STD_LOGIC := '0';
signal DUTY_IN : STD_LOGIC_VECTOR(3 downto 0) := "0000";
--salidas
signal PWM_OUT : STD_LOGIC;

begin

 utt: PWM
   port map (
        CLK     => CLK,
        RESET   => RESET,
        DUTY_IN => DUTY_IN,
        PWM_OUT => PWM_OUT
   );

 -- Generacion reloj
 clk_gen: process
  begin
     CLK <= '0';
     wait for clk_period / 2;

     CLK <= '1';
     wait for clk_period / 2;
 end process;

stim_gen: process
begin

-- TEST 01: Comprobacion reset
-- se activa reset a nivel bajo y se comprueba que la salida
-- PWM_OUT permanece a cero

    RESET <= '0';
    DUTY_IN <= "1000";

    wait for 2 * clk_period;
    wait for delay;

    assert PWM_OUT = '0'
        report "TEST 01: PWM_OUT no permanece a 0 en el reset"
        severity failure;

-- TEST 02: comprobacion con DUTY_IN = 0
-- se desactiva el reset y se establece DUTY_IN a cero
-- Se comprueba que la salida PWM_OUT permanece a cero
-- independiente del valor del contador

    wait until falling_edge(CLK);
    RESET <= '1';
    DUTY_IN <= "0000";

    wait for delay;
    
    assert PWM_OUT = '0'
        report "TEST 02: PWM_OUT no permanece en 0 cuando DUTY_IN es 0"
        severity failure;

-- TEST 03: Comprobacion con DUTY_IN = 15
-- dr establece DUTY_IN a 15 y se espera a que el contador avance
-- con los pulsos de habilitacion del divisor
-- se comprueba que PWM_OUT se activa cuando el contador interno del PWM =0

    DUTY_IN <= "1111";

    wait for 66670 * clk_period;
    wait for delay;
    
    assert PWM_OUT = '1'
        report "TEST 03: PWM_OUT no se activa con DUTY_IN es 15"
        severity failure;

-- TEST 04: Comprobacion con DUTY_IN = 5
    DUTY_IN <= "0101";

    wait for delay;

    assert PWM_OUT = '1'
        report "TEST 04: PWM_OUT no se activa con DUTY_IN es 5"
        severity failure;

-- FIN DEL TESTBENCH
    assert false
        report "[OKEY]: simulacion completada"
        severity failure;
 
    end process;

end test;
