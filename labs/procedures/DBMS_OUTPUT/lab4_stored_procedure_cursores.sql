-- =========================================================================
-- LABORATÓRIO 4: USANDO STORED PROCEDURES PARA CONSULTAS DE DADOS (SELECT)
-- =========================================================================
-- Objetivo: Aprender a armazenar instruções SQL (como SELECTs) dentro 
-- de uma procedure e exibir o resultado no console interativamente.
-- =========================================================================

-- 1. ANALISANDO O SELECT ORIGINAL
-- Abaixo, temos um bloco SQL comum. Se você rodá-lo, o banco retornará uma
-- tabela na sua tela com os produtos ordenados de forma decrescente:

SELECT  Id
      ,ProductName
      ,SupplierId
      ,UnitPrice
      ,Package
      ,IsDiscontinued
  FROM CLIENTE.Product
  ORDER BY ProductName DESC;

-- 2. CRIANDO A STORED PROCEDURE COM O SELECT
-- Agora vamos criar uma Stored Procedure para guardar essa lógica de busca no
-- banco de dados. Isso evita reescrever o SQL e facilita a manutenção.

CREATE OR REPLACE PROCEDURE get_product_details
IS
BEGIN
  -- Aqui iniciamos um Cursor FOR LOOP "implícito".
  -- Ele vai executar o SELECT, criar uma variável chamada "product_rec" com
  -- as colunas desse select, e iterar (repetir) linha a linha o bloco de código
  -- que estiver entre o LOOP e o END LOOP.
  
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      ORDER BY ProductName DESC)
  LOOP
    -- A cada linha lida pela consulta, nós vamos imprimir os valores das colunas 
    -- concatenando o nome da coluna com o valor atual (acessado através do product_rec).
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', Produto: ' || product_rec.ProductName || 
                         ', Fornecedor: ' || product_rec.SupplierId || 
                         ', Preco Un.: ' || product_rec.UnitPrice || 
                         ', Pacote: ' || product_rec.Package || 
                         ', Descontinuado: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- 3. EXECUTANDO A SP E VENDO O RESULTADO NAS MENSAGENS NO CONSOLE
-- Execute o bloco abaixo. A procedure 'get_product_details' buscará os dados,
-- e para cada linha encontrada na tabela, um print (DBMS_OUTPUT) será disparado.

SET SERVEROUTPUT ON;
BEGIN
  get_product_details;
END;
/

-- =========================================================================
-- ENTENDENDO A ESTRUTURA DA PROCEDURE (RESUMO DIDÁTICO)
-- =========================================================================

-- CREATE OR REPLACE PROCEDURE get_product_details: 
-- 1. Cria a SP (ou a substitui, caso já exista com o mesmo nome).
-- 
-- IS (ou AS):
-- 2. Abre a "seção declarativa" da procedure. Caso a gente precisasse
--    criar variáveis locais para auxiliar na rotina, seria aqui (antes do BEGIN).
--    Nesse caso, usamos apenas a palavra IS para iniciar.
-- 
-- BEGIN:
-- 3. Inicia de fato as instruções executáveis da procedure.
--
-- FOR [variavel] IN ( SELECT ... ):
-- 4. É um laço de repetição dinâmico (FOR LOOP Cursor). Ele varre a consula 
--    linha a linha e guarda a linha inteira (atributos/colunas) na variável 
--    especificada ("product_rec").
-- 
-- DBMS_OUTPUT.PUT_LINE(...):
-- 5. Função nativa do Oracle que imprime texto na aba de mensagens do servidor. 
--    Fizemos isso concatenando (usando o símbolo ||) o texto de rotulação com
--    os valores que vieram dentro de "product_rec".
-- 
-- END LOOP;
-- 6. Encerra o escopo do laço FOR, sinalizando que a regra para a linha terminou. 
--    O banco então volta para o passo 4 para ler a próxima linha do SELECT.
-- 
-- END;
-- 7. Encerra o escopo principal (BEGIN) e finaliza o código da procedure.
