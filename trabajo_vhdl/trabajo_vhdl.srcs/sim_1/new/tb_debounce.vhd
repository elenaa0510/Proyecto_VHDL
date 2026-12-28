
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_debounce is
end tb_debounce;

architecture Behavioral of tb_debounce is
--declaracion de señales
    signal CLK            : std_logic := '0';
    signal RESET          : std_logic := '1';
    signal BOTON_ENTRADA  : std_logic := '0';
    signal BOTON_SALIDA   : std_logic;


begin
--instanciacion del componente 
   UUT: entity work.debounce
        port map (
            CLK           => CLK,
            RESET         => RESET,
            BOTON_ENTRADA => BOTON_ENTRADA,
            BOTON_SALIDA  => BOTON_SALIDA
        );
    
  clk_process: process
    begin
        CLK <= '0';
        wait for 5 ns;

        CLK <= '1';
        wait for 5 ns;

    end process;

  stim_proc: process
    begin
        -- Inicializacion de señales
        RESET <= '1';
        BOTON_ENTRADA <= '0';
        wait for 20 ns;
--TEST 01: Comprobacion del reset 
--cuando se active el reset debe ponerse el contador, los flipflops y la salida del boton a 0
        
        BOTON_ENTRADA <= '1';--la entrada a 1
        wait for 2 ns;
        
        RESET <= '0';--activamos el reset a nivel bajo 
        wait for 1 ns;
        
        if BOTON_SALIDA = '0' then
              report "TEST 01 OK: El reset pone la salida a cero"
              severity note;
        else 
              assert false
              report "TEST 01 FAIL: La salida no se pone a cero con RESET"
              severity error;
        end if;
     -- Desactivamos el reset para continuar con los siguientes tests
           RESET <= '1';
           BOTON_ENTRADA <= '0';
           wait until rising_edge(CLK);
           wait for 1 ns;

--TEST 02: Entrada estable a 0
--se comprueba que cuando el boton de entrada no se pulsa, la salida permanece a 0

            BOTON_ENTRADA<= '0';--ponemos la entrada a 0
            wait until rising_edge(CLK);--esperamos varios ciclos de reloj 
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
            wait for 1ns;
            
            if BOTON_SALIDA= '0' then
                report "TEST 02 OK: La salida se mantiene a 0 si no se pulsa entrada"
                severity note;
            else
                assert false
                report "TEST 02 FAIL: La salida no se mantiene a 0 cuando no se pulsa entrada"
                severity error;
            end if;
          
--TEST 03: Verificacion de salida inmediata ante entrada de 0 a 1
--se debe comprobar que cuando la entrada pasa de 0 a 1, la salida no cambia ya que no ha pasado el tiempo suficiente

        BOTON_ENTRADA <= '1';
        wait for 1 ns;
  
        if BOTON_SALIDA = '0' then
            report "TEST 03 OK: La salida no cambia inmediatamente"
            severity note;
         else
            assert false
            report "TEST 03 FAIL: La salida cambió inmediatamente"
            severity error;
         end if;
         
         wait until rising_edge(CLK);
         
         if BOTON_SALIDA = '0' then
            report "TEST 03 OK: La salida no cambia tras 1 solo ciclo de reloj"
            severity note;
         else
            assert false
            report "TEST 03 FAIL: La salida cambió en 1 solo ciclo de reloj"
            severity error;
         end if;

--TEST 04: Salida sin actualizar si tiempo insuficiente
--este test va a verificar que si el tiempo para hacer los 1000000 ciclos de reloj, la salida no se va a actualizar
        --la entrada y el reset siguen a 1 del test anterior
        
        for i in 1 to 999999 loop--vamos a esperar 999999 ciclos de reloj (justo antes de que se cumplan)
            wait until rising_edge(CLK);
        end loop;
        
        wait for 1 ns;

        if BOTON_SALIDA = '0' then --si la salida es 0
            report "TEST 04 OK: La salida sigue a cero antes de alcanzar MAX_COUNT"
            severity note;
        else
            assert false
            report "TEST 04 FAIL: La salida ha cambiado antes de alcanzar MAX_COUNT"
            severity error;
        end if;

--TEST 05: Salida cambia cuando tiempo suficiente
--aqui se verifica que cuando el tiempo suficiente ha pasado la salida si que se actualiza

        --la entrada y el reset siguen a 1 del test anterior
        
        for i in 1 to 1000000 loop--vamos a esperar 1000000 ciclos de reloj (justo despues de que se cumplan)
            wait until rising_edge(CLK);
        end loop;
        
        wait for 1 ns;

        if BOTON_SALIDA = '1' then --si la salida es 1
            report "TEST 05 OK: La salida cambia a 1 al alcanzar MAX_COUNT"
            severity note;
        else
            assert false
            report "TEST 05 FAIL: La salida no ha cambiado tras alcanzar MAX_COUNT"
            severity error;
        end if;

--TEST 06: Comprobacion de los rebotes
--cuando la entrada este variando de 0 a 1 y viceversa muy rapido la salida no cambia, inicialmente salida a 0
       
       --primero inicializamos la salida a 0 con el reset 
        BOTON_ENTRADA <= '0';
        RESET <= '0';
        wait for 1 ns;
        RESET <= '1';
            
        if BOTON_SALIDA = '0' then
            report "TEST 06 OK: La salida esta inicializada a cero"
            severity note;
        else
            assert false
            report "TEST 06 FAIL: La salida no se inicializa a cero"
            severity error;
        end if;

        --simulacion de los rebotes del boton entrada
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='1';
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='0';
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='1';
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='0';
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='1';
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
            wait until rising_edge(CLK);
        wait until falling_edge(CLK);
        BOTON_ENTRADA<='0';
        
         if BOTON_SALIDA='0'then 
            report "TEST 06 OK: la salida no cambia durante los rebotes"
            severity note;
        else
            assert false
            report "TEST 06 FAIL: la salida cambia durante los rebotes"
            severity error;
        end if;
        
--TEST 07: Cambio de 1 a 0 a la entrada
--nos aseguramos que la salida esta a 1 y cambiamos la entrada a 0

        --inicializamos a 1 la salida
        RESET <= '0';
        BOTON_ENTRADA <= '1';
        wait for 1 ns;
        
        wait until falling_edge(CLK);
        RESET <= '1';

        for i in 1 to 1000005 loop--espera del tiempo suficiente para actualizar 
            wait until rising_edge(CLK);
        end loop;
        wait for 1 ns;

        if BOTON_SALIDA = '1' then--si la salida esta a 1
            report "PREPARACION OK: La salida esta a uno"
            severity note;
        else
            assert false
            report "PREPARACION FAIL: La salida no llega a uno"
            severity error;
        end if;
        
        BOTON_ENTRADA <= '0';--ponemos entrada a 1
        for i in 1 to 1000001  loop--tiempo insuficiente
            wait until rising_edge(CLK);
        end loop;
        
        if BOTON_SALIDA = '1' then--si la salida esta a 1
            report "TEST 07 OK: La salida no se ha actualizado en tiempo insuficiente"
            severity note;
        else
            assert false
            report "TEST 07 FAIL: La salida se actualizo en tiempo insuficiente"
            severity error;
        end if;
        
        wait until rising_edge(CLK);--esperamos al ciclo de reloj que logra el tiempo suficiente
        wait for 1 ns;
         if BOTON_SALIDA = '0' then--si la salida esta a 1
            report "TEST 07 OK: La salida se ha actualizado en tiempo suficiente"
            severity note;
        else
            assert false
            report "TEST 07 FAIL: La salida no se actualizo en tiempo suficiente"
            severity error;
        end if;
        
--TEST 08: Mantener salida a nivel alto
--se inicializa la salida a 1, y tras muchos ciclos de reloj debe seguir a 1 sin que la entrada varie
        RESET <= '0';
        BOTON_ENTRADA <= '1';
        wait for 1 ns;
        
        wait until falling_edge(CLK);
        RESET <= '1';

        for i in 1 to 1000005 loop--espera del tiempo suficiente para actualizar 
            wait until rising_edge(CLK);
        end loop;
        wait for 1 ns;

        if BOTON_SALIDA = '1' then--si la salida esta a 1
            report "PREPARACION OK: La salida esta a uno"
            severity note;
        else
            assert false
            report "PREPARACION FAIL: La salida no llega a uno"
            severity error;
        end if;

    --espera de muchos ciclos de reloj 
        for i in 1 to 6790 loop
            wait until rising_edge(CLK);
        end loop;
        wait for 1 ns;
        
        if BOTON_SALIDA = '1' then--si la salida esta a 1
            report "TEST 08 OK: La salida se ha mantenido a nivel alto"
            severity note;
        else
            assert false
            report "TEST 08 FAIL: La salida no se ha mantenido a nivel alto"
            severity error;
        end if;
        
--TEST 09: Reset en funcionamiento
--se va a comporbar que en medio de un funcionamiento, si se activa el reset funcionara

        --partimos del TEST 08 donde la entrada y salida estan a 1
        RESET<='1';--aqui el reset no afectara a la salida
        wait for 1 ns;
        
        if BOTON_SALIDA = '1' then--si la salida esta a 1
            report "TEST 09 OK: El reset no se ha activado sin pedirselo"
            severity note;
        else
            assert false
            report "TEST 09 FAIL: El reset se ha activado sin pedirselo"
            severity error;
        end if;
        
        RESET<='0';
        wait for 1 ns;
        
        if BOTON_SALIDA = '0' then--si la salida esta a 0
            report "TEST 09 OK: El reset se ha activado pidiendoselo"
            severity note;
        else
            assert false
            report "TEST 09 FAIL: El reset no se ha activado pidiendoselo"
            severity error;
        end if;
        
        
        
        
        
        
        wait;
   end process;
end Behavioral;
