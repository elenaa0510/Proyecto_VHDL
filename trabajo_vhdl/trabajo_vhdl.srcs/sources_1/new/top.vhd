
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity top is
    port (
        RESET : in std_logic;
        CLK: in std_logic;
        SW_R: in std_logic;
        SW_G: in std_logic;
        SW_B: in std_logic;
        BTN_UP: in std_logic;
        BTN_DOWN: in std_logic
    );
end top;

architecture Behavioral of top is

-- Componentes a intanciar

component maquina_estados is
    port(
        RESET   : in std_logic;
        CLK     : in std_logic;
        SW_R    : in std_logic;
        SW_G    : in std_logic;
        SW_B    : in std_logic;
        SEL_R   : out std_logic;
        SEL_G   : out std_logic;
        SEL_B   : out std_logic
        );
    end component;
    
component acondicionador_botones is
    port(
        CLK     : in std_logic;
        RESET   : in std_logic;
        BTN_UP  : in std_logic;
        BTN_DOWN: in std_logic;
        PULSE_UP: out std_logic;
        PULSE_DOWN: out std_logic
        );
    end component;
    
    --senales internas
    signal sel_r_sig, sel_g_sig, sel_b_sig: std_logic;
    signal pulse_up_sig, pulse_down_sig : std_logic;

begin

-- instancias para conectar cada bloque con sus cosas

estado: maquina_estados
    port map(
        RESET => RESET,
        CLK   => CLK,
        SW_R  => SW_R,
        SW_G  => SW_G,
        SW_B  => SW_B,
        SEL_R => sel_r_sig,
        SEL_G => sel_g_sig,
        SEL_B => sel_b_sig
    );
   
botones: acondicionador_botones
    port map(
        CLK => CLK,
        RESET => RESET,
        BTN_UP => BTN_UP,
        BTN_DOWN => BTN_DOWN,
        PULSE_UP => pulse_up_sig,
        PULSE_DOWN => pulse_down_sig
   );

end Behavioral;
