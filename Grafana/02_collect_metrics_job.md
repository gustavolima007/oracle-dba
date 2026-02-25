# ⏱️ Job de Coleta de Métricas (Grafana)

Cria um job do DBMS_SCHEDULER para coletar metricas periodicamente e alimentar o Grafana.

## 📌 Script
```sql
-- 02_collect_metrics_job.sql
-- Job para coleta automatica de metricas

SET SERVEROUTPUT ON

DECLARE
    v_job_exists NUMBER;
BEGIN
    -- Limpeza se ja existir
    SELECT count(*) INTO v_job_exists FROM dba_scheduler_jobs WHERE job_name = 'JOB_COLLECT_DBA_METRICS';
    IF v_job_exists > 0 THEN
        DBMS_SCHEDULER.DROP_JOB('JOB_COLLECT_DBA_METRICS');
    END IF;

    -- Criacao do Job
    DBMS_SCHEDULER.CREATE_JOB (
        job_name        => 'JOB_COLLECT_DBA_METRICS',
        job_type        => 'PLSQL_BLOCK',
        job_action      => '
            BEGIN
                -- 1. Coleta Sessoes Ativas
                INSERT INTO DBA_METRICS_HISTORY (metric_name, metric_value)
                SELECT ''ACTIVE_SESSIONS'', count(*) FROM v$session WHERE status = ''ACTIVE'' AND type != ''BACKGROUND'';

                -- 2. Coleta CPU DB (%)
                INSERT INTO DBA_METRICS_HISTORY (metric_name, metric_value)
                SELECT ''CPU_USAGE_PCT'', value FROM v$sysmetric WHERE metric_name = ''Host CPU Utilization (%)'' AND group_id = 2;

                -- 3. Historico de Tablespace (diario)
                IF TO_CHAR(SYSDATE, ''HH24:MI'') BETWEEN ''00:00'' AND ''00:05'' THEN
                    INSERT INTO DBA_TH_TS_USAGE (collection_date, tablespace_name, used_gb, total_gb)
                    SELECT 
                        TRUNC(SYSDATE),
                        df.tablespace_name,
                        ROUND((df.total_bytes - nvl(fs.free_bytes,0))/1024/1024/1024, 2),
                        ROUND(df.total_bytes/1024/1024/1024, 2)
                    FROM 
                        (SELECT tablespace_name, SUM(bytes) total_bytes FROM dba_data_files GROUP BY tablespace_name) df
                        LEFT JOIN (SELECT tablespace_name, SUM(bytes) free_bytes FROM dba_free_space GROUP BY tablespace_name) fs
                        ON df.tablespace_name = fs.tablespace_name;
                END IF;

                COMMIT;
            END;',
        start_date      => SYSTIMESTAMP,
        repeat_interval => 'FREQ=MINUTELY; INTERVAL=1', -- A cada 1 minuto
        enabled         => TRUE,
        comments        => 'Coleta de metricas senior para o Grafana'
    );
END;
/

PROMPT Job de coleta criado e habilitado.
```
