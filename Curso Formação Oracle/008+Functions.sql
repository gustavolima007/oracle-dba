
/*==================================================================================
Curso Oracle Completo
Instrutor: Sandro Servino
https://www.linkedin.com/in/sandroservino/?originalSubdomain=pt
https://www.udemy.com/user/sandro-servino-3/

 FUNCTIONS   

As funções ajudam a simplificar seu código. Por exemplo, você 
pode ter um cálculo complexo que aparece em muitas consultas. 
Em vez de incluir a fórmula em cada consulta, você pode criar 
uma função que encapsula a fórmula e a usa em cada consulta.    

OBS:
0.  Existem dezenas de funcoes que ja vem da Oracle como 
SUM(), AVG(), MIN(), MAX(), ETC, mas a idéia aqui 
é criar as nossas. Basta pesquisar no Google que consegue a lista 
completa atualizada das funçoes que já vem com o banco Oracle.
https://docs.oracle.com/cloud/help/pt/analytics-cloud/ACUBI/GUID-4CBCE8D4-CF17-43BD-AAEF-C5D614A8040A.htm#BILUG779

1. O corpo da function consiste em uma instrução de rotina SQL válida. 
   Pode ser uma instrução simples, como SELECT ou INSERT, ou uma instrução 
   composta escrita usando BEGIN e END. As instruções compostas podem 
   conter declarações, loops e outras instruções da estrutura de controle.

3. Stored procedure so podem ser executadas como uma chamada pelo nome mas
   function são executadas com comando SELECT e podem
   ser bastante uteis neste contexto. Functions podem ser usadas em uma 
   instrução SELECT mas Procedures não podem ser usadas em uma 
   instrução SELEC.

Corpo de uma Function no Oracle

CREATE [OR REPLACE] FUNCTION function_name
  [(parameter_name [IN | OUT | IN OUT] type [, ...])]
  RETURN return_datatype
  {IS | AS}
  BEGIN
     < function_body >
  END [function_name];

- Parameters: a lista opcional de parâmetros contém os nomes, 
  os modos e os tipos que esses parâmetros terão. 
  O IN representa o valor que será passado de fora, já o OUT representa 
  que este parâmetro será utilizado para retornar um valor 
  para fora do procedimento.

- Return_datatype: é o tipo de retorno que será realizado. 


==================================================================================*/

-- VAMOS AOS EXEMPLOS 

LAB 1

-- Primeiro, crie o tipo de função PL/SQL

CREATE OR REPLACE FUNCTION ola (ss VARCHAR2)
RETURN VARCHAR2
IS
  result VARCHAR2(50);
BEGIN
  result := 'ola, ' || ss || '!';
  RETURN result;
END;
/

-- De uma olhada que foi criada uma funcao com o nome OLA no SQL DEVELOPER. Veja que clicando com 
-- botão direito do mouse sobre ela, pode executar, deletar (drop), 
-- dar permissão para outros users/schema
-- poder chama-la.

-- PARA CHAMAR A FUNCTION PASSANDO PARAMETRO

SELECT ola('world') FROM DUAL;
SELECT ola('world') as OLA FROM DUAL;
SELECT ola('world');
       
Neste exemplo, você cria uma função chamada ola no Oracle usando a
linguagem PL/SQL. A função recebe um parâmetro ss do tipo VARCHAR2 
e retorna um valor do mesmo tipo. Dentro do bloco PL/SQL da função, 
você usa a variável result para concatenar a saudação "ola, " 
com o valor do parâmetro ss. 
Em seguida, a função retorna o resultado para o select. 

*** Note que utilizamos a cláusula FROM DUAL 
na consulta SELECT porque o Oracle até versão 21c requer uma tabela de 
origem para a chamada da função em uma consulta isolada.

obs: 
PL/SQL é uma linguagem de programação procedural desenvolvida pela Oracle 
Corporation para uso com seu sistema de 
gerenciamento de banco de dados Oracle Database. O nome "PL/SQL" é uma 
abreviação de "Procedural Language/Structured Query Language", 
o que indica que é uma linguagem que combina características de 
linguagens procedurais com recursos de consulta estruturada (SQL).
PL/SQL é uma extensão da linguagem SQL e permite que você escreva 
programas armazenados dentro do banco de dados. 
Esses programas armazenados são conhecidos como procedimentos, 
funções, gatilhos e pacotes, e eles podem ser usados para executar uma 
variedade de tarefas, como processamento de dados, cálculos, 
manipulação de exceções, criação de relatórios e muito mais.
A linguagem PL/SQL oferece suporte a estruturas de controle, 
loops, condicionais, manipulação de exceções, declarações de variáveis, 
entre outros recursos comuns em linguagens de programação procedurais. 
Isso permite que os desenvolvedores criem lógica de 
negócios complexa e realizem operações avançadas diretamente dentro 
do banco de dados Oracle.

---

LAB 2

CREATE OR REPLACE FUNCTION obter_maximo_entre_numeros(
    x IN NUMBER,
    y IN NUMBER)
  RETURN NUMBER
IS
  z_numero NUMBER;
BEGIN
  IF x > y THEN
    z_numero := x;
  ELSE
    z_numero := y;
  END IF;
  RETURN z_numero;
END;
/

-- OBS:
-- A ordem dos campos passados e os tipos de dados precisam bater 
   com a funcao e os campos nao passados, e se tiver
-- campo de saida, ele entenderá que deverá devolver para a variavel 
   que receberá o resultado da function, no caso z_resultado que receberá
-- dados de saida vindo da function, no caso z_numero.

-- PARA CHAMAR A FUNCION 

SET SERVEROUTPUT ON;

DECLARE
  x_numero NUMBER := 23;
  y_numero NUMBER := 45;
  z_resultado NUMBER;
BEGIN
  z_resultado := obter_maximo_entre_numeros(x_numero, y_numero);
  DBMS_OUTPUT.PUT_LINE('Valor maximo obtido entre os valores ' || x_numero ||
   ' e ' || y_numero || ' foi ' || z_resultado);
END;
/

---

LAB 3

SE QUISEREMOS DEVOLVER UM CALCULO MATEMATICO?

-- PARA OS ALUNOS QUE FIZERAM O "CURSO DO SQL SERVER completo 83 HORAS", 
O CREATE FUNCTION  É ASSIM:

CREATE FUNCTION FuncDesconto(
    @qt INT,
    @precounitario DEC(10,2),
    @desconto DEC(4,2)
)
RETURNS DEC(10,2)
AS 
BEGIN
    RETURN @qt * @precounitario * (1 - @desconto);
END;

-- Esta function sera utilizada como apoio a outras storage procedures. 
-- A partir de parametros enviados, de quantidade de produtos, 
-- valor unitario de um produto
-- e percentual de desconto, a function ira retornar desconto para o 
-- produto.

-- -- PARA OS ALUNOS QUE FIZERAM O "CURSO MYSQL completo 123 HORAS", 
-- O CREATE FUNCTION  É ASSIM:

DROP FUNCTION IF EXISTS FuncDesconto;

DELIMITER $$

CREATE FUNCTION FuncDesconto(
    qt INT,
    precounitario DEC(10,2),
    desconto DEC(4,2)
)
RETURNS DEC(10,2) DETERMINISTIC

BEGIN
    RETURN qt * precounitario * (1 - desconto);
END$$

DELIMITER ;

---------------------
-- NO CASO DO ORACLE:
---------------------

CREATE OR REPLACE FUNCTION FuncDesconto(
    qt IN INT,
    precounitario IN NUMBER,
    desconto IN NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN qt * precounitario * (1 - desconto);
END;
/

-- PARA CHAMAR A FUNCTION PASSANDO PARAMETRO NOS OUTROS BANCOS SERIA 
ASSIM:
SELECT FuncDesconto(1,100,.1) valorvenda;

-- *** NO ORACLE ATE VERSAO 21C SERÁ ASSIM, QUANDO NAO TIVERMOS OUTRAS 
TABELAS ENVOLVIDAS, PRECISARÁ USAR UMA TABELA INTERNA DE APOIO CHAMADA 
DUAL

SELECT FuncDesconto(1,100,.1) valorvenda from DUAL;

--

LAB 4

CREATE OR REPLACE FUNCTION NIVELCLIENTE(
    credito IN NUMBER
) 
RETURN VARCHAR2
IS
    NIVELCLIENTE VARCHAR2(20);
BEGIN
    IF credito < 1000 THEN
        NIVELCLIENTE := 'PRATA';
    ELSIF credito < 5000 THEN
        NIVELCLIENTE := 'PLATINA';
    ELSIF credito >= 5000 AND credito <= 10000 THEN
        NIVELCLIENTE := 'OURO';
    ELSE 
        NIVELCLIENTE := 'SUPEROURO';
    END IF;
    -- return the customer level
    RETURN NIVELCLIENTE;
END;
/

-- PARA EXECUTAR O CODIGO ABAIXO.

SET SERVEROUTPUT ON;
BEGIN
    DBMS_OUTPUT.PUT_LINE(NIVELCLIENTE(100));
    DBMS_OUTPUT.PUT_LINE(NIVELCLIENTE(4999));
    DBMS_OUTPUT.PUT_LINE(NIVELCLIENTE(5000));
    DBMS_OUTPUT.PUT_LINE(NIVELCLIENTE(10000));
    DBMS_OUTPUT.PUT_LINE(NIVELCLIENTE(10001));
END;
/

E SE EU QUISER COM O RETORNO FAZER ALGO COM A VARIAVEL NIVEL CLIENTE?


DECLARE
    credito NUMBER;
    nivel_cliente_resultado VARCHAR2(20);
    informacao_final VARCHAR2(50);
BEGIN
    -- Define o valor do crédito
    credito := 10000;

    -- Chama a função e armazena o resultado em nivel_cliente_resultado
    nivel_cliente_resultado := NIVELCLIENTE(credito);

    -- Concatena o resultado com outra informação
    informacao_final := 'VALOR ' || nivel_cliente_resultado;

    -- Imprime a informação final
    DBMS_OUTPUT.PUT_LINE(informacao_final);
END;
/

------------------------------------------

LAB

-- AINDA PODERIA CHAMAR DESTA FORMA

SET SERVEROUTPUT ON;

DECLARE
  retorna VARCHAR2(20); -- Defina o tamanho correto para a variável de retorno
BEGIN
   SELECT NIVELCLIENTE(100) INTO retorna FROM DUAL;
   DBMS_OUTPUT.PUT_LINE('Valor obtido foi ' || retorna);
END;
/

-- DICA: Se você quiser retornar o resultado diretamente sem usar o INTO 
-- ou DBMS_OUTPUT, você pode fazer uso de uma função CASE para
-- nao precisar usar o IF 
-- Aqui está como você pode fazer isso:

-- Primeiro, crie sua função NIVELCLIENTE2 como uma função SQL.

CREATE OR REPLACE FUNCTION NIVELCLIENTE2(
    credito DECIMAL
) 
RETURN VARCHAR2
AS
BEGIN
    RETURN CASE
        WHEN credito < 1000 THEN 'PRATA'
        WHEN credito < 5000 THEN 'PLATINA'
        WHEN credito <= 10000 THEN 'OURO'
        ELSE 'SUPEROURO'
    END;
END;
/

-- DEPOIS CHAME DESTA FORMA:

SELECT NIVELCLIENTE2(100) AS resultado FROM DUAL;
SELECT NIVELCLIENTE2(4999) AS resultado FROM DUAL;

--

LAB 5

-- Este proximo exemplo, demonstra como utilizar a function como apoio 
na execucao de alguma instrucao SQL

SELECT id, quantity, unitprice FROM ORDERITEM;

-- VAMOS ver como podemos chamar a function criada passando os parametros 
-- quantity, unitprice que estao sendo lidos em tempo real pelo select
-- *** AI NESTE CASO, COMO TEMOS TABELAS ENVOLVIDAS, NO CASO ORDERITEM 
-- NAO PRECISAMOS USAR A TABELA DE APOIO DUAL PARA RECEBER RESULTADO 
-- DE UMA FUNCAO.

SELECT 
    id, QUANTITY, UNITPRICE,
    FuncDesconto(Quantity,unitprice,0.1) valorvendafinal
FROM 
   orderitem;

-- SE ESQUECEU O CODIGO INTERNO DA FUNCTION FuncDesconto, 
-- poderá rever o codigo dentro do SQL DEVELOPER.

-- E PODEMOS COM O RESULTADO DO RETORNO DA FUNCTION FUNCDESCONTO 
-- ALIMENTAR FUNCAO SUM
SELECT 
    SUM(FuncDesconto(Quantity,unitprice,0.1)) SOMAVENDASCOMDESCONTO
FROM 
   orderitem;
    

-- --------- TABELAS TEMPORARIAS

-- Tabelas Globais Temporárias:

-- As tabelas globais temporárias são semelhantes às tabelas temporárias 
-- do MySQL E SQL SERVER. 

Abra uma sessão por exemplo Conexaocliente e rode:

-- Criar tabela global temporária
CREATE GLOBAL TEMPORARY TABLE customerBerlin
(
  id NUMBER NOT NULL,
  firstname VARCHAR2(40) DEFAULT NULL,
  lastname VARCHAR2(40) DEFAULT NULL,
  city VARCHAR2(40) DEFAULT NULL,
  country VARCHAR2(40) DEFAULT NULL,
  phone VARCHAR2(20) DEFAULT NULL,
  PRIMARY KEY (id)
)
ON COMMIT PRESERVE ROWS; 
-- OU PODERIA USAR ESTE PARAMETRO: ON COMMIT DELETE ROW

-- VEJA QUE A TABELA FOI CRIADA COM UMA MARCA DE TEMPORARIA

desc customerBerlin;

-- Inserir dados
INSERT INTO customerBerlin
SELECT id, firstname, lastname, city, country, phone
FROM CLIENTE.customer
WHERE city = 'Berlin';
COMMIT;

-- Selecionar dados na mesma sessão
SELECT * FROM customerBerlin;

-- veja que criei uma tabela temporaria chamada customerBerlin 
-- e a querie so ira filtrar estes dados.

-- ABRA UMA NOVA CONEXAO SYS E RODE O COMANDO:

SELECT * FROM CLIENTE.customerBerlin;

-- VAI ATÉ LER A TABELA MAS NAO VAI TRAZER OS DADOS, 
-- QUE ESTAO NA OUTRA SESSAO.

-- VOLTE A SESSAO CLIENTE E RODE
SELECT * FROM CLIENTE.customerBerlin;

-- -- SE DESCONECTE DA SESSAO CLIENTE E CONECTE NOVAMENTE E RODE
SELECT * FROM CLIENTE.customerBerlin;

-- a estrutura da tabela ainda esta lá, mas sem dados. 
-- ISTO É UTIL PARA TER DADOS ENQUANTO A SESSAO QUE
-- A CRIOU E ESTÁ USANDO ESTA TABELA ESTÁ ATIVA E IRÁ LIBERAR ESPACO 
-- QUANDO A SESSAO FOR FECHADA.
-- Poderia ate usar esta estrutura novamente

INSERT INTO customerBerlin
SELECT id, firstname, lastname, city, country, phone
FROM CLIENTE.customer;
COMMIT;
SELECT * FROM customerBerlin;

-- Para deletar a estrutura da tabela temporaria e os dados
truncate table customerBerlin; -- precisa deletar todos os dados antes
drop table customerBerlin;


-- ------------------------FIM


