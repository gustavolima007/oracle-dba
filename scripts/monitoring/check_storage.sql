-- check_storage.sql
-- Objetivo: Monitoramento de espaço em disco e tablespaces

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
PROMPT Mostra espaço TOTAL alocado em disco
PROMPT =========================================================

SELECT
    ROUND(SUM(bytes)/1024/1024/1024,2) AS tamanho_gb
FROM dba_data_files;


PROMPT =========================================================
PROMPT 2) TAMANHO POR TABLESPACE
PROMPT Identifica quais tablespaces ocupam mais espaço
PROMPT =========================================================

SELECT
    tablespace_name,
    ROUND(SUM(bytes)/1024/1024/1024,2) AS tamanho_gb
FROM dba_data_files
GROUP BY tablespace_name
ORDER BY tamanho_gb DESC;


PROMPT =========================================================
PROMPT 3) USO DETALHADO DE TABLESPACE
PROMPT TOTAL_GB -> alocado | LIVRE_GB -> disponível
PROMPT USADO_GB -> utilização | % USADO / % LIVRE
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
PROMPT Lista cada arquivo físico do banco
PROMPT =========================================================

SELECT
    name,
    ROUND(bytes/1024/1024/1024,2) AS tamanho_gb
FROM v$datafile
ORDER BY bytes DESC;
