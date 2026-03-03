-- Vamos a um exemplo simples, disponibilizado no site: 
-- https://www.devmedia.com.br/parametro-de-saida-stored-procedures-em-pl-sql/24321

CREATE OR REPLACE PROCEDURE p_esfera(r IN NUMBER, 
                                     V OUT NUMBER) IS

/* -----------------------------------------------------------
   PROCEDURE : p_esfera
   DESCRIÇÃO : recebe como entrada o raio de uma esfera e retorna
               o volume na saída.
   PARÂMETROS: r -> ENTRADA. Valor do raio da esfera
               V -> SAÍDA. Volume calculado da esfera 
   ----------------------------------------------------------- */


PI CONSTANT NUMBER := 3.14;  -- declaração da constante “PI”

BEGIN 

  -- volume da esfera: 4/3 * pi * r ao cubo
  V := 4 / 3 * PI * (r * r * r); 

END p_esfera;
/

-- Para Chamar a Procedure, passando valores do raio da esfera: r e retornando o volume calculado da esfera para a chamada

SET SERVEROUTPUT ON;
DECLARE 
   vRaio   NUMBER;
   vVolume NUMBER;

BEGIN
    
    vRaio := 10;

    p_esfera(vRaio,vVolume); -- chamada da procedure
    
    -- imprime o conteúdo das variáveis 
    DBMS_OUTPUT.PUT_LINE('Raio e Volume da Esfera:');
    DBMS_OUTPUT.PUT_LINE(vRaio);
    DBMS_OUTPUT.PUT_LINE(vVolume);
END;
/
