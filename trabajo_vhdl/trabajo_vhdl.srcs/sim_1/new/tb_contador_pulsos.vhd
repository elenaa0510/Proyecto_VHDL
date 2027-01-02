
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

        -- Comprobacion reset
        RESET <= '0';
        wait for 2 * clk_period;
        wait for delay;

        assert COUNT_OUT = "0000"
            report "[ERROR]: COUNT_OUT debe ser 0 en reset"
            severity failure;

        -- Desactivacion reset
        wait until falling_edge(CLK);
        RESET <= '1';

        -- Comprobacion CE a 0
        wait until rising_edge(CLK);
        wait for delay;

        assert COUNT_OUT = "0000"
            report "[ERROR]: COUNT_OUT debe mantenerse en 0 cuando CE es 0"
            severity failure;

        -- comprobacion de CE a 1
        wait until falling_edge(CLK);
        CE <= '1';

        -- Comprobacion del incremento de 0 a 5
        for i in 1 to 5 loop
            wait until rising_edge(CLK);
            wait for delay;

            assert COUNT_OUT = std_logic_vector(to_unsigned(i, 4))
                report "[ERROR]: Valor incorrecto"
                severity failure;
        end loop;

        -- Desactivacion de CE
        wait until falling_edge(CLK);
        CE <= '0';

        -- Comprobacion del contador mantiene valor
        for i in 1 to 2 loop
            wait until rising_edge(CLK);
            wait for delay;

            assert COUNT_OUT = "0101"
                report "[ERROR]: Contador debe mantener su valor cuando CE es 0"
                severity failure;
        end loop;

        -- Reactivacion de CE
        wait until falling_edge(CLK);
        CE <= '1';

        -- Comprobacion del incremento a 14 y vuelta a 0
        for i in 6 to 15 loop
            wait until rising_edge(CLK);
            wait for delay;

            assert COUNT_OUT = std_logic_vector(to_unsigned(i mod 15, 4))
                report "[ERROR]: Valor incorrecto y error al reiniciar"
                severity failure;
        end loop;

        assert false
            report "[OKEY]: simulacion terminada"
            severity failure;

    end process;

end test;
