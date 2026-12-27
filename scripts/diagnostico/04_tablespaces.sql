-- 04_tablespaces.sql
-- Uso por tablespace: tamanho, usado, livre e percentual.
-- Somente leitura.
SET LINESIZE 160
COLUMN tablespace_name FORMAT A28
COLUMN pct_usado FORMAT 990.0

SELECT df.tablespace_name,
       ROUND(df.total_mb)                          AS total_mb,
       ROUND(df.total_mb - NVL(fs.livre_mb, 0))    AS usado_mb,
       ROUND(NVL(fs.livre_mb, 0))                  AS livre_mb,
       ROUND((1 - NVL(fs.livre_mb, 0) / df.total_mb) * 100, 1) AS pct_usado
  FROM (SELECT tablespace_name, SUM(bytes) / 1048576 AS total_mb
          FROM dba_data_files
         GROUP BY tablespace_name) df
  LEFT JOIN (SELECT tablespace_name, SUM(bytes) / 1048576 AS livre_mb
               FROM dba_free_space
              GROUP BY tablespace_name) fs
    ON fs.tablespace_name = df.tablespace_name
 ORDER BY pct_usado DESC;
