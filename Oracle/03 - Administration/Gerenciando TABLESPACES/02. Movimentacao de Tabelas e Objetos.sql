-- ----------------------------------------------------------------------
-- Tópico: 02. Movimentação de Tabelas e Objetos
-- Objetivo: Mudar tabelas de uma tablespace para outra sem downtime
-- ----------------------------------------------------------------------

-- 1. Conecte como SYSDBA (SQLcl) e vá para o PDB
-- conn sys/SuaSenha as sysdba
ALTER SESSION SET CONTAINER=ORCLPDB;

-- 2. Opcional: Crie uma tablespace destino mais rápida (ex: simulação de disco SSD)
CREATE TABLESPACE tablespace_ssd_lab
  DATAFILE '/tmp/tbspace_ssd_lab.dbf' SIZE 20M
  AUTOEXTEND ON NEXT 10M MAXSIZE 200M;

-- 3. Confirmando em qual tablespace a tabela está atualmente
COLUMN table_name FORMAT A20
COLUMN tablespace_name FORMAT A30

SELECT table_name, tablespace_name
  FROM dba_tables
 WHERE owner = 'NOVO_USER_LAB' AND TABLE_NAME = 'MINHA_TABELA_LAB';

-- 4. Mover a tabela "Quente" para a tablespace SSD
-- MOVE ONLINE: Não trava o sistema enquanto transfere dados
-- PARALLEL 2: Usa até 2 threads/CPUs para acelerar a transferência
-- COMPRESS: Compacta os dados durante o processo para economizar espaço
ALTER TABLE NOVO_USER_LAB.minha_tabela_lab
  MOVE ONLINE TABLESPACE tablespace_ssd_lab
  PARALLEL 2 COMPRESS;

-- 5. Validando a mudança e verificando a compressão
SELECT table_name, tablespace_name, compression
  FROM dba_tables
 WHERE owner = 'NOVO_USER_LAB' AND TABLE_NAME = 'MINHA_TABELA_LAB';

-- 6. Removendo a compactação (se for necessário posteriormente)
ALTER TABLE NOVO_USER_LAB.minha_tabela_lab
  MOVE ONLINE TABLESPACE tablespace_ssd_lab
  PARALLEL 2 NOCOMPRESS;
