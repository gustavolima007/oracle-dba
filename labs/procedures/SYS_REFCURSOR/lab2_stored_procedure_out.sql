-- Vamos a um exemplo simples, adaptado do original, mas agora retornando 
-- dados estruturados (SYS_REFCURSOR) em vez de apenas o valor numérico.
-- É comum usar REFCURSOR quando precisamos retornar "uma tabela" ou um
-- "conjunto de linhas e colunas" em vez de apenas 1 valor isolado.

CREATE OR REPLACE PROCEDURE p_esfera_cursor(
    r IN NUMBER, 
    p_cursor OUT SYS_REFCURSOR
) IS

/* -----------------------------------------------------------
   PROCEDURE : p_esfera_cursor
   DESCRIÇÃO : recebe como entrada o raio de uma esfera e retorna
               um cursor contendo os dados do cálculo para leitura.
   PARÂMETROS: r -> ENTRADA. Valor do raio da esfera
               p_cursor -> SAÍDA. Cursor com o raio informado e
                           o volume calculado da esfera 
   ----------------------------------------------------------- */

PI CONSTANT NUMBER := 3.14;  -- declaração da constante “PI”
v_volume NUMBER;             -- variável interna para o cálculo

BEGIN 

  -- volume da esfera: 4/3 * pi * r ao cubo
  v_volume := 4 / 3 * PI * (r * r * r); 
  
  -- Retornamos as informações empacotadas como se fossem
  -- um comando de banco, simulando uma tabela via tabela DUAL
  OPEN p_cursor FOR
      SELECT r as RAIO_INFORMADO, 
             v_volume as VOLUME_CALCULADO
        FROM DUAL;

END p_esfera_cursor;
/

-- Para Chamar a Procedure, passando valores do raio da esfera e 
-- declarando a variável receptora do SYS_REFCURSOR

VARIABLE v_resultado_esfera REFCURSOR;

EXECUTE p_esfera_cursor(10, :v_resultado_esfera);

PRINT v_resultado_esfera;
