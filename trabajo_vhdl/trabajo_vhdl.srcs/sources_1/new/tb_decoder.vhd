----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.01.2027 12:59:45
-- Design Name: 
-- Module Name: tb_decoder - Behavioral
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


entity tb_decoder is
--  Port ( );
end tb_decoder;

architecture Behavioral of tb_decoder is
    component decoder is
        port(
            code : in std_logic_vector(3 downto 0);
            led : out std_logic_vector(6 downto 0)
        );
    end component;
    signal code : std_logic_vector(3 downto 0) := (others => '0');
    signal led : std_logic_vector (6 downto 0);
begin
    uut: decoder
        port map(
            code => code,
            led =>led
        );
    stimgen: process
    begin
    --Prueba de los dígitos--
        code <= "0000"; wait for 10 ns;
        assert (led = "0000001")
            report "ERROR en digito 0: salida inesperada" severity error;

        code <= "0001"; wait for 10 ns;
        assert (led = "1001111")
            report "ERROR en digito 1: salida inesperada" severity error;

        code <= "0010"; wait for 10 ns;
        assert (led = "0010010")
            report "ERROR en digito 2: salida inesperada" severity error;

        code <= "0011"; wait for 10 ns;
        assert (led = "0000110")
            report "ERROR en digito 3: salida inesperada" severity error;

        code <= "0100"; wait for 10 ns;
        assert (led = "1001100")
            report "ERROR en digito 4: salida inesperada" severity error;
        
        code <= "0101"; wait for 10 ns;
        assert (led = "0100100")
            report "ERROR en digito 5: salida inesperada" severity error;

        code <= "0110"; wait for 10 ns;
        assert (led = "0100000")
            report "ERROR en digito 6: salida inesperada" severity error;

        code <= "0111"; wait for 10 ns;
        assert (led = "0001111")
            report "ERROR en digito 7: salida inesperada" severity error;

        code <= "1000"; wait for 10 ns;
        assert (led = "0000000")
            report "ERROR en digito 8: salida inesperada" severity error;

        code <= "1001"; wait for 10 ns;
        assert (led = "0000100")
            report "ERROR en digito 9: salida inesperada" severity error;
            
        report "OK: Prueba de digitos completada" severity note;
        
        --Prueba de letras en hexadecimal A-F
        code <= "1010"; wait for 10 ns;
        assert (led = "0001000")
            report "ERROR en digito A: salida inesperada" severity error;

        code <= "1011"; wait for 10 ns;
        assert (led = "1100000")
            report "ERROR en digito b: salida inesperada" severity error;

        code <= "1100"; wait for 10 ns;
        assert (led = "0110001")
            report "ERROR en digito C: salida inesperada" severity error;

        code <= "1101"; wait for 10 ns;
        assert (led = "1000010")
            report "ERROR en digito d: salida inesperada" severity error;

        code <= "1110"; wait for 10 ns;
        assert (led = "0110000")
            report "ERROR en digito E: salida inesperada" severity error;

        code <= "1111"; wait for 10 ns;
        assert (led = "0111000")
            report "ERROR en digito F: salida inesperada" severity error;

        report "FIN: Todos los tests de decoder (0-F) pasados correctamente" severity note;
        wait;
    end process;
end Behavioral;
