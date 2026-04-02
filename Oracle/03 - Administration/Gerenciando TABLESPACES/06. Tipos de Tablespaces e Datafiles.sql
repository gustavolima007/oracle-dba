-- ----------------------------------------------------------------------
-- Tópico: 06. Tipos de Tablespaces e Datafiles
-- Objetivo: Explorar as propriedades lógicas internas do banco
-- ----------------------------------------------------------------------

-- 1. Conecte como SYSDBA 
-- conn sys/SuaSenha as sysdba

-- 2. Exibindo os Tipos de Tablespaces do Banco (Permanent, Undo, Temp)
SET LINES 150
COLUMN TABLESPACE_NAME FORMAT A30
COLUMN CONTENTS FORMAT A20
COLUMN BIGFILE FORMAT A10

SELECT TABLESPACE_NAME, CONTENTS, BIGFILE 
  FROM DBA_TABLESPACES;

/* 
 Resumo dos Retornos:
 - PERMANENT: Armazenamento persistente de dados. Foco dos usuários.
 - TEMPORARY (Ex: TEMP): Dados provisórios. Usado para guardar joins pesados (sort, merge)
 - UNDO (Ex: UNDOTBS1): Informações antigas para executar o comando de ROLLBACK num erro 
                        ou manter leituras consistentes entre as sessões concorrentes.
 - BIGFILE: Coluna 'YES' significa que a tablespace aceita 1 único Datafile gigante, 
            e 'NO' significa estrutura Smallfile (Múltiplos Datafiles menores de até 32GB)
*/

-- 3. Visualizar as quotas que os usuários do sistema possuem nesses tipos.
SELECT username, tablespace_name, bytes, max_bytes
  FROM dba_ts_quotas;
