
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity display_7seg is
  Port (
    CLK : in std_logic ;
    RESET: in std_logic ;
    CE: in std_logic ;
    SEGMENTO : out std_logic_vector (6 downto 0)
  );
  
end display_7seg;

architecture Structural of display_7seg is

component counter is
    port(
        clk : in std_logic;
        CE : in std_logic; --clock enable
        reset: in std_logic ;
        code: out std_logic_vector (3 downto 0) --nuemro actual de cuenta
    );
end component;

component decoder is
    port (
        code: in std_logic_vector (3 downto 0); --recibe nuemro de cuenta
        led: out std_logic_vector (6 downto 0) -- encender el numero de cuenta
     );
end component;

-- senale internas
signal code_sig: std_logic_vector (3 downto 0);

begin

contador : counter
    port map (
        clk => CLK,
        CE => CE,
        reset => RESET,
        code => code_sig
    );
    

decodificador : decoder
    port map (
        code => code_sig,
        led => SEGMENTO
    );

end Structural;
