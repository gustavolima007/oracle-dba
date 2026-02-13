-- check_storage.sql
-- Objetivo: Monitoramento de espaço em disco e tablespaces

SET LINESIZE 200
SET PAGESIZE 100
COLUMN tablespace_name FORMAT A30
COLUMN tamanho_gb FORMAT 999,999.99
COLUMN total_mb FORMAT 999,999.99
COLUMN usado_mb FORMAT 999,999.99
COLUMN livre_mb FORMAT 999,999.99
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
PROMPT 3) TOTAL vs USADO vs LIVRE POR TABLESPACE
PROMPT TOTAL_MB -> espaço alocado
PROMPT USADO_MB -> estimativa de uso
PROMPT LIVRE_MB -> espaço livre interno
PROMPT =========================================================

SELECT
    df.tablespace_name,
    ROUND(df.total_mb) AS total_mb,
    ROUND(df.total_mb - fs.free_mb) AS usado_mb,
    ROUND(fs.free_mb) AS livre_mb
FROM
    (SELECT
         tablespace_name,
         SUM(bytes)/1024/1024 total_mb
     FROM dba_data_files
     GROUP BY tablespace_name) df,

    (SELECT
         tablespace_name,
         SUM(bytes)/1024/1024 free_mb
     FROM dba_free_space
     GROUP BY tablespace_name) fs

WHERE df.tablespace_name = fs.tablespace_name
ORDER BY fs.free_mb DESC;


PROMPT =========================================================
PROMPT 4) TAMANHO POR DATAFILE
PROMPT Lista cada arquivo físico do banco
PROMPT =========================================================

SELECT
    name,
    ROUND(bytes/1024/1024/1024,2) AS tamanho_gb
FROM v$datafile
ORDER BY bytes DESC;
