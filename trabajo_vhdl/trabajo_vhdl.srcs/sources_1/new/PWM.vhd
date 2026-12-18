
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

--El pwm lo que hace es que el brillo es mas intenso cuanto mas tiempo permanece activo el pwm
entity PWM is
    Port(
    CLK : in std_logic;
    RESET :in std_logic;
    DUTY_IN :in std_logic_vector(3 downto 0);
    PWM_OUT :out std_logic
    );
end PWM;

architecture Structural of PWM is
--declaracion de componentes instanciados y variables necesarias
component divisor_de_frecuencia is
    Port(
    CLK :in std_logic;
    RESET :in std_logic;
    CE : out std_logic
    );
end component;

signal ce_sig:std_logic;--señal interna de habilitacion 

component contador_pulsos is
    Port (
    CLK :in std_logic;
    RESET :in std_logic;
    CE :in std_logic;
    COUNT_OUT : out std_logic_vector(3 downto 0)
    );
end component;

signal contador_sig :std_logic_vector(3 downto 0);

component comparador_intensidad is
    Port (
        RESET     : in std_logic;
        PWM_COUNT : in std_logic_vector(3 downto 0);
        DUTY_IN   : in std_logic_vector(3 downto 0);
        PWM_OUT   : out std_logic
    );
    end component;
    
    

begin
    Divisor : divisor_de_frecuencia
        port map(
        CLK => CLK,
        RESET => RESET,
        CE => ce_sig
    );
    Contador : contador_pulsos
        port map(
        CLK => CLK,
        RESET => RESET,
        CE => ce_sig,
        COUNT_OUT => contador_sig
    );
    Comparador : comparador_intensidad
    port map (
        RESET     => RESET,
        PWM_COUNT => contador_sig,
        DUTY_IN   => DUTY_IN,
        PWM_OUT   => PWM_OUT
    );
    

end Structural;
