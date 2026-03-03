-- =========================================================================
-- LABORATÓRIO 5: PASSAGEM DE PARÂMETROS, %TYPE E VALORES DEFAULT
-- =========================================================================
-- Objetivo: Aprender a passar parâmetros para filtrar um SELECT dentro
-- da Procedure, referenciar tipos dinâmicos com %TYPE, e criar
-- parâmetros opcionais com DEFAULT.
-- =========================================================================

-- 1. PASSANDO PARÂMETROS E USANDO %TYPE
-- O %TYPE é uma ferramenta incrível do Oracle. Em vez de adivinharmos 
-- se um campo é NUMBER, VARCHAR2(50), etc., dizemos ao Oracle: 
-- "Crie este parâmetro com EXATAMENTE o mesmo tipo daquela coluna na tabela".

CREATE OR REPLACE PROCEDURE get_product_details4(
  -- Copiando os tipos diretamente da tabela CLIENTE.Product
  p_supplierId   IN CLIENTE.Product.SupplierId%TYPE,
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE,
  p_productName  IN CLIENTE.Product.ProductName%TYPE 
)
IS
BEGIN
  -- Usamos os parâmetros no WHERE para filtrar nossa busca dinamicamente
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      WHERE SupplierId = p_supplierId 
                        AND UnitPrice >= p_minUnitPrice 
                        AND ProductName LIKE '%' || p_productName || '%' -- Busca por trecho da string
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', Produto: ' || product_rec.ProductName || 
                         ', Fornecedor: ' || product_rec.SupplierId || 
                         ', Preco Un.: ' || product_rec.UnitPrice || 
                         ', Pacote: ' || product_rec.Package || 
                         ', Descontinuado: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- 2. EXECUTANDO A PROCEDURE E PASSANDO OS VALORES 
-- Note que, dessa forma, somos OBRIGADOS a passar os 3 valores, caso
-- contrário, ocorrerá erro de sintaxe.
-- (No exemplo, chamamos especificando o nome do parâmetro => valor)

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => 2, 
                       p_minUnitPrice => 10.00, 
                       p_productName => 'Louisiana');
END;
/


-- =========================================================================
-- 3. A EVOLUÇÃO: PARÂMETROS OPCIONAIS (DEFAULT VALOR)
-- E se não quiséssemos passar algum desses filtros? Para isso, usamos o
-- DEFAULT NULL na declaração do parâmetro e ajustamos o WHERE do SELECT.
-- =========================================================================

CREATE OR REPLACE PROCEDURE get_product_details4(
  p_supplierId   IN CLIENTE.Product.SupplierId%TYPE  DEFAULT NULL, 
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE   DEFAULT NULL, 
  p_productName  IN CLIENTE.Product.ProductName%TYPE DEFAULT NULL  
)
IS
BEGIN
  FOR product_rec IN (
        SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
        FROM CLIENTE.Product
        -- A sacada aqui é o "OR". Se p_supplierId for nulo, a primeira parte 
        -- do parênteses é verdade e ele ignora a segunda. Se não for nulo,
        -- ele obriga o SupplierId da tabela a ser igual ao p_supplierId passado.
        WHERE (p_supplierId IS NULL OR SupplierId = p_supplierId) 
          AND (p_minUnitPrice IS NULL OR UnitPrice >= p_minUnitPrice) 
          AND (p_productName IS NULL OR ProductName LIKE '%' || p_productName || '%')
        ORDER BY ProductName DESC
  )
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', Produto: ' || product_rec.ProductName || 
                         ', Fornecedor: ' || product_rec.SupplierId || 
                         ', Preco Un.: ' || product_rec.UnitPrice || 
                         ', Pacote: ' || product_rec.Package || 
                         ', Descontinuado: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- 4. EXECUTANDO A SP PREENCHENDO TODOS OS PARÂMETROS OPCIONAIS
-- Tudo continua funcionando normalmente se passarmos todos:

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => 2, 
                       p_minUnitPrice => 10.00, 
                       p_productName => 'Louisiana'); 
END;
/

-- 5. EXECUTANDO COM PARÂMETROS NULL (A ABSTRAÇÃO FUNCIONOU!)
-- Aqui nós só queremos os produtos cujo preço é maior que 10.
-- Ignoramos o fornecedor local e o nome do produto passando "null".

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => null, 
                       p_minUnitPrice => 10.00, 
                       p_productName => null); 
END;
/
