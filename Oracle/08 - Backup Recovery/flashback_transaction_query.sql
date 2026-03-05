/*
Script de simulação e restauração de DELETE com COMMIT
utilizando FLASHBACK_TRANSACTION_QUERY no Oracle,
aplicado à tabela DW.CLIENTES em ambiente HML.

Author: Gustavo F. Lima
License: MIT
Created: 2026
*/

SELECT name, db_unique_name FROM v$database;
SELECT instance_name, host_name FROM v$instance;

CREATE TABLE dw.clientes (
  id    NUMBER PRIMARY KEY,
  nome  VARCHAR2(50)
);

INSERT INTO dw.clientes VALUES (1, 'Ana');
INSERT INTO dw.clientes VALUES (2, 'Carlos');
COMMIT;

SELECT * FROM dw.clientes;

DELETE FROM dw.clientes;
COMMIT;

SELECT * FROM dw.clientes;

SELECT
  undo_sql
FROM flashback_transaction_query
WHERE table_name = 'CLIENTES'
ORDER BY commit_scn DESC;

INSERT INTO "DW"."CLIENTES" ("ID","NOME") VALUES (2,'Carlos');
INSERT INTO "DW"."CLIENTES" ("ID","NOME") VALUES (1,'Ana');
COMMIT;

SELECT * FROM dw.clientes;
