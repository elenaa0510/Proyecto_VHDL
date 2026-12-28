----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.12.2026 13:34:18
-- Design Name: 
-- Module Name: tb_SYNCHRNZR - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;


entity tb_SYNCHRNZR is
end tb_SYNCHRNZR;

architecture Behavioral of tb_SYNCHRNZR is

--Declaracion de compoente y señales necesarias
    component SYNCHRNZR
        port (
            CLK      : in std_logic;
            ASYNC_IN : in std_logic;
            SYNC_OUT : out std_logic
        );
    end component;

    signal CLK      : std_logic := '0';
    signal ASYNC_IN : std_logic := '0';
    signal SYNC_OUT : std_logic;

    constant CLK_PERIOD : time := 10 ns;

begin

-- Instanciamos el sincronizador 
    UUT : SYNCHRNZR
        port map (
            CLK      => CLK,
            ASYNC_IN => ASYNC_IN,
            SYNC_OUT => SYNC_OUT
        );

-- Reloj que cambia cada 5ns
    CLK <= not CLK after CLK_PERIOD / 2;

    stim_proc : process
    begin

-- TEST 01: Entrada estable a cero

        ASYNC_IN <= '0'; --entrada de 0
        --esperamos 3 flancos ascendentes en el reloj 
        wait until rising_edge(CLK);
        wait until rising_edge(CLK);
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos 

        if SYNC_OUT = '0' then--si la salida es 0 
          report "TEST 01 OK: La salida se estabiliza a cero"
               severity note;
        else
          assert false
             report "TEST 01 FAIL: La salida no se estabiliza a cero"
                severity error;
        end if;
        wait;

    end process;

end Behavioral;