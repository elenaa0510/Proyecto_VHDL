
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_debounce is
end tb_debounce;

architecture Behavioral of tb_debounce is
--declaracion de señales
    signal CLK            : std_logic := '0';
    signal RESET          : std_logic := '1';
    signal BOTON_ENTRADA  : std_logic := '0';
    signal BOTON_SALIDA   : std_logic;


begin
--instanciacion del componente 
   UUT: entity work.debounce
        port map (
            CLK           => CLK,
            RESET         => RESET,
            BOTON_ENTRADA => BOTON_ENTRADA,
            BOTON_SALIDA  => BOTON_SALIDA
        );
    
  clk_process: process
    begin
        CLK <= '0';
        wait for 5 ns;

        CLK <= '1';
        wait for 5 ns;

    end process;

  stim_proc: process
    begin
        -- Inicializacion de señales
        RESET <= '1';
        BOTON_ENTRADA <= '0';
        wait for 20 ns;
--TEST 01: Comprobacion del reset 
--cuando se active el reset debe ponerse el contador, los flipflops y la salida del boton a 0
        
        BOTON_ENTRADA <= '1';--la entrada a 1
        wait for 2 ns;
        
        RESET <= '0';--activamos el reset a nivel bajo 
        wait for 1 ns;
        
        assert BOTON_SALIDA = '0'--comprobamos la salida a 0 
        report "TEST 01 FAIL: La salida no se pone a cero con RESET"
        severity error;

        report "TEST 01 OK: El reset pone la salida a cero"
        severity note;

    -- Desactivamos el reset para continuar con los siguientes tests
           RESET <= '1';
           BOTON_ENTRADA <= '0';
           wait until rising_edge(CLK);
           wait for 1 ns;


       

        wait;

    end process;

end Behavioral;
