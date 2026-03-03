-- =========================================================================
-- LABORATÓRIO 3 COM SYS_REFCURSOR
-- Nota: Procedimentos que fazem prints em loops repetitivos (como IFs, 
-- LOOP e WHILE) não mapeiam diretamente para o REFCURSOR (que espera
-- um conjunto de dados tabulares - SELECT).
-- 
-- Para fins de aprendizado, no mundo REFCURSOR, essas lógicas de repetição
-- são normalmente delegadas ao SQL puro (usando consultas estruturadas).
-- Abaixo um exemplo de como seria a "calc" retornando um cursor, e em seguida
-- uma adaptação simulando a contagem (que antes era num LOOP PL/SQL)
-- via hierarquia nativa (CONNECT BY) num Cursor.
-- =========================================================================

-- 1. Exemplo do CALC: usando IF para descobrir o menor e 
-- retornando o resultado como um Cursor de 1 Linha e Múltiplas Colunas.

CREATE OR REPLACE PROCEDURE calc_cursor (
  x_value IN NUMBER,
  y_value IN NUMBER,
  p_resultado OUT SYS_REFCURSOR
) AS
  z_result NUMBER;
BEGIN
  -- A lógica interna (regras de negócio complexas continuam em PL/SQL)
  IF x_value < y_value THEN
    z_result := x_value;
  ELSE
    z_result := y_value;
  END IF;
  
  -- Ao final, nós formatamos a devolução do resultado 
  -- abrindo o ponteiro para leitura.
  OPEN p_resultado FOR
      SELECT x_value as VALOR_1, 
             y_value as VALOR_2, 
             z_result as MENOR_VALOR 
        FROM DUAL;
END;
/

-- PARA EXECUTAR E VER O MENU DE COLUNAS:

VARIABLE v_retorno_teste REFCURSOR;
EXECUTE calc_cursor(10, 5, :v_retorno_teste);
PRINT v_retorno_teste;


-- =========================================================================
-- 2. Exemplo do LOOP de 1 a 10
-- Em vez de varrer memória PL/SQL imprimindo 1 a 1 linha (que não
-- tem utilidade como resposta estruturada), nós abrimos um result-set 
-- com 10 linhas no banco.
-- =========================================================================

CREATE OR REPLACE PROCEDURE MinhaExemploLoop_Cursor (
  p_cursor OUT SYS_REFCURSOR
) AS 
BEGIN
  -- Ao chamar essa SP, a aplicação recebe 10 linhas como se
  -- fosse uma tabela real com a coluna "NUMERO_SEQUENCIAL". 
  OPEN p_cursor FOR
      SELECT LEVEL AS NUMERO_SEQUENCIAL
        FROM DUAL
        CONNECT BY LEVEL <= 10;
END;
/

-- PARA EXECUTAR A CONTAGEM
VARIABLE v_resultado_contagem REFCURSOR;
EXECUTE MinhaExemploLoop_Cursor(:v_resultado_contagem);
PRINT v_resultado_contagem;
