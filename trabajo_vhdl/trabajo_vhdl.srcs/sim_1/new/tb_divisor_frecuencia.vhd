
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--he utiliozado como plantilla el ejemplo ffjk de moodle

entity tb_divisor_frecuencia is
end tb_divisor_frecuencia;

architecture test of tb_divisor_frecuencia is

component divisor_de_frecuencia
    port (
        CLK : in std_logic;
        RESET : in std_logic;
        CE : out std_logic 
    );
end component;

constant clk_period : time := 10 ns; -- reloj de 100MHz
constant delay : time := 1 ns; -- esperar un poco para que las señales puedan actualizarse

--entradas
signal CLK : std_logic := '0';
signal RESET : std_logic := '0';

--salidas
signal CE : std_logic;

begin

    uut: divisor_de_frecuencia
        port map (
            CLK => CLK,
            RESET => RESET,
            CE => CE
        );
        
 -- generacion del reloj
 clk_gen: process
 begin
    CLK <= '0';
    wait for clk_period/2;
    
    CLK <= '1';
    wait for clk_period/2;
 end process;
 
 stim_gen: process
 begin
 
   --comprobacion reset
   RESET <= '0';
   wait for 2*clk_period;
   wait for delay;
    
  assert CE = '0'
    report "[ERROR]: CE debe ser 0 en el reset"
    severity failure;
  
  --desactivar reset
  wait until falling_edge(CLK);
  RESET<= '1';
  
  -- esperar los 6666 flancos de subida
  --porque divisor - 1 = 6666 en la entity divisor_de_frecuencia
  for i in 1 to 6666 loop
    wait until rising_edge(CLK);
  end loop;
  
  wait for delay;
  
  --comprobacion CE activo
  assert CE = '1'
    report "[ERROR]: CE debe ser 1 despues de 6666 ciclos"
    severity failure;
    
  --esperar a otro flanco de subida
  wait until rising_edge(CLK);
  wait for delay;
  
  --comprobacion CE vuelve a 0
  assert CE = '0'
    report "[ERROR]: CE debe volver a 0"
    severity failure;
    
  assert false
    report "[OKEY]: simulacion terminada"
    severity failure;
    
  end process;

end test;
