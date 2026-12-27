-- 03_top_sql.sql
-- Top SQLs por tempo de banco na ultima hora (ASH). Requer licenca
-- Diagnostics Pack para DBA_HIST_ACTIVE_SESS_HISTORY.
-- Somente leitura.
SET LINESIZE 220
COLUMN sql_id FORMAT A14
COLUMN pct FORMAT 990.0

SELECT sql_id,
       COUNT(*)                                   AS amostras_ash,
       ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 1) AS pct,
       MIN(sql_opname)                            AS operacao
  FROM dba_hist_active_sess_history
 WHERE sample_time >= SYSDATE - 1/24
   AND sql_id IS NOT NULL
 GROUP BY sql_id
 ORDER BY amostras_ash DESC
 FETCH FIRST 15 ROWS ONLY;

-- Texto completo de um SQL especifico:
-- SELECT sql_fulltext FROM v$sql WHERE sql_id = '&sql_id' AND ROWNUM = 1;
