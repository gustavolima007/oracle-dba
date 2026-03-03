-- =========================================================================
-- LABORATÓRIO 5: PASSAGEM DE PARÂMETROS, %TYPE E VALORES DEFAULT COMBINADO
-- COM SYS_REFCURSOR
-- =========================================================================
-- Objetivo: Demonstrar a forma mais comum de se criar uma Procedure de 
-- listagem de dados para a equipe do Frontend ou de Aplicações corporativas.
-- Passamos filtros, tratamos nulos e devolvemos uma "tabela" montada.
-- =========================================================================

-- 1. A EVOLUÇÃO: SYS_REFCURSOR com PARÂMETROS OPCIONAIS (DEFAULT NULL)
-- Combinamos a lógica de abstrair os SELECTs extensos, deixando a
-- responsabilidade de lidar com cursores pro banco, gerando um código enxuto.

CREATE OR REPLACE PROCEDURE ger_product_details_cursor_filt (
  -- Sempre coloque o cursor de saída (OUT) no final da lista, é uma boa prática
  p_supplierId   IN CLIENTE.Product.SupplierId%TYPE  DEFAULT NULL, 
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE   DEFAULT NULL, 
  p_productName  IN CLIENTE.Product.ProductName%TYPE DEFAULT NULL,
  p_cursor_prod  OUT SYS_REFCURSOR  
)
IS
BEGIN
  -- Apenas abrimos o ponteiro da consulta aplicando 
  -- dinamicamente os parâmetros (bind variables pl/sql)
  OPEN p_cursor_prod FOR
        SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
        FROM CLIENTE.Product
        WHERE (p_supplierId IS NULL OR SupplierId = p_supplierId) 
          AND (p_minUnitPrice IS NULL OR UnitPrice >= p_minUnitPrice) 
          AND (p_productName IS NULL OR ProductName LIKE '%' || p_productName || '%')
        ORDER BY ProductName DESC;
END;
/

-- 2. EXECUTANDO COM PARÂMETROS NULL
-- Novamente, nós só queremos os produtos cujo preço é maior que 10.
-- Ignoramos o fornecedor local e o nome do produto passando "null".
-- O resultado retornado em c_resultado será um Grid (ResultSet)!

VARIABLE c_resultado REFCURSOR;

EXECUTE ger_product_details_cursor_filt(p_supplierId => null, p_minUnitPrice => 10.00, p_productName => null, p_cursor_prod => :c_resultado); 

PRINT c_resultado;
