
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

constant clk_period : time := 10 ns;
constant delay : time := 1 ns;

--entradas
signal CLK : std_logic := '0';
signal RESET : std_logic := '0';

--salidas
signal CE : std_logic;

begin


end test;
