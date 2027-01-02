
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_contador_pulsos is
end tb_contador_pulsos;

architecture test of tb_contador_pulsos is

    component contador_pulsos
        Port (
            CLK       : in  STD_LOGIC;
            RESET     : in  STD_LOGIC;
            CE        : in  STD_LOGIC;
            COUNT_OUT : out STD_LOGIC_VECTOR(3 downto 0)
        );
    end component;

    constant clk_period : time := 10 ns;
    constant delay      : time := 1 ns;

--entradas
    signal CLK       : STD_LOGIC := '0';
    signal RESET     : STD_LOGIC := '0';
    signal CE        : STD_LOGIC := '0';
--salidas
    signal COUNT_OUT : STD_LOGIC_VECTOR(3 downto 0);

begin

    utt: contador_pulsos
        port map (
            CLK       => CLK,
            RESET     => RESET,
            CE        => CE,
            COUNT_OUT => COUNT_OUT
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
-- Se activa RESET a nivel bajo y se comprueba el contador
-- se inicializa correctamente a cero
        
        RESET <= '0';
        wait for 2 * clk_period;
        wait for delay;

        assert COUNT_OUT = "0000"
            report "TEST 01: el contador no se ha inicializado a cero"
            severity failure;

-- TEST 02: Contador con CE desactivado
-- se desactiva el reset y se comprueba que el contador permanece
-- a cero cuando CE está a nivel bajo, aunque haya flancos de reloj

        wait until falling_edge(CLK);
        RESET <= '1';

        wait until rising_edge(CLK);
        wait for delay;

        assert COUNT_OUT = "0000"
            report "TEST 02: el contador ha incrementado con CE desactivado"
            severity failure;

-- TEST 03: incremento del contador
-- se activa CE y se comprueba que el contador incrementa una
-- unidad en cada flanco de subida del reloj

        wait until falling_edge(CLK);
        CE <= '1';

        for i in 1 to 5 loop
            wait until rising_edge(CLK);
            wait for delay;

            assert COUNT_OUT = std_logic_vector(to_unsigned(i, 4))
                report "TEST 03: El incremento del contador es incorrecto"
                severity failure;
        end loop;

-- TEST 04: Pausa del contador
-- se desactiva CE y se comprueba que el contador mantiene
-- el íltimo valor alcanzado, que lo he definido en 5

        wait until falling_edge(CLK);
        CE <= '0';

        for i in 1 to 2 loop
            wait until rising_edge(CLK);
         end loop;

        wait for delay;

        assert COUNT_OUT = "0101"
            report "TEST 04: El contador no mantiene su valor cuando CE es 0"
            severity failure;
       
-- TEST 05: seguir con la cuenta y y volver al inicio
-- se vuelve a activar CE y se comprueba que el contador continua
-- desde 5 hasta 14 y vuelve a cero en el siguiente flanco

        wait until falling_edge(CLK);
        CE <= '1';

        for i in 6 to 15 loop
            wait until rising_edge(CLK);
            wait for delay;

            assert COUNT_OUT = std_logic_vector(to_unsigned(i mod 15, 4))
                report "TEST 05: el contador no se reinicia de manera correcta"
                severity failure;
        end loop;

-- FIN DEL TESTBENCH
        assert false
            report "[OKEY]: simulacion terminada"
            severity failure;

    end process;

end test;
