/*
Este codigo faz o restore de uma tabela que foi deletada com drop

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

DROP TABLE dw.clientes;

SELECT object_name, original_name, droptime
FROM recyclebin
WHERE original_name = 'CLIENTES';

FLASHBACK TABLE dw.clientes TO BEFORE DROP;

SELECT * FROM dw.clientes;


---> Verificar se a lixeira esta ativada:
SELECT
  name,
  value
FROM v$parameter
WHERE name = 'recyclebin';