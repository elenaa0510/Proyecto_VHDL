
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
 constant delay      : time := 1 ns;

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

  -- Comprobacion reset
    RESET <= '0';
    DUTY_IN <= "1000";
    wait for 2 * clk_period;
    wait for delay;

  assert PWM_OUT = '0'
    report "[ERROR]: PWM_OUT debe ser 0 en el reset"
    severity failure;

 -- Desactivacion reset
  wait until falling_edge(CLK);
  RESET <= '1';

 -- Comprobacion con DUTY_IN = 0
   DUTY_IN <= "0000";
   wait for delay;

  assert PWM_OUT = '0'
        report "[ERROR]: PWM_OUT debe ser 0 cuando DUTY_IN es 0"
        severity failure;

 -- Comprobacion con DUTY_IN = 15
 DUTY_IN <= "1111";

 -- Esperamos a que el divisor genere CE
 wait for 66670 * clk_period;

 wait for delay;

  assert PWM_OUT = '1'
    report "[ERROR]: PWM_OUT debe ser 1 cuando DUTY_IN es 15 y PWM_COUNT es 0"
    severity failure;

  -- Comprobacion de un valor intermedio
     DUTY_IN <= "0101";
     wait for delay;

  assert PWM_OUT = '1'
    report "[ERROR]: PWM_OUT debe ser 1cuando PWM_COUNT es 0 y DUTY_IN es 5"
    severity failure;

  assert false
     report "[OKEY]: simulacion completada"
     severity failure;
 end process;

end test;
