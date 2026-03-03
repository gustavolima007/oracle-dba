-- Vamos a outros exemplos, com utilizacao de logica com uso do IF 
-- dentro de uma stored procedure:

CREATE OR REPLACE PROCEDURE calc (
  x IN NUMBER,
  y IN NUMBER,
  z OUT NUMBER
) AS
BEGIN
  IF x < y THEN
    z := x;
  ELSE
    z := y;
  END IF;
END;
/

-- PARA EXECUTAR RODAR O CODIGO ABAIXO:

SET SERVEROUTPUT ON;
DECLARE
  x_value NUMBER := 10;
  y_value NUMBER := 5;
  z_result NUMBER;

BEGIN
  calc(x_value, y_value, z_result);
  DBMS_OUTPUT.PUT_LINE('O menor valor entre os valores ' || x_value || ' e ' || y_value || ' eh: ' || z_result);
END;
/

-- Vamos a outro exemplo com uso do comando LOOP

CREATE OR REPLACE PROCEDURE MinhaExemploLoop AS 
  v_cont number;
BEGIN
  v_cont := 0;
 
  LOOP
    v_cont := v_cont + 1;
    DBMS_OUTPUT.PUT_LINE('Resultado: ' || v_cont); 
  
    IF v_cont >= 10 THEN
      EXIT;
    END IF;
  
  END LOOP;
  
END;
/

-- PARA EXECUTAR RODE.

SET SERVEROUTPUT ON; 
BEGIN
   MinhaExemploLoop;
END;
/

-- AGORA COM COMANDO WHILE

CREATE OR REPLACE PROCEDURE MinhaExemploLoop AS 
  v_cont NUMBER := 0;
BEGIN
  WHILE v_cont < 10 LOOP
    v_cont := v_cont + 1;
    DBMS_OUTPUT.PUT_LINE('Resultado: ' || v_cont);
  END LOOP;
END;
/

-- PARA EXECUTAR RODE.

SET SERVEROUTPUT ON;  
BEGIN
   MinhaExemploLoop;
END;
/
