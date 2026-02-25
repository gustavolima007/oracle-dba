# Check Storage - Monitoramento de Espaco e Tablespaces

Este script ajuda a identificar o uso de espaco total, por tablespace e por datafile.

## Como usar
Execute no SQL*Plus (ou ferramenta compativel) conectando como usuario com acesso as visoes `DBA_` e `V$`.

## Script
```sql
-- check_storage.sql
-- Objetivo: Monitoramento de espaco em disco e tablespaces

SET LINESIZE 200
SET PAGESIZE 100
COLUMN tablespace_name FORMAT A30
COLUMN tamanho_gb FORMAT 999,999.99
COLUMN total_gb FORMAT 999,999.99
COLUMN usado_gb FORMAT 999,999.99
COLUMN livre_gb FORMAT 999,999.99
COLUMN pct_usado FORMAT 999.99
COLUMN pct_livre FORMAT 999.99
COLUMN name FORMAT A60

PROMPT =========================================================
PROMPT 1) TAMANHO TOTAL DO BANCO (DATAFILES)
PROMPT Mostra espaco TOTAL alocado em disco
PROMPT =========================================================

SELECT
    ROUND(SUM(bytes)/1024/1024/1024,2) AS tamanho_gb
FROM dba_data_files;


PROMPT =========================================================
PROMPT 2) TAMANHO POR TABLESPACE
PROMPT Identifica quais tablespaces ocupam mais espaco
PROMPT =========================================================

SELECT
    tablespace_name,
    ROUND(SUM(bytes)/1024/1024/1024,2) AS tamanho_gb
FROM dba_data_files
GROUP BY tablespace_name
ORDER BY tamanho_gb DESC;


PROMPT =========================================================
PROMPT 3) USO DETALHADO DE TABLESPACE
PROMPT TOTAL_GB -> alocado | LIVRE_GB -> disponivel
PROMPT USADO_GB -> utilizacao | % USADO / % LIVRE
PROMPT =========================================================

SELECT
    df.tablespace_name,
    ROUND(df.total_bytes / 1024 / 1024 / 1024, 2) AS total_gb,
    ROUND((df.total_bytes - fs.free_bytes) / 1024 / 1024 / 1024, 2) AS usado_gb,
    ROUND(fs.free_bytes / 1024 / 1024 / 1024, 2) AS livre_gb,
    ROUND(((df.total_bytes - fs.free_bytes) / df.total_bytes) * 100, 2) AS pct_usado,
    ROUND((fs.free_bytes / df.total_bytes) * 100, 2) AS pct_livre
FROM
    (SELECT
         tablespace_name,
         SUM(bytes) AS total_bytes
     FROM dba_data_files
     GROUP BY tablespace_name) df,
    (SELECT
         tablespace_name,
         SUM(bytes) AS free_bytes
     FROM dba_free_space
     GROUP BY tablespace_name) fs
WHERE df.tablespace_name = fs.tablespace_name
ORDER BY pct_usado DESC;


PROMPT =========================================================
PROMPT 4) TAMANHO POR DATAFILE
PROMPT Lista cada arquivo fisico do banco
PROMPT =========================================================

SELECT
    name,
    ROUND(bytes/1024/1024/1024,2) AS tamanho_gb
FROM v$datafile
ORDER BY bytes DESC;
```
