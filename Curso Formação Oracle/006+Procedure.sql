
/*==================================================================================
Curso Oracle Completo
Instrutor: Sandro Servino
https://www.linkedin.com/in/sandroservino/?originalSubdomain=pt
https://www.udemy.com/user/sandro-servino-3/

 STORED PROCEDURE (SP)                                         

- As Stored Procedures (procedimentos armazenados) do Oracle são usados 
- para agrupar uma ou mais instruções SQL em unidades lógicas. 
- As Stored Procedures são armazenadas como objetos nomeados no servidor 
- de banco de dados do Oracle.
- Pode ser uma forma de minimizar o processamento do lado da aplicacao, 
- principalmente web e minimizar trafego de codigos pesados pela rede

Em geral, a STORED PROCEDURE têm as seguintes vantagens:

- Ela roda diretamente na camada do banco de dados, de forma a reduzir 
- a ocupação da largura de banda da rede e o atraso na execução da tarefa 
- de consulta.
- Ela melhora a capacidade de reutilização e manutenção do código, 
- agrega regras de negócios e melhora a segurança (posso por exemplo dar 
- acesso a sp e nao tabela diretamente).
- O servidor armazenará em cache (memória ram) o plano que o otimizador 
- de query usou de acordo com parametros usados e pode reaproveita-lo na 
- execução das Stored Procedures, o que pode reduzir a carga de execução 
- repetida. Nao perde tempo em a cada chamada ter que verificar a sintaxe
- dos comandos internos e nao tem que compilar novamente.

Como tudo na vida, existem vantagens e desvantagens. AS SPs também têm 
alguns desvantagens:

- O Oracle não fornece boas ferramentas de desenvolvimento e depuração, 
  portanto, é relativamente difícil depurar SPs.

- A flexibilidade da linguagem SQL em si não é tão alta quanto a da 
  linguagem de programação de aplicativos e é relativamente básica.

- As SPs também podem aumentar a complexidade da implantação do 
  aplicativo. Não apenas o código do aplicativo e as tabelas de banco 
  de dados precisam ser implantados, mas também as SPs precisam ser 
  implantados, e se precisar migrar de sistema gerenciador de banco de 
  dados, voce terá que reescrever parte de todos os codigos SQL das SPs.

- *** No caso do Oracle, o plano de execução de cada SP com parametros 
      diferentes é armazenado no cache (memória ram) de forma independente,
      evitando assim um problema que o ocorre no sql server ate a versao
      2019 chamada parameter sniff, MAS
  *** Se muitas conexões chamarem a mesma SP com parametros diferentes, 
      o armazenamento de planos de execucao diferetes em cache 
      podera causar um desperdício de recursos (memória ram).
  *** Reutilização de Planos de Execução: O Oracle busca reutilizar 
      os planos de execução sempre que possível, para evitar 
      o desperdício de recursos e melhorar o desempenho geral do sistema. 
      Se várias conexões chamarem a mesma instrução SQL ou procedimento 
      armazenado (SP), o Oracle tentará reutilizar o plano de execução 
      já existente em cache.

- O código SQL da SP é difícil de interpretar. É difícil analisar um 
  procedimento com baixa performance por exemplo, quando existe um 
  procedimento com muitas instruçóes SQL dentro.


==================================================================================*/

- LAB 1

-- CRIANDO NOSSA PRIMEIRA STORED PROCEDURE

CREATE OR REPLACE PROCEDURE helloOracle AS 
  
BEGIN
   /*Exibir o resultado*/  
   DBMS_OUTPUT.PUT_LINE('HELLO WORLD!'); 
END;

-- VERIFIQUE NO MENU LATERAL Procedures que foi criado uma nova SP.


-- AGORA VAMOS EXECUTAR

SET SERVEROUTPUT ON;
BEGIN
  helloOracle;
END;
/

-- VAMOS A OUTRO EXEMPLO QUE RETORNA A QUANTIDADE DE VENDAS DA 
NOSSA TABELA ORDER DO SCHEMA CLIENTE

CREATE OR REPLACE PROCEDURE QTVENDAS AS 
  SOMAVENDAS number;
BEGIN
   SELECT SUM(TOTALAMOUNT) INTO SOMAVENDAS FROM CLIENTE."order";
   /*Exibir o resultado*/  
   DBMS_OUTPUT.PUT_LINE('Soma de Vendas: ' || SOMAVENDAS);
    
END;
/

-- VAMOS EXECUTAR ESTE CODIGO:

SET SERVEROUTPUT ON;
BEGIN
  QTVENDAS;
END;
/


-- MAIS EXEMPLO, AGORA PASSANDO UM PARAMETRO PARA A STORED PROCEDURE 
E RECEBENDO OUTRO DE SAIDA

Se você deseja retornar valores específicos de cada coluna selecionada 
no SELECT e disponibilizá-los como variáveis de saída 
da stored procedure para uso posterior fora da procedure, 
você pode fazer uso de parâmetros OUT. Aqui está um exemplo de como
fazer isso:

Vamos a um exemplo simples, disponibilizado no site: 
https://www.devmedia.com.br/parametro-de-saida-stored-procedures-em-pl-sql/24321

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


-- Vamos a outros exemplos, com utilizacao de logica com uso do IF 
dentro de uma stored procedure:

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


-- VAMOS AUMENTAR UM POUCO A COMPLEXIDADE

-- LAB 2

-- RODE ESTE SIMPLES CODIGO

SELECT  Id
      ,ProductName
      ,SupplierId
      ,UnitPrice
      ,Package
      ,IsDiscontinued
  FROM CLIENTE.Product
  ORDER BY ProductName DESC;

-- AGORA VAMOS CRIAR UMA STORED PROCEDURE PARA DEIXAR ESTE CODIGO SQL GUARDADO NO BANCO COMO UMA STORED PROCEDURE.
-- STORED PROCEDURE NO ORACLE PARA SELECIONAR DADOS DE UMA TABELA.

CREATE OR REPLACE PROCEDURE get_product_details
IS
BEGIN
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', ProductName: ' || product_rec.ProductName || 
                         ', SupplierId: ' || product_rec.SupplierId || 
                         ', UnitPrice: ' || product_rec.UnitPrice || 
                         ', Package: ' || product_rec.Package || 
                         ', IsDiscontinued: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- PARA EXECUTAR, RODE CODIGO ABAIXO:

SET SERVEROUTPUT ON;
BEGIN
  get_product_details;
END;
/

-- EXPLICANDO A SP

CREATE OR REPLACE PROCEDURE get_product_details: 
Inicia a criação de uma nova stored procedure chamada 
get_product_details ou substitui a definição existente, se já existir.

IS: Indica o início da seção declarativa da stored procedure, 
onde são declaradas variáveis e constantes. Poderia usar AS.

FOR product_rec IN (...) LOOP: Inicia um loop que percorre os registros 
da consulta definida entre parênteses. 
Neste caso, a consulta seleciona os campos Id, ProductName, SupplierId, 
UnitPrice, Package e IsDiscontinued da tabela CLIENTE.Product, 
ordenados pelo nome do produto (ProductName) em ordem decrescente.

DBMS_OUTPUT.PUT_LINE(...): Dentro do loop, para cada registro selecionado 
da consulta, este comando imprime na saída (DBMS_OUTPUT) 
uma linha de texto que combina os valores dos campos do registro. 
Isso resultará em uma lista de detalhes de produtos impressos no console.

END LOOP;: Encerra o loop que percorre os registros da consulta.

END;: Encerra a definição da stored procedure.


vAMOS A OUTRO EXEMPLO

-- Parameters nas Stored Procedure

CREATE OR REPLACE PROCEDURE get_product_details2(
  p_supplierId IN CLIENTE.Product.SupplierId%TYPE
)
IS
BEGIN
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      WHERE SupplierId = p_supplierId
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', ProductName: ' || product_rec.ProductName || 
                         ', SupplierId: ' || product_rec.SupplierId || 
                         ', UnitPrice: ' || product_rec.UnitPrice || 
                         ', Package: ' || product_rec.Package || 
                         ', IsDiscontinued: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

DICA:
p_supplierId IN CLIENTE.Product.SupplierId%TYPE: 
Define um parâmetro de entrada chamado p_supplierId do mesmo 
tipo que o campo SupplierId na tabela Product do esquema CLIENTE.

-- PARA EXECUTAR, RODE

SET SERVEROUTPUT ON;
BEGIN
  get_product_details2(p_supplierId => 2); -- Substitua 2 pelo valor desejado
END;
/
-- Este codigo SQL irá chamar o procedimento get_product_details2 
com o valor p_supplierId 


-- Passando mais de 1 Parametro para a Stored Procedure

CREATE OR REPLACE PROCEDURE get_product_details3(
  p_supplierId IN CLIENTE.Product.SupplierId%TYPE,
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE
)
IS
BEGIN
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      WHERE SupplierId = p_supplierId AND UnitPrice >= p_minUnitPrice
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', ProductName: ' || product_rec.ProductName || 
                         ', SupplierId: ' || product_rec.SupplierId || 
                         ', UnitPrice: ' || product_rec.UnitPrice || 
                         ', Package: ' || product_rec.Package || 
                         ', IsDiscontinued: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/


-- Agora chame a PROCEDURE passando os 2 parametros

SET SERVEROUTPUT ON;
BEGIN
  get_product_details3(p_supplierId => 2, p_minUnitPrice => 10.00); -- Substitua os valores pelos desejados
END;
/

-- USANDO LIKE NA BUSCA, com 3 parametros de entrada

CREATE OR REPLACE PROCEDURE get_product_details4(
  p_supplierId IN CLIENTE.Product.SupplierId%TYPE,
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE,
  p_productName in CLIENTE.Product.ProductName%TYPE -- Adicionado este novo parâmetro
)
IS
BEGIN
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      WHERE SupplierId = p_supplierId AND 
                            UnitPrice >= p_minUnitPrice AND 
                            ProductName LIKE '%' || p_productName || '%' -- Use o operador LIKE com o novo parâmetro
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', ProductName: ' || product_rec.ProductName || 
                         ', SupplierId: ' || product_rec.SupplierId || 
                         ', UnitPrice: ' || product_rec.UnitPrice || 
                         ', Package: ' || product_rec.Package || 
                         ', IsDiscontinued: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- PARA EXECUTAR

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => 2, p_minUnitPrice => 10.00, p_productName => 'Louisiana'); -- Substitua os valores pelos desejados
END;
/


-- Criação de parâmetros opcionais

-- Ao executar Stored Procedure ProductList4, você deve passar todos 
-- os três argumentos correspondentes aos três parâmetros.
-- MAS SE QUISESSEMOS ABSTRAIR UM DOS PARAMETROS NAO PASSANDO?

CREATE OR REPLACE PROCEDURE get_product_details4(
  p_supplierId IN CLIENTE.Product.SupplierId%TYPE DEFAULT NULL, -- Adicionado DEFAULT NULL para parâmetros opcionais
  p_minUnitPrice IN CLIENTE.Product.UnitPrice%TYPE DEFAULT NULL, -- Adicionado DEFAULT NULL para parâmetros opcionais
  p_productName in CLIENTE.Product.ProductName%TYPE DEFAULT NULL -- Adicionado DEFAULT NULL para parâmetros opcionais
)
IS
BEGIN
  FOR product_rec IN (SELECT Id, ProductName, SupplierId, UnitPrice, Package, IsDiscontinued
                      FROM CLIENTE.Product
                      WHERE (p_supplierId IS NULL OR SupplierId = p_supplierId) AND 
                            (p_minUnitPrice IS NULL OR UnitPrice >= p_minUnitPrice) AND 
                            (p_productName IS NULL OR ProductName LIKE '%' || p_productName || '%') -- Use o operador LIKE com o novo parâmetro
                      ORDER BY ProductName DESC)
  LOOP
    DBMS_OUTPUT.PUT_LINE('Id: ' || product_rec.Id || 
                         ', ProductName: ' || product_rec.ProductName || 
                         ', SupplierId: ' || product_rec.SupplierId || 
                         ', UnitPrice: ' || product_rec.UnitPrice || 
                         ', Package: ' || product_rec.Package || 
                         ', IsDiscontinued: ' || product_rec.IsDiscontinued);
  END LOOP;
END;
/

-- PARA EXECUTAR

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => 2, p_minUnitPrice => 10.00, p_productName => 'Louisiana'); -- Substitua os valores pelos desejados
END;
/


-- PARA EXECUTAR

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => 2, p_minUnitPrice => 10.00, p_productName => 'Louisiana'); -- Substitua os valores pelos desejados
END;
/

-- AGORA COM NULLS, VEJA QUE AQUI TROUXE TODOS QUE TINHA O MINUNITPRICE MAIOR QUE 10 E IGUINOROU OS OUTROS FILTROS.

SET SERVEROUTPUT ON;
BEGIN
  get_product_details4(p_supplierId => null, p_minUnitPrice => 10.00, p_productName => null); -- Substitua os valores pelos desejados
END;
/

-- E SE QUISERMOS CRIAR UMA SP COM TRANSACOES EM BLOCO ?

CREATE OR REPLACE PROCEDURE INSEREDADOS AS 

BEGIN

 DECLARE
   v_error_message VARCHAR2(4000);
 BEGIN
  SAVEPOINT start_transaction;  -- Inicia um ponto de salvamento para a transação

  -- Inserir dados na tabela SUPPLIER
  INSERT INTO CLIENTE.SUPPLIER (ID, COMPANYNAME, CONTACTNAME, CONTACTTITLE, CITY, COUNTRY, PHONE, FAX)
  VALUES (400, 'Supplier Company', 'John Doe', 'CEO', 'City A', 'Country A', '123-456-7890', '123-456-7891');

  -- Inserir dados na tabela CUSTOMER
  -- ERRO, SIMULANDO UM CODIGO ERRADO AQUI, ALTERANDO O NOME DA TABELAS CUSTOMER PARA CUSTOME
  INSERT INTO CLIENTE.CUSTOMER (ID, FIRSTNAME, LASTNAME, CITY, COUNTRY, PHONE)
  VALUES (400, 'Jane', 'Doe', 'City B', 'Country B', '987-654-3210');

  -- Inserir dados na tabela PRODUCT
  INSERT INTO CLIENTE.PRODUCT (ID, PRODUCTNAME, SUPPLIERID, UNITPRICE, PACKAGE, ISDISCONTINUED)
  VALUES (400, 'Product 100', 400, 19.99, 'Package A', 0);

  -- Commit da transação se tudo der certo
  COMMIT;

  EXCEPTION
   WHEN DUP_VAL_ON_INDEX THEN
       v_error_message := SQLERRM;
       raise_application_error (-20001,v_error_message);
       ROLLBACK TO SAVEPOINT start_transaction; 

   WHEN ZERO_DIVIDE THEN 
       v_error_message := SQLERRM;
       raise_application_error (-20001,v_error_message);
       ROLLBACK TO SAVEPOINT start_transaction; 
       
   WHEN NO_DATA_FOUND THEN
      v_error_message := SQLERRM;
       raise_application_error (-20001,v_error_message);
       ROLLBACK TO SAVEPOINT start_transaction; 

   WHEN OTHERS THEN
       v_error_message := SQLERRM;
       raise_application_error (-20001,v_error_message);
      ROLLBACK TO SAVEPOINT start_transaction; 
 END;

END;
/

SET SERVEROUTPUT ON;
BEGIN
  INSEREDADOS;
END;
/

SELECT * FROM CLIENTE.SUPPLIER;
SELECT * FROM CLIENTE.customer;
SELECT * FROM CLIENTE.PRODUCT;

-- ------------------------------------------------

-- Oracle Dynamic SQL

-- exemplo simples

CREATE OR REPLACE PROCEDURE dynamic_sql_example AS
  v_sql VARCHAR2(1000);
  v_result NUMBER;
BEGIN
  -- Construir o SQL dinamicamente
  v_sql := 'SELECT COUNT(*) FROM customer';

  -- Executar o SQL dinâmico usando EXECUTE IMMEDIATE
  EXECUTE IMMEDIATE v_sql INTO v_result;

  -- Exibir o resultado
  DBMS_OUTPUT.PUT_LINE('Número de clientes: ' || v_result);
END;
/

SET SERVEROUTPUT ON;
BEGIN
  dynamic_sql_example;
END;
/

-- exemplo 2

CREATE OR REPLACE PROCEDURE dynamic_sql_example2(
  p_table_name IN VARCHAR2
) AS
  v_sql VARCHAR2(1000);
  v_result NUMBER;
BEGIN
  -- Construir o SQL dinamicamente
  v_sql := 'SELECT COUNT(*) FROM ' || p_table_name;

  -- Executar o SQL dinâmico usando EXECUTE IMMEDIATE
  EXECUTE IMMEDIATE v_sql INTO v_result;

  -- Exibir o resultado
  DBMS_OUTPUT.PUT_LINE('Numero de registros na tabela ' || p_table_name || ': ' || v_result);
EXCEPTION
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Erro: ' || SQLERRM);
END;
/

-- PARA EXECUTAR

SET SERVEROUTPUT ON;
BEGIN
  dynamic_sql_example2(p_table_name => 'customer'); -- Substitua pelo nome da tabela desejada
END;
/

SET SERVEROUTPUT ON;
BEGIN
  dynamic_sql_example2(p_table_name => 'PRODUCT'); -- Substitua pelo nome da tabela desejada
END;
/

DICA: CUIDADO COM SQL DINAMIC EM QUALQUER BANCO RELACIONAL, AINDA MAIS 
COM USO DE GERADORES DE RELATORIOS
DINAMICOS QUE EXISTEM EM MUITAS APLICACOES, PORQUE PODE SER QUE NAO 
EXISTAM INDICES PARA ATENDER COM PERFORMANCE 
OS DESEJOS DOS USUARIOS E AINDA PODE TER PROBLEMAS DE SEGURANÇA 
COM SQL INJECTION. 

APENAS PARA DAR UM EXEMPLO DE UM PROBLEMA DE SQL INJECTION. 
O HACKER PODERIA EM UM SITE QUE SOLICITA
UM CODIGO ESPECIFICO DE UM CLIENTE PARA TRAZER INFORMACOES APENAS
DELE, PODERIA INCLUIR UM TEXTO E ASSIM RECUPERAR TODOS OS DADOS DE 
UMA TABELA, NESTE CASO DE TODOS OS CLIENTES.

LAB

RODE O CODIGO ABAIXO

DECLARE
    v_query VARCHAR2(1000);
    v_result SYS_REFCURSOR;
    v_customer CUSTOMER%ROWTYPE;
    v_id CHAR(40) := &ID; -- Defina o valor do ID que deseja passar para a consulta
BEGIN
    -- Simulando uma vulnerabilidade de SQL Injection
    v_query := 'SELECT * FROM CUSTOMER WHERE ID = ' || v_id; 
    -- entre com valor 1 por exemplo

    -- O usuário malicioso poderia inserir algo como 1 || ' or 1=1'
    -- que faria a consulta retornar todos os registros da tabela CUSTOMER

    -- Abrindo cursor
    OPEN v_result FOR v_query;

    -- Loop para recuperar os resultados
    LOOP
        FETCH v_result INTO v_customer;
        EXIT WHEN v_result%NOTFOUND;

        -- Processamento dos resultados, aqui você pode fazer o que quiser com os dados
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_customer.ID || ', NAME: ' || v_customer.firstname || ', CITY: ' || v_customer.CITY);
        
         DBMS_OUTPUT.PUT_LINE('ID: ' || v_id);
         DBMS_OUTPUT.PUT_LINE('QUERY: ' || v_QUERY);
         
    END LOOP;

    -- Fechando cursor
    CLOSE v_result;
END;
/

Este código PL/SQL é um bloco anônimo que demonstra uma possível 
vulnerabilidade de injeção de SQL. Vou explicar linha por linha:

DECLARE: Esta é a seção onde as variáveis locais são declaradas.

v_query VARCHAR2(1000);: Declara uma variável v_query do tipo VARCHAR2, 
que será usada para armazenar a consulta SQL.

v_result SYS_REFCURSOR;: Declara uma variável v_result do tipo 
SYS_REFCURSOR, que será usada para armazenar o cursor resultante 
da execução da consulta.

v_customer CUSTOMER%ROWTYPE;: Declara uma variável v_customer do 
tipo %ROWTYPE, que corresponde a uma linha na tabela CUSTOMER.

v_id CHAR(40) := &ID;: Declara uma variável v_id do tipo CHAR(40) 
e a inicializa com o valor fornecido pelo usuário ao ser solicitado 
pelo SQL*Plus por meio da substituição de variáveis (&ID).

BEGIN: Início do bloco PL/SQL.

v_query := 'SELECT * FROM CUSTOMER WHERE ID = ' || v_id;: 
Constrói uma consulta SQL na variável v_query, que seleciona todos os 
campos da tabela CUSTOMER onde o ID é igual ao valor armazenado em 
v_id. Esta linha é vulnerável a injeção de SQL, pois o valor de v_id 
é simplesmente concatenado à string da consulta SQL sem qualquer 
validação ou sanitização.

OPEN v_result FOR v_query;: Abre um cursor v_result para a consulta 
armazenada em v_query.

LOOP: Início de um loop.

FETCH v_result INTO v_customer;: Recupera cada linha do resultado 
da consulta e armazena na variável v_customer.

EXIT WHEN v_result%NOTFOUND;: Sai do loop quando não houver mais linhas 
a serem recuperadas do cursor.

DBMS_OUTPUT.PUT_LINE('ID: ' || v_customer.ID || ', NAME: ' || v_customer.firstname || ', CITY: ' || v_customer.CITY);: Exibe os dados recuperados para cada linha, incluindo o ID, nome e cidade do cliente.

DBMS_OUTPUT.PUT_LINE('ID: ' || v_id);: 
Exibe o valor do ID que foi usado na consulta.

DBMS_OUTPUT.PUT_LINE('QUERY: ' || v_QUERY);: 
Exibe a consulta SQL que foi executada.

END LOOP;: 
Fim do loop.

CLOSE v_result;: 
Fecha o cursor após o loop.

END;: 
Fim do bloco PL/SQL.

Este código demonstra como uma simples concatenação de strings 
na construção de uma consulta SQL pode levar a uma vulnerabilidade 
de injeção de SQL, onde um usuário mal-intencionado poderia manipular 
o valor do ID para executar comandos SQL não autorizados.

--------------------------------

PARA MINIMIZAR ESTE RISCO DEVEMOS NAO TRABALHAR COM CONCATENACAO
 DE VARIAVEIS || MAS SIM COLOCAR A VARIAVEL DENTRO DAS STRINGS 
COM TECNICA DE BIND CONFORME ABAIXO.

DECLARE
    v_query VARCHAR2(1000);
    v_result SYS_REFCURSOR;
    v_customer CUSTOMER%ROWTYPE;
    v_id CHAR(40) := &ID; -- Defina o valor do ID que deseja passar para a consulta
BEGIN
    -- Simulando uma vulnerabilidade de SQL Injection
    v_query := 'SELECT * FROM CUSTOMER WHERE ID = :v_id';

     -- entre com valor 1 por exemplo

    -- O usuário malicioso poderia inserir algo como 1 || ' or 1=1'
    -- que faria a consulta retornar todos os registros da tabela CUSTOMER


    -- Abrindo cursor
    OPEN v_result FOR v_query USING v_id;

    -- Loop para recuperar os resultados
    LOOP
        FETCH v_result INTO v_customer;
        EXIT WHEN v_result%NOTFOUND;

        -- Processamento dos resultados, aqui você pode fazer o que quiser com os dados
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_customer.ID || ', NAME: ' || v_customer.firstname || ', CITY: ' || v_customer.CITY);
        
        DBMS_OUTPUT.PUT_LINE('ID: ' || v_id);
        DBMS_OUTPUT.PUT_LINE('QUERY: ' || v_QUERY);
    END LOOP;

    -- Fechando cursor
    CLOSE v_result;
END;
/

--------------------------------------------------

-- DELETANDO STORED 

DROP PROCEDURE cliente.dynamic_sql_example;



-- ------------------------FIM

