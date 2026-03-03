-- CRIANDO NOSSA PRIMEIRA STORED PROCEDURE COM RETORNO DE DADOS (SYS_REFCURSOR)
-- O SYS_REFCURSOR é um tipo de dado nativo do Oracle que funciona como um 
-- "ponteiro" para o resultado de um comando SELECT. Em vez de "printar" os
-- dados linha a linha com DBMS_OUTPUT, a Procedure apenas abre a query 
-- e entrega (retorna no parâmetro OUT) esse resultado para o programa
-- chamador (Java, C#, Python, etc) ler no seu próprio tempo.

CREATE OR REPLACE PROCEDURE get_helloOracle (
    p_cursor OUT SYS_REFCURSOR
) AS 
BEGIN
   -- Abrimos o cursor associando-o a um comando SELECT
   -- Como não temos tabela para um simples "Hello World", usamos a DUAL
   OPEN p_cursor FOR
      SELECT 'HELLO WORLD!' as MENSAGEM FROM DUAL;
END;
/

-- AGORA VAMOS EXECUTAR.
-- Como agora recebemos um cursor (tabela de resultados) e não mais 
-- prints de DBMS_OUTPUT, a chamada no SQL Developer ou SQL*Plus é diferente:
-- Passo 1: Declarar uma variável bind (do tipo REFCURSOR)
-- Passo 2: Executar a Procedure passando essa variável no lugar do parâmetro OUT
-- Passo 3: Comandar a impressão (PRINT) do conteúdo da variável

VARIABLE v_resultado REFCURSOR;

EXECUTE get_helloOracle(:v_resultado);

PRINT v_resultado;


-- =====================================================================
-- VAMOS A OUTRO EXEMPLO QUE RETORNA A QUANTIDADE DE VENDAS DA 
-- NOSSA TABELA ORDER DO SCHEMA CLIENTE, MAS AGORA VIA REFCURSOR
-- =====================================================================

CREATE OR REPLACE PROCEDURE get_QTVENDAS (
    p_cursor OUT SYS_REFCURSOR
) AS 
BEGIN
   -- O select retorna uma única linha com uma única coluna
   OPEN p_cursor FOR
      SELECT SUM(TOTALAMOUNT) as SOMAVENDAS 
        FROM CLIENTE."order";
END;
/

-- VAMOS EXECUTAR ESTE CODIGO:

VARIABLE v_resultado_vendas REFCURSOR;

EXECUTE get_QTVENDAS(:v_resultado_vendas);

PRINT v_resultado_vendas;
