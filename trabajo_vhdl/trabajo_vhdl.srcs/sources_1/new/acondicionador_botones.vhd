----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 13.12.2026 12:55:45
-- Design Name: 
-- Module Name: acondicionador_botones - Behavioral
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

entity acondicionador_botones is
    Port (
        CLK        : in  std_logic;
        RESET      : in  std_logic;
        BTN_UP     : in  std_logic; -- Pulsador físico subir brillo 
        BTN_DOWN   : in  std_logic; -- Pulsador físico bajar brillo 
        PULSE_UP   : out std_logic; 
        PULSE_DOWN : out std_logic    
    );
end acondicionador_botones;

architecture Behavioral of acondicionador_botones is
--señales internas para los botones
signal deb_up, sync_up : std_logic;
signal deb_down, sync_down : std_logic;

component debounce
    port(
      CLK           : in  std_logic;
      RESET         : in  std_logic;
      BOTON_ENTRADA : in  std_logic;
      BOTON_SALIDA  : out std_logic  
    );
end component;

component SYNCHRNZR
    port (
       CLK      : in  std_logic;
       ASYNC_IN : in  std_logic;
       SYNC_OUT : out std_logic
    );
end component;

component EDGEDTCTR
    port (
        CLK     : in  std_logic;
        SYNC_IN : in  std_logic;
        EDGE    : out std_logic
    );
end component;
begin
    U_DEB_UP : debounce
        port map (
            CLK           => CLK,
            RESET         => RESET,
            BOTON_ENTRADA => BTN_UP,
            BOTON_SALIDA  => deb_up
        );

    U_SYNC_UP : SYNCHRNZR
        port map (
            CLK      => CLK,
            ASYNC_IN => deb_up,
            SYNC_OUT => sync_up
        );

    U_EDGE_UP : EDGEDTCTR
        port map (
            CLK     => CLK,
            SYNC_IN => sync_up,
            EDGE    => PULSE_UP
        );
    
    U_DEB_DOWN : debounce
        port map (
            CLK           => CLK,
            RESET         => RESET,
            BOTON_ENTRADA => BTN_DOWN,
            BOTON_SALIDA  => deb_down
        );

    U_SYNC_DOWN : SYNCHRNZR
        port map (
            CLK      => CLK,
            ASYNC_IN => deb_down,
            SYNC_OUT => sync_down
        );

    U_EDGE_DOWN : EDGEDTCTR
        port map (
            CLK     => CLK,
            SYNC_IN => sync_down,
            EDGE    => PULSE_DOWN
        );
end Behavioral;
