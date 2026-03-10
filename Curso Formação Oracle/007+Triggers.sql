
/*==================================================================================
Curso Oracle Completo
Instrutor: Sandro Servino
https://www.linkedin.com/in/sandroservino/?originalSubdomain=pt
https://www.udemy.com/user/sandro-servino-3/

 TRIGGER (gatilhos)                                      

- Triggers são stored procedures especiais executados automaticamente 
  em resposta aos eventos de objeto de banco de dados 
(INSERT, UPDATE e DELETE nas tabelas.).

- *** Triggers no Oracle podem ser executados ANTES ou DEPOIS 
das operações de INSERT, UPDATE e DELETE de registros.

VANTAGENS:

- Parte do processamento que seria executado na aplicação é executado 
  no banco da dados, 
  aliviando recursos do servidor de aplicacao ou maquina cliente.
- Facilita a manutenção, sem que seja necessário alterar o código fonte 
  da aplicação. 
  Em alguns casos consegue resolver um problema da aplicacao quando nao 
  tem acesso ao codigo fonte da aplicacao.
- As triggers fornecem outra maneira de verificar a integridade dos dados.
- As triggers fornecem uma maneira alternativa de executar tarefas 
  agendadas. Ao usar triggers você não precisa 
  esperar que os eventos programados sejam executados, porque as triggers 
  são chamados automaticamente antes 
  ou depois que uma alteração é feita nos dados em uma tabela.
- As triggers podem ser úteis para auditar as alterações de dados nas 
  tabelas.

DESVANTAGEM:

- Algum USUÁRIO, que tenha acesso direto com privilegio adequado ao 
  banco de dados, poderá visualizar e alterar 
  o processamento realizado pela trigger, desabilitar ou deletar a trigger.
- Requer maior conhecimento de manipulação do banco de dados (SQL) 
  para realizar as operações internamente.

*IMPORTANTE:
- Poderá impactar na performance de forma negativa, quando grande 
  quantidade de operacoes de alteracao na tabela ocorre.
  Uma Trigger é ativada para cada linha que é inserida, atualizada 
  ou excluída. Por exemplo, se uma tabela 
  tiver 1.000.000 linhas inseridas, atualizadas ou excluídas, o gatilho 
  é automaticamente invocado e pode no pior caso ser executado
  1.000.000 vezes para as 1.000.000 linhas afetadas, dependendo de como 
  foi feito (ex> uso de cursores e whiles dentro da trigger). 
 - Um simples insert em uma tabela que tem trigger e que esta trigger
  realiza mudanca em varias tabelas e se cada uma destas tabelas tiver 
  outras triggers, todas serao chamadas e pode ter problemas serios de 
  performance.
 - Para manter transações atômicas e duráveis, qualquer objeto impactado 
  por um gatilho manterá uma transação aberta até que o gatilho 
  (e todos os 
  gatilhos subsequentes) sejam concluídos. Isso significa que gatilhos 
  longos não apenas farão as transações durar mais, 
  mas também manterão os bloqueios e farão com que a contenção dure mais. 

OBS:

1. Näo se pode chamar uma trigger como é feito com Stored Procedures
2. No Oracle, as triggers, são executados em conjunto com operações 
  em tabelas como inclusão, update e exclusão.

==================================================================================*/

-- Exemplo de criacao de trigger. Vamos criar uma tabela que ira 
   servir de log para 
-- guardar todas as transacoes realizadas em uma tabela

-- LAB 1

-- CRIANDO A TABELA QUE IRA GUARDAR OS DADOS DAS TRANSACOES
 REALIZADAS NA TABELA DE PRODUTO

CREATE TABLE produto_auditoria
(

    productid NUMBER NOT NULL,
    productname VARCHAR2(50) NOT NULL,
    SupplierId NUMBER NOT NULL,
    UnitPrice NUMBER(12,2) NOT NULL,
    package VARCHAR2(30) NOT NULL,
    IsDiscontinued NUMBER(1) NOT NULL,
    updatedat DATE NOT NULL,
    operation CHAR(3) NOT NULL,
    CHECK(operation = 'INS' or operation='DEL')
);
/

-- ---------------------------------------------------------

CREATE OR REPLACE TRIGGER trg_produto_auditoria
AFTER INSERT OR DELETE ON Product
FOR EACH ROW
DECLARE
BEGIN
    IF INSERTING THEN
        INSERT INTO produto_auditoria (
            productid,
            productname,
            SupplierId,
            UnitPrice,
            package,
            IsDiscontinued,
            updatedat,
            operation
        )
        VALUES (
            :NEW.id,
            :NEW.productname,
            :NEW.SupplierId,
            :NEW.UnitPrice,
            :NEW.package,
            :NEW.IsDiscontinued,
            SYSTIMESTAMP,
            'INS'
        );
    ELSIF DELETING THEN
        INSERT INTO produto_auditoria (
            productid,
            productname,
            SupplierId,
            UnitPrice,
            package,
            IsDiscontinued,
            updatedat,
            operation
        )
        VALUES (
            :OLD.id,
            :OLD.productname,
            :OLD.SupplierId,
            :OLD.UnitPrice,
            :OLD.package,
            :OLD.IsDiscontinued,
            SYSTIMESTAMP,
            'DEL'
        );
    END IF;
END;
/

-- VAMOS INSERIR DADOS NA TABELA DE PRODUTO
-- E DEPOIS VAMOS VER COMO FICOU OS DADOS NA TABELA PRODUTO_AUDITORIA
----> Por GL:
CREATE TABLE Product
(
    ID NUMBER NOT NULL,
    PRODUCTNAME VARCHAR2(50) NOT NULL,
    SUPPLIERID NUMBER NOT NULL,
    UNITPRICE NUMBER(12,2) NOT NULL,
    PACKAGE VARCHAR2(30) NOT NULL,
    ISDISCONTINUED NUMBER(1) NOT NULL,
    CONSTRAINT PK_PRODUCT PRIMARY KEY (ID)
);

---
INSERT INTO PRODUCT (
    ID,
    PRODUCTNAME,
    SUPPLIERID,
    UNITPRICE,
    PACKAGE,
    ISDISCONTINUED
)
VALUES (
    201,                   -- Valor para ID
    'Produto A',         -- Valor para PRODUCTNAME
    1,                 -- Valor para SUPPLIERID
    19.99,               -- Valor para UNITPRICE
    'Pacote A',          -- Valor para PACKAGE
    0                    -- Valor para ISDISCONTINUED (0 ou 1)
);

DELETE FROM PRODUCT WHERE ID = 201;

COMMIT;

select * from PRODUCT WHERE ID = 201;
select * from produto_auditoria;


-- ------------------------FIM

