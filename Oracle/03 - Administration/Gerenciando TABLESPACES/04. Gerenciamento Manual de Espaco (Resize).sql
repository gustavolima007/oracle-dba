-- ----------------------------------------------------------------------
-- Tópico: 04. Gerenciamento Manual de Espaço (Sem Autoextend)
-- Objetivo: Simular falta de espaço e executar um Resize de Datafile
-- ----------------------------------------------------------------------

-- 1. Conecte como SYSDBA no PDB ativo
-- conn sys/SuaSenha as sysdba
ALTER SESSION SET CONTAINER=ORCLPDB;

-- 2. Criar Tablespace SEM AUTOEXTEND (Apenas 2MB fixo)
CREATE TABLESPACE tablespace_pequena 
  DATAFILE '/tmp/tbspace_pequena.dbf' SIZE 2M;

-- 3. Forçar um preenchimento exagerado para estourar o limite de 2MB
-- Vamos criar uma tabela com base nos All Objectos do banco.
CREATE TABLE NOVO_USER_LAB.tabela_gigante TABLESPACE tablespace_pequena
  AS SELECT * FROM ALL_OBJECTS;
  
-- !! Isso provavelmente vai retornar um erro parecido com isso:
-- ORA-01652: unable to extend temp segment by 128 in tablespace TABLESPACE_PEQUENA

-- 4. Diagnóstico: Verificar o uso de Datafiles vs Segmentos
SELECT TABLESPACE_NAME, FILE_NAME, TO_CHAR(BYTES/1024/1024) AS SIZE_MB 
  FROM DBA_DATA_FILES WHERE TABLESPACE_NAME = 'TABLESPACE_PEQUENA';

SELECT TABLESPACE_NAME, TO_CHAR(SUM(BYTES)/1024/1024) MB 
  FROM DBA_SEGMENTS 
 WHERE TABLESPACE_NAME = 'TABLESPACE_PEQUENA'
 GROUP BY TABLESPACE_NAME;

-- 5. Solução MANUAL: Executar um resize do próprio datafile via banco
ALTER DATABASE DATAFILE '/tmp/tbspace_pequena.dbf' RESIZE 50M;

-- 6. Tentar recriar e popular de novo. Vai dar sucesso
CREATE TABLE NOVO_USER_LAB.tabela_gigante TABLESPACE tablespace_pequena
  AS SELECT * FROM ALL_OBJECTS;
