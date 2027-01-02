
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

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

constant clk_period : time := 10 ns;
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
 
--TEST 01: comprobacion reset
-- se activa reset a nivel bajo y se comprueba que la señal
-- ce permanece desactivada durante el reset
     
   RESET <= '0';
   wait for 2*clk_period;
    
  assert CE = '0'
    report "TEST 01: CE debe ser 0 en el reset"
    severity failure;
  
-- TEST 02: desactivar reset
-- se desactiva reset poniendolo a nivel alto para que
-- el contador empiece a contar

  wait until falling_edge(CLK);
  RESET<= '1';
  
-- TEST 03: comprobar la division de frecuencia
-- se esperan los 6666 flancos de subida para comprobar
-- que ce se activa cuando el contador interno alcanza 6666
-- 6666 porque divisor - 1 = 6666 declarado en la entidad

  for i in 1 to 6666 loop
    wait until rising_edge(CLK);
  end loop;
  
  wait for delay;
  
  assert CE = '1'
    report "TEST 03: CE no se ha activado despues de 6666 ciclos"
    severity failure;
    
-- TEST 04: comprobacion del reinicio del contador
-- se espera otro flanco de subida para comprobar que el contador
-- vuelve a cero y que CE se desactiva

  wait until rising_edge(CLK);
  wait for delay;
  
  assert CE = '0'
    report "TEST 04: CE no se desactiva despues del reinicio"
    severity failure;

-- FIN DEL TESTBECH
  assert false
    report "[OKEY]: simulacion terminada"
    severity failure;
    
  end process;

end test;
