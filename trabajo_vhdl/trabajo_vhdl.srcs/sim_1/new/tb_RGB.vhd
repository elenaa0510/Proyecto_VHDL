----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02.01.2027 12:04:42
-- Design Name: 
-- Module Name: tb_RGB - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

entity tb_RGB is
--  Port ( );
end tb_RGB;

architecture Behavioral of tb_RGB is
    constant clk_period : time := 10 ns;
    component RGB is 
        port(
        CLK :in std_logic;
        RESET :in std_logic;
        ENABLE :in std_logic;--salida de la mauqina de estados color
        INC :in std_logic;--salida del acondicionador de botones up
        DEC :in std_logic;--salida del acondicionador de botones down
        COUNT_OUT :out std_logic_vector(3 downto 0)--grado de instensidad del brillo que se le pasa al pwm
        );
    end component;
    signal clk : std_logic;
    signal reset : std_logic;
    signal enable : std_logic;
    signal inc : std_logic;
    signal dec : std_logic;
    signal count_out : std_logic_vector(3 downto 0);
begin

    uut: RGB
        port map(
            CLK =>clk,
            RESET => reset,
            ENABLE =>enable,
            INC =>inc,
            DEC =>dec,
            COUNT_OUT => count_out
        );
    clk_process: process
    begin
        clk <= '0';
        wait for clk_period / 2;
        clk <= '1';
        wait for clk_period / 2;
    end process;

    stim_proc: process
    begin    
-- TEST 01: Comprobacion del reset inicial (activo a nivel bajo)
-- se mantiene RESET a '0' y se comprueba que COUNT_OUT permanece en 0000
        reset <= '0';
        enable <= '0';
        inc <='0';
        dec <='0';
        wait for 1 ns;
        assert(count_out ="0000")
            report "TEST 01: COUNT_OUT no permanece a 0000 en el reset inicial"
            severity failure;
    -- TEST 02: Comprobacion con ENABLE = '0'
    -- se desactiva el reset y se pulsa INC y DEC con ENABLE desactivado
    -- se comprueba que la salida COUNT_OUT permanece sin cambios en 0000
        wait until falling_edge(clk);
        reset <= '1';
        inc   <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;
    
        assert (count_out = "0000")
            report "TEST 02: COUNT_OUT cambio con ENABLE = '0' e INC = '1'"
            severity failure;
    
        wait until falling_edge(clk);
        inc <= '0';
        dec <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;
    
        assert (count_out = "0000")
            report "TEST 02: COUNT_OUT cambio con ENABLE = '0' y DEC = '1'"
            severity failure;    
-- TEST 03: Incremento normal de 0 a 15 y saturacion superior
-- se activa ENABLE e INC y se comprueba cada valor hasta 15
-- cuando se incrementa estando en 15 se comprueba que no se desborda
        wait until falling_edge(clk);
        enable <= '1';
        inc    <= '1';
        dec    <= '0';

        for i in 1 to 15 loop
            wait until rising_edge(clk);
            wait for 1 ns;
            assert (count_out = std_logic_vector(to_unsigned(i, 4)))
                report "TEST 03: Fallo al incrementar a " 
                severity failure;
        end loop;

        wait until rising_edge(clk);
        wait for 1 ns;
        assert (count_out = "1111")
            report "TEST 03: Saturacion superior fallida (desbordo desde 15)"
            severity failure;    
-- TEST 04: Pulsacion simultanea de INC y DEC
-- estando en 15, se activan INC y DEC a la vez
-- se comprueba que COUNT_OUT se mantiene en 15
        wait until falling_edge(clk);
        inc <= '1';
        dec <= '1';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert (count_out = "1111")
            report "TEST 04: COUNT_OUT cambio con INC='1' y DEC='1' simultaneos"
            severity failure;  
-- TEST 05: Comprobacion del reset asincrono
-- estando en 15, se baja RESET a '0' sin esperar flanco de subida de CLK
-- se comprueba que COUNT_OUT vuelve inmediatamente a 0000
        wait until falling_edge(clk);
        inc   <= '0';
        dec   <= '0';
        reset <= '0';
        wait for 1 ns;

        assert (count_out = "0000")
            report "TEST 05: El reset NO es asincrono (no volvio a 0000 antes del flanco de reloj)"
            severity failure;
-- TEST 06: Saturacion inferior en 0
-- se desactiva el reset y se pulsa DEC estando en 0
-- se comprueba que no desborda a 15
        wait until falling_edge(clk);
        reset <= '1';
        dec   <= '1';
        inc   <= '0';
        wait until rising_edge(clk);
        wait for 1 ns;

        assert (count_out = "0000")
            report "TEST 06: Saturacion inferior fallida (desbordo desde 0)"
            severity failure;
-- TEST 07: Se comprueba el funcionamiento normal 
-- prueba: se incrementa hasta 3 y luego se decrementa paso a paso hasta 0
        wait until falling_edge(clk);
        inc <= '1';
        dec <= '0';
        for i in 1 to 3 loop
            wait until rising_edge(clk);
            wait for 1 ns;
        end loop;

        assert (count_out = "0011")
            report "TEST 07: No llego a 3 antes de probar el decremento"
            severity failure;

        wait until falling_edge(clk);
        inc <= '0';
        dec <= '1';
        for i in 2 downto 0 loop
            wait until rising_edge(clk);
            wait for 1 ns;
            assert (count_out = std_logic_vector(to_unsigned(i, 4)))
                report "TEST 07: Fallo al decrementar a " 
                severity failure;
        end loop;

        report "FIN: Todos los tests (TEST 01 a TEST 07) de RGB pasados correctamente"
            severity note;
        wait;       
    end process;
end Behavioral;
