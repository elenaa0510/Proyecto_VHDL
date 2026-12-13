----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 10:38:45
-- Design Name: 
-- Module Name: maquina_estados - Behavioral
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

entity maquina_estados is
    port(
        RESET : in std_logic; --reset activo a nivel bajo
        CLK   : in std_logic;
        SW_R  : in std_logic; --Interruptor canal rojo
        SW_G  : in std_logic; --interruptor canal verde
        SW_B  : in std_logic; --interruptor canal azul
        SEL_R : out std_logic; --habilitar contador rojo
        SEL_G : out std_logic; --habilita contador verde
        SEL_B : out std_logic --habilita contador azul
    );    
end maquina_estados;

architecture Behavioral of maquina_estados is
 --8 estados correspondintes a las combinaciones de los 3 interruptores
 type ESTADOS is (S_NONE, S_R, S_G, S_B, S_RG, S_RB, S_GB, S_RGB);
 signal current_state : ESTADOS := S_NONE;
 signal next_state : ESTADOS;
 
 --señales internas para los interruptores
  signal sync_r, sync_g, sync_b : std_logic;
  signal sw_rgb_sync            : std_logic_vector(2 downto 0);
  
  COMPONENT SYNCHRNZR
    PORT(
        CLK      : in std_logic;
        ASYNC_IN : in std_logic;
        SYNC_OUT : out std_logic
    );
  END COMPONENT;
    
begin
 --sincronización de los 3 interruptores
      U_SYNC_R : SYNCHRNZR
        PORT MAP (
            CLK      => CLK,
            ASYNC_IN => SW_R,
            SYNC_OUT => sync_r
        );

    U_SYNC_G : SYNCHRNZR
        PORT MAP (
            CLK      => CLK,
            ASYNC_IN => SW_G,
            SYNC_OUT => sync_g
        );

    U_SYNC_B : SYNCHRNZR
        PORT MAP (
            CLK      => CLK,
            ASYNC_IN => SW_B,
            SYNC_OUT => sync_b
        );

    sw_rgb_sync <= sync_r & sync_g & sync_b;
    
    --Registro de estado (proceso síncrono)
    state_register: process(RESET, CLK)
    begin
        if RESET = '0' then
            current_state <= S_NONE;
        elsif rising_edge(CLK)then
            current_state <= next_state;
        end if;
    end process;
    
    --Decodificador de estados siguientes
    nextstate_decod: process(sw_rgb_sync, current_state)
    begin
        next_state <= current_state;
        case sw_rgb_sync is
            when "000"  => next_state <= S_NONE;
            when "001"  => next_state <= S_B;
            when "010"  => next_state <= S_G;
            when "011"  => next_state <= S_GB;
            when "100"  => next_state <= S_R;
            when "101"  => next_state <= S_RB;
            when "110"  => next_state <= S_RG;
            when "111"  => next_state <= S_RGB;
            when others => next_state <= S_NONE; 
         end case;
     end process;
     
     --decodificador de salidas
     output_decoc: process(current_state)
     begin
        SEL_R <= '0';
        SEL_G <= '0';
        SEL_B <= '0';
        
        case current_state is
            when S_NONE =>
                SEL_R <= '0'; SEL_G <= '0'; SEL_B <= '0';
            when S_B =>
                SEL_R <= '0'; SEL_G <= '0'; SEL_B <= '1';
            when S_G =>
                SEL_R <= '0'; SEL_G <= '1'; SEL_B <= '0';
            when S_GB =>
                SEL_R <= '0'; SEL_G <= '1'; SEL_B <= '1';
            when S_R =>
                SEL_R <= '1'; SEL_G <= '0'; SEL_B <= '0';
            when S_RB =>
                SEL_R <= '1'; SEL_G <= '0'; SEL_B <= '1';
            when S_RG =>
                SEL_R <= '1'; SEL_G <= '1'; SEL_B <= '0';
            when S_RGB =>
                SEL_R <= '1'; SEL_G <= '1'; SEL_B <= '1';
            when others =>
                SEL_R <= '0'; SEL_G <= '0'; SEL_B <= '0';
        end case;
    end process;
    
end Behavioral;
