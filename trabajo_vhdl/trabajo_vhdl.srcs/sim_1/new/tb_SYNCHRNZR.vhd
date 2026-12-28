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
--si la entrada permanece a 0, la salida se estabiliza a 0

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
-- TEST 02: Entrada de 0 a 1
--si la entrada cambia la salida no se modifica instantanemente, necesita 3 flancos  
       
        wait until falling_edge(CLK);--cuando hay flanco descendente
        ASYNC_IN <= '1';--cambiamos la entrada a 1
        wait for 1 ns;--esperamos

        if SYNC_OUT = '0' then--si la salida es 0
            report "TEST 02 OK: La salida no cambia inmediatamente"
                severity note;
        else
            assert false
                report "TEST 02 FAIL: La salida ha cambiado inmediatamente"
                severity error;
        end if;
--TEST 03: Primer flanco ascendente
--se debe comprobar que ante el primer flanco ascendente, con entarda a 1, la salida sigue siendo 0
        
        wait until rising_edge(CLK);--flanco 1 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 1, porque en el test 2 se dejo asi 
        if SYNC_OUT = '0' then--si la salida es 0
           report "TEST 03 OK: La salida sigue a cero tras el primer flanco"
                severity note;
        else
          assert false
              report "TEST 03 FAIL: La salida ha cambiado tras el primer flanco"
              severity error;
        end if;
--TEST 04: Segundo flanco ascendente
--se debe comprobar que ante este segundo flanco tampoco se pone a 1 la salida. 
        
        wait until rising_edge(CLK);--flanco 2 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 1, porque en el test 2 se dejo asi 
        if SYNC_OUT = '0' then--si la salida es 0
           report "TEST 04 OK: La salida sigue a cero tras el segundo flanco"
                severity note;
        else
          assert false
              report "TEST 04 FAIL: La salida ha cambiado tras el segundo flanco"
              severity error;
        end if;
 
--TEST 05: Tercer flanco ascendente
--se debe comprobar que ante este tercer flanco se pone a 1 la salida. 
        
        wait until rising_edge(CLK);--flanco 3 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 1, porque en el test 2 se dejo asi 
        if SYNC_OUT = '1' then--si la salida es 1
           report "TEST 05 OK: La salida ha cambiado tras el tercer flanco"
                severity note;
        else
          assert false
              report "TEST 05 FAIL: La salida sigue a cero tras el tercer flanco"
              severity error;
        end if;
        
--TEST 06: Salida mantenida a nivel alto
--se comprueba que en los siguientes flancos, la salida sigue a 1 si la entrada sigue a 1.
        
        wait until rising_edge(CLK);--flanco 4 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 1, porque en el test 2 se dejo asi 
        if SYNC_OUT = '1' then--si la salida es 1
           report "TEST 06 OK: La salida se mantiene a 1"
                severity note;
        else
          assert false
              report "TEST 06 FAIL: La salida no se ha mantenido a 1"
              severity error;
        end if;
        
--TEST 07: Entrada de 1 a 0
--al cambiar nuevamente la entrada de 1 a 0, la salida no cambia inmediatamente
        
        wait until rising_edge(CLK);--siguiente flanco ascendente 
        ASYNC_IN <= '0';--cambiamos la entrada a 0
        wait for 1 ns;--esperamos
      
        if SYNC_OUT = '1' then--si la salida es 1
           report "TEST 07 OK: La salida no cambia inmediatamente"
                severity note;
        else
          assert false
              report "TEST 07 FAIL: La salida cambia inmediatamente"
              severity error;
        end if;

--TEST 08: Primer flanco ascendente con entrada 0
--se debe comprobar que ante el primer flanco ascendente, con entarda a 1, la salida sigue siendo 0
        
        wait until rising_edge(CLK);--flanco 1 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 0, porque en el test 7 se dejo asi 
        if SYNC_OUT = '1' then--si la salida es 1
           report "TEST 08 OK: La salida sigue a uno tras el primer flanco"
                severity note;
        else
          assert false
              report "TEST 08 FAIL: La salida ha cambiado tras el primer flanco"
              severity error;
        end if;
       
--TEST 09: Segundo flanco ascendente con entrada 0
--se debe comprobar que ante el segundo flanco ascendente, con entarda a 1, la salida sigue siendo 0
        
        wait until rising_edge(CLK);--flanco 2 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 0, porque en el test 7 se dejo asi 
        if SYNC_OUT = '1' then--si la salida es 1
           report "TEST 09 OK: La salida sigue a uno tras el segundo flanco"
                severity note;
        else
          assert false
              report "TEST 09 FAIL: La salida ha cambiado tras el segundo flanco"
              severity error;
        end if;
        
--TEST 10: Tercer flanco ascendente
--se debe comprobar que ante este tercer flanco se pone a 0 la salida. 
        
        wait until rising_edge(CLK);--flanco 3 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 0, porque en el test 7 se dejo asi 
        if SYNC_OUT = '0' then--si la salida es 0
           report "TEST 10 OK: La salida ha cambiado tras el tercer flanco"
                severity note;
        else
          assert false
              report "TEST 10 FAIL: La salida sigue a 1 tras el tercer flanco"
              severity error;
        end if;
        
--TEST 11: Salida mantenida a nivel bajo
--se comprueba que en los siguientes flancos, la salida sigue a 1 si la entrada sigue a 1.
        
        wait until rising_edge(CLK);--flanco 4 ascendente
        wait for 1 ns;--esperamos
        --la entrada esta a 0, porque en el test 7 se dejo asi 
        if SYNC_OUT = '0' then--si la salida es 0-nivel bajo
           report "TEST 11 OK: La salida se mantiene a 0"
                severity note;
        else
          assert false
              report "TEST 11 FAIL: La salida no se ha mantenido a 0"
              severity error;
        end if;
        
--TEST 12: Cambios consecutivos a la entrada        
--se inroudce una secuencia de entrada 010 y se comprueba que cada 3 flancos aparece en la salida dicha entrada
       
        -- Primer cambio: 0 a 1
        wait until falling_edge(CLK);--falling_edge pq cambiamos en el flanco descendente y miramos luego en el ascendente
        ASYNC_IN <= '1';
        -- Segundo cambio: 1 a 0
        wait until falling_edge(CLK);
        ASYNC_IN <= '0';
        -- Tercer cambio: 0 a 1
        wait until falling_edge(CLK);
        ASYNC_IN <= '1';

    --en el primer flanco ascendente
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos

        assert SYNC_OUT = '0'--comprobamos is la salida es 0
            report "TEST 12 FAIL: Valor incorrecto en primera propagacion"
            severity error;
    --en el segundo flanco ascendente
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos

        assert SYNC_OUT = '0'--comprobamos is la salida es 0
            report "TEST 12 FAIL: Valor incorrecto en segunda propagacion"
            severity error;
    --en el tercer flanco ascendente
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos

        assert SYNC_OUT = '1'--comprobamos si la salida es 1
            report "TEST 12 FAIL: No se ha propagado el primer valor alto"
            severity error;
     --en el cuarto flanco ascendente
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos

        assert SYNC_OUT = '0'--comprobamos si la salida es 0
            report "TEST 12 FAIL: No se ha propagado el valor bajo"
            severity error;
      --en el quinto flanco ascendente
        wait until rising_edge(CLK);
        wait for 1 ns;--esperamos

        assert SYNC_OUT = '1'--comprobamos si la salida es 1
            report "TEST 12 FAIL: No se ha propagado el ultimo valor alto"
            severity error;
    
    report "TEST 12 OK: Cambios consecutivos propagados correctamente"
    severity note;
    
--TEST 13: Pulso corto entre flancos de reloj
--este test sirve para ver si cuando hay un pulos muy corto entre flancos ascendentes, el sincronizador lo pilla o no, deberia salir que lo ignora
    
    --primero vamos a estabilizar la salida a 0
        wait until falling_edge(CLK);
        ASYNC_IN <= '0';
        wait for 1 ns;
        wait until rising_edge(CLK);
        wait until rising_edge(CLK);
        wait until rising_edge(CLK);
       --aqui ya la salida es 0. 
            assert SYNC_OUT = '0'
            report "TEST 13 FAIL: La salida no esta a cero inicialmente"
            severity error;
            
     --pulso corto
         wait until falling_edge(CLK);
        ASYNC_IN <= '1';
        wait for 2 ns;
        ASYNC_IN <='0';
        
     --comprobaciones
        wait until rising_edge(CLK);--primer flanco
        wait for 1 ns;
        assert SYNC_OUT = '0'--comprobamos si la salida es 0
            report "TEST 13 FAIL: Ha capturado el pulso corto en flanco 1"
            severity error;
            
        wait until rising_edge(CLK);--segundo flanco
        wait for 1 ns;
        assert SYNC_OUT = '0'--comprobamos si la salida es 0
            report "TEST 13 FAIL: Ha capturado el pulso corto en flanco 2"
            severity error;
            
        wait until rising_edge(CLK);--tercer flanco
        wait for 1 ns;
        assert SYNC_OUT = '0'--comprobamos si la salida es 0
            report "TEST 13 FAIL: Ha capturado el pulso corto en flanco 3"
            severity error;
            
        report "TEST 13 OK: El pulso corto no ha sido capturado"
        severity note;
            
--TEST 14: Sin variacion en la salida en flancos descendentes
--como en el codigo original solo se actualiza la salida en flancos ascendentes, se comprueba que en los descendentes no hace nada 
            
            --entrada a 0 y salida estabilizada a 0
             wait until falling_edge(CLK);
             ASYNC_IN <= '0';
             wait for 1 ns;
             wait until rising_edge(CLK);
             wait until rising_edge(CLK);
             wait until rising_edge(CLK);
             --aqui ya la salida es 0. 
                assert SYNC_OUT = '0'
                report "TEST 14 FAIL: La salida no esta a cero inicialmente"
                severity error;
           
            --entrada a 1 en flanco descendente
            wait until falling_edge(CLK);
            ASYNC_IN <= '1';
            
            wait until rising_edge(CLK);--PRIMER FLANCO ASCENDENTE
            wait for 1 ns;
            assert SYNC_OUT = '0'--comprobamos la salida a 0 
              report "TEST 14 FAIL: Valor incorrecto tras primer flanco"
              severity error;
              
            wait until rising_edge(CLK);--SEGUNDO FLANCO ASCENDENTE
            wait for 1 ns;
            assert SYNC_OUT = '0'--comprobamos la salida a 0 
              report "TEST 14 FAIL: Valor incorrecto tras primer flanco"
              severity error;
            
            --CONFIRMACION CLAVE
            wait until falling_edge(CLK);--FLANCO DESCENDENTE
            wait for 1 ns;
            assert SYNC_OUT = '0'--comprobamos la salida a 0
              report "TEST 14 FAIL: La salida ha cambiado en flanco descendente"
              severity error;
            
            wait until rising_edge(CLK);--TERCER FLANCO ASCENDENTE
            wait for 1 ns;
            assert SYNC_OUT = '1'
               report "TEST 14 FAIL: La salida no se actualiza en flanco ascendente"
               severity error;
            
            report "TEST 14 OK: La salida solo se actualiza en flancos ascendentes"
            severity note;
            
        wait;
   end process;

end Behavioral;