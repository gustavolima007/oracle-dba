# 📊 Consultas de Indicadores (Grafana)

Queries para alimentar os paineis do Grafana com indicadores de uso, performance e historico.

## 📌 Script
```sql
-- 03_indicator_queries.sql
-- Queries para os paineis do Grafana

/* =========================================================
   📦 USO DE TABLESPACE (%)
   ========================================================= */
SELECT 
    tablespace_name,
    ROUND(((total_gb - (total_gb - used_gb)) / total_gb) * 100, 2) as pct_used
FROM (
    -- Busca o ultimo snapshot de hoje
    SELECT tablespace_name, used_gb, total_gb 
    FROM DBA_TH_TS_USAGE 
    WHERE collection_date = TRUNC(SYSDATE)
);

/* =========================================================
   👥 SESSOES ATIVAS (Time Series)
   ========================================================= */
SELECT 
    collection_time as time,
    metric_value as active_sessions
FROM DBA_METRICS_HISTORY
WHERE metric_name = 'ACTIVE_SESSIONS'
  AND collection_time > SYSDATE - 1/24 -- Ultima 1 hora
ORDER BY collection_time;

/* =========================================================
   🔥 TOP SQL (Por CPU)
   ========================================================= */
SELECT * FROM (
    SELECT 
        sql_id,
        substr(sql_text, 1, 50) as sql_snippet,
        cpu_time/1000000 as cpu_sec,
        elapsed_time/1000000 as elapsed_sec
    FROM v$sql
    ORDER BY cpu_time DESC
) WHERE rownum <= 5;

/* =========================================================
   💾 CRESCIMENTO DIARIO (GB)
   ========================================================= */
SELECT 
    collection_date,
    SUM(used_gb) as total_used_gb
FROM DBA_TH_TS_USAGE
GROUP BY collection_date
ORDER BY collection_date DESC;

/* =========================================================
   ⚡ CPU DB (%)
   ========================================================= */
SELECT 
    collection_time as time,
    metric_value as cpu_pct
FROM DBA_METRICS_HISTORY
WHERE metric_name = 'CPU_USAGE_PCT'
  AND collection_time > SYSDATE - 1/24
ORDER BY collection_time;
```
