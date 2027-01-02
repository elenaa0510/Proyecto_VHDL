----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.01.2027 13:40:31
-- Design Name: 
-- Module Name: tb_display7seg - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

entity tb_display7seg is
--  Port ( );
end tb_display7seg;

architecture Behavioral of tb_display7seg is
constant clk_period : time := 10ns;
constant t_refresh : time := 1 ms;    
    component display_7seg is
        Port (
            CLK : in std_logic ;
            RESET: in std_logic ;
            BRILLO_R : in  std_logic_vector(3 downto 0);
            BRILLO_G : in  std_logic_vector(3 downto 0);
            BRILLO_B : in  std_logic_vector(3 downto 0);
            AN: out std_logic_vector(7 downto 0); --PORQ SON ANODO COMUN
            SEGMENTO : out std_logic_vector (6 downto 0)
         );
    end component;
    signal clk      : std_logic;
    signal reset    : std_logic;
    signal brillo_r : std_logic_vector(3 downto 0);
    signal brillo_g : std_logic_vector(3 downto 0); 
    signal brillo_b : std_logic_vector(3 downto 0); 
    signal an       : std_logic_vector(7 downto 0);
    signal segmento : std_logic_vector(6 downto 0);

begin
    uut: display_7seg
        port map(
            CLK        => clk,
            RESET      => reset,
            BRILLO_R   => brillo_r,
            BRILLO_G   => brillo_g,
            BRILLO_B   => brillo_b,
            AN         => an,
            SEGMENTO   => segmento
        );
----------------------------------------------------
--------------Generación de reloj de 100MHz---------
clk_process: process
begin
    clk <= '0';
    wait for clk_period /2;
    clk <='1';
    wait for clk_period/2;
end process;
----------Comprobación que vuelve al estado cero cuando se pulsa el reset-------
stim_proc: process
begin
--le doy valores a cada brillo para distinguir cada color en segmento
    brillo_b <= "0001";
    brillo_g <= "0010";
    brillo_r <= "0011";
--reset inicial    
    reset <= '0';
    wait for 1 ns;
    assert(an ="11111110")
        report "ERROR: El reset inicial no puso AN en 11111110 de forma asincrona" severity error;
--comprobamos que mientras el reloj avanza no se modifica nada con reset =0   
    wait until rising_edge(clk);
    wait until falling_edge(clk);
    assert (an = "11111110")
        report "ERROR: Mientras RESET='0', el display cambio al llegar un flanco de reloj" severity error;    
    reset <= '1';
    wait for t_refresh + clk_period;
    assert(an = "11111101")
        report "ERROR: Tras 1 ms deberia estar en AN1 (Verde)" severity error;
    assert (segmento = "0010010")
        report "ERROR: En AN1 SEGMENTO deberia valer '2'" severity error;
--comprobación de reset asíncrono antes de que llegue el rising_edge    
    wait until falling_edge(clk);
    reset <= '0';
    wait for 1 ns; -- NO ha habido ningun rising_edge(CLK) todavia

    assert (an = "11111110")
        report "ERROR: El reset NO es asincrono (no volvio a AN0 antes del flanco de reloj)" severity error;
    assert (segmento = "1001111")
        report "ERROR: Tras reset asincrono SEGMENTO no volvio a '1' (BRILLO_B)" severity error;

    wait until rising_edge(clk);
    wait for 1 ns;
    assert (an = "11111110")
        report "ERROR: El reset no mantiene AN0 al llegar un flanco de subida" severity error;

    report "OK: Reset asincrono verificado correctamente" severity note;
--prueba de todo el ciclo    
    reset <= '1';

        -- AN1 (Verde = 2 -> "0010010")
        wait for t_refresh + clk_period;
        assert (an = "11111101")
            report "ERROR ciclo completo: fallo al pasar a AN1 (Verde)" severity error;
        assert (segmento = "0010010")
            report "ERROR ciclo completo: SEGMENTO incorrecto en AN1" severity error;

        -- AN2 (Rojo = 3 -> "0000110")
        wait for t_refresh;
        assert (an = "11111011")
            report "ERROR ciclo completo: fallo al pasar a AN2 (Rojo)" severity error;
        assert (segmento = "0000110")
            report "ERROR ciclo completo: SEGMENTO incorrecto en AN2" severity error;

        -- Vuelta a AN0 (Azul = 1 -> "1001111")
        wait for t_refresh;
        assert (an = "11111110")
            report "ERROR ciclo completo: no ha vuelto a AN0 (Azul)" severity error;
        assert (segmento = "1001111")
            report "ERROR ciclo completo: SEGMENTO incorrecto al volver a AN0" severity error;

        report "FIN: Todos los tests de display_7seg pasados correctamente" severity note;
    wait;
end process;
end Behavioral;
