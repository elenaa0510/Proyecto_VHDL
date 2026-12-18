
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity display_7seg is
  Port (
    CLK : in std_logic ;
    RESET: in std_logic ;
    BRILLO_R : in  std_logic_vector(3 downto 0);
    BRILLO_G : in  std_logic_vector(3 downto 0);
    BRILLO_B : in  std_logic_vector(3 downto 0);
    AN: out std_logic_vector(7 downto 0); --POR QEU SON ANODO COMUN
    SEGMENTO : out std_logic_vector (6 downto 0)
  );
  
end display_7seg;

architecture Behavioral of display_7seg is

component decoder is
    port (
        code: in std_logic_vector (3 downto 0); --recibe nuemro de cuenta
        led: out std_logic_vector (6 downto 0) -- encender el numero de cuenta
     );
end component;

-- senale internas
signal digit_sel: integer range 0 to 2 := 0;
signal dato_actual: std_logic_vector(3 downto 0) := (others => '0');
constant Refresh: integer:= 100000;
signal refresh_sig: integer range 0 to Refresh-1:=0;

begin

-- TEMPORIZADO PARA ALTERNAR ENTRE LOS 3 DISPLAYS
process(CLK, RESET)
    begin
        if RESET = '0' then
            refresh_sig <= 0;
            digit_sel   <= 0;
        elsif rising_edge(CLK) then
            if refresh_sig = Refresh - 1 then
                refresh_sig <= 0;
                if digit_sel = 2 then
                    digit_sel <= 0;
                else
                    digit_sel <= digit_sel + 1;
                end if;
            else
                refresh_sig <= refresh_sig + 1;
            end if;
        end if;
    end process; 


-- ANODOCOMUN PARA ELEGIR LOS COLORES
process(digit_sel, BRILLO_R, BRILLO_G, BRILLO_B)
    begin
        case digit_sel is
            when 0 =>
                AN          <= "11111110"; --AN0 Azul
                dato_actual <= BRILLO_B;
            when 1 =>
                AN          <= "11111101"; --AN1 Verde
                dato_actual <= BRILLO_G;
            when 2 =>
                AN          <= "11111011"; --AN2 Rojo
                dato_actual <= BRILLO_R;
            when others =>
                AN          <= "11111111";
                dato_actual <= "0000";
        end case;
    end process;

decodificador : decoder
    port map (
        code => dato_actual,
        led => SEGMENTO
    );

end Behavioral;
