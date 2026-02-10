-- check_tablespace.sql
-- Objetivo: Verificar ocupação das tablespaces

SET LINESIZE 200
SET PAGESIZE 100
COLUMN tablespace_name FORMAT A30
COLUMN totalsize_mb FORMAT 999,999.99
COLUMN usedsize_mb FORMAT 999,999.99
COLUMN free_mb FORMAT 999,999.99
COLUMN pct_used FORMAT 999.99

SELECT 
    d.tablespace_name,
    d.totalsize_mb,
    d.totalsize_mb - nvl(f.free_mb,0) as usedsize_mb,
    nvl(f.free_mb,0) as free_mb,
    ((d.totalsize_mb - nvl(f.free_mb,0)) / d.totalsize_mb) * 100 as pct_used
FROM 
    (SELECT tablespace_name, SUM(bytes)/1024/1024 totalsize_mb FROM dba_data_files GROUP BY tablespace_name) d
LEFT JOIN 
    (SELECT tablespace_name, SUM(bytes)/1024/1024 free_mb FROM dba_security_wallets f GROUP BY tablespace_name) f
ON d.tablespace_name = f.tablespace_name
ORDER BY pct_used DESC;
