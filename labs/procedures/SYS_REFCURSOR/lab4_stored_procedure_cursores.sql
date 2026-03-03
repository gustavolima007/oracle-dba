-- =========================================================================
-- LABORATÓRIO 4: USANDO SYS_REFCURSOR PARA CONSULTAS DE DADOS (SELECT)
-- =========================================================================
-- Objetivo: Aprender a diferença entre varrer dados na memória (FOR LOOP)
-- e apenas DEVOLVER a consulta pronta para o cliente (SYS_REFCURSOR).
-- =========================================================================

-- 1. ANALISANDO O SELECT ORIGINAL
SELECT  Id
      ,ProductName
      ,SupplierId
      ,UnitPrice
      ,Package
      ,IsDiscontinued
  FROM CLIENTE.Product
  ORDER BY ProductName DESC;

-- 2. CRIANDO A STORED PROCEDURE COM O REFCURSOR (O JEITO PROFISSIONAL)
-- Em vez de fazer o cursor PL/SQL trabalhar, linha a linha (o que custa 
-- memória e tráfego), a gente só dá o pacote pronto. Acredite ou não,
-- a procedure fica BEM menor e mais limpa que a versão com DBMS_OUTPUT.

CREATE OR REPLACE PROCEDURE get_product_details_cursor (
    p_cursor OUT SYS_REFCURSOR
)
IS
BEGIN
  -- Sim, é só isso!
  -- Não precisa de variável auxiliar, não precisa de LOOP e não precisa 
  -- concatenar string com DBMS_OUTPUT.
  OPEN p_cursor FOR
      SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
        FROM CLIENTE.Product
       ORDER BY ProductName DESC;
END;
/

-- 3. EXECUTANDO A SP E VENDO O RESULTADO TABULAR
-- Usando a sintaxe em ferramentas cliente (SQL Developer / SQL*Plus)
-- Repare que o formato impresso na tela é em TABELA (linhas e colunas), 
-- muito mais fácil de ler e exportar para Excel do que texto puro.

VARIABLE v_produtos REFCURSOR;

EXECUTE get_product_details_cursor(:v_produtos);

PRINT v_produtos;
