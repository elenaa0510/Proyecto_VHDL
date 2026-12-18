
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
        BTN_DOWN: in std_logic;
        SEG : out std_logic_vector (6 downto 0);
        AN: out std_logic_vector(7 downto 0);
        LED16_red : out std_logic;
        LED16_green : out std_logic;
        LED16_blue : out std_logic;
        LED17_red : out std_logic;
        LED17_green : out std_logic;
        LED17_blue : out std_logic        
    );
end top;

architecture Structural of top is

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
    
component display_7seg is
    port (
        CLK      : in  std_logic;
            RESET    : in  std_logic;
            BRILLO_R : in  std_logic_vector(3 downto 0);
            BRILLO_G : in  std_logic_vector(3 downto 0);
            BRILLO_B : in  std_logic_vector(3 downto 0);
            AN       : out std_logic_vector(7 downto 0);
            SEGMENTO      : out std_logic_vector(6 downto 0)
    );
end component;

component RGB is
    port (
        CLK       : in std_logic;
        RESET     : in std_logic;
        ENABLE    : in std_logic;--color pasado en cada instancia
        INC       : in std_logic;--sube intensidad
        DEC       : in std_logic;--baja intensidad
        COUNT_OUT : out std_logic_vector(3 downto 0)
    );
end component;

component PWM is
    Port (
        CLK     : in std_logic;
        RESET   : in std_logic;
        DUTY_IN : in std_logic_vector(3 downto 0);--intensidad pasada por el RGB
        PWM_OUT : out std_logic--informacion que se le pasa al led para que se encienda
    );
end component;

    --senales internas
    signal sel_r_sig, sel_g_sig, sel_b_sig: std_logic;
    signal pulse_up_sig, pulse_down_sig : std_logic;
    signal dato_7seg_sig : std_logic_vector(3 downto 0) := (others => '0');
    signal intensidad_red_sig, intensidad_green_sig, intensidad_blue_sig : std_logic_vector(3 downto 0);
    signal pwm_red_sig, pwm_green_sig, pwm_blue_sig : std_logic;
    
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
   
 display: display_7seg
    port map (
        CLK=> CLK,
        RESET=> RESET,
        BRILLO_R => intensidad_red_sig,
        BRILLO_G => intensidad_green_sig,
        BRILLO_B => intensidad_blue_sig,
        AN=> AN,
        SEGMENTO=> SEG
    );

 led_red: RGB 
    port map (
        CLK       => CLK,
        RESET     => RESET,
        ENABLE    => sel_r_sig,
        INC       => pulse_up_sig,
        DEC       => pulse_down_sig,
        COUNT_OUT => intensidad_red_sig
      );
      
  led_green: RGB 
    port map (
        CLK       => CLK,
        RESET     => RESET,
        ENABLE    => sel_g_sig,
        INC       => pulse_up_sig,
        DEC       => pulse_down_sig,
        COUNT_OUT => intensidad_green_sig
      );
      
 led_blue: RGB 
    port map (
        CLK       => CLK,
        RESET     => RESET,
        ENABLE    => sel_b_sig,
        INC       => pulse_up_sig,
        DEC       => pulse_down_sig,
        COUNT_OUT => intensidad_blue_sig
      );
      
 pwm_red : PWM
    port map(
        CLK     => CLK,
        RESET   => RESET,
        DUTY_IN => intensidad_red_sig,
        PWM_OUT => pwm_red_sig
    );
    
 pwm_green : PWM
    port map(
        CLK     => CLK,
        RESET   => RESET,
        DUTY_IN => intensidad_green_sig,
        PWM_OUT => pwm_green_sig
    );
    
  pwm_blue : PWM
    port map(
        CLK     => CLK,
        RESET   => RESET,
        DUTY_IN => intensidad_blue_sig,
        PWM_OUT => pwm_blue_sig
    );
   
   --asignacion de las salidas de los pwm de cada led a las salidas del RGB de la FPGA
   LED16_red <= pwm_red_sig;
   LED16_green <= pwm_green_sig;
   LED16_blue <= pwm_blue_sig;
   --asignacion para el led complementario
   LED17_red <= pwm_red_sig;
   LED17_green <= pwm_green_sig;
   LED17_blue <= pwm_blue_sig;   
      
end Structural;
