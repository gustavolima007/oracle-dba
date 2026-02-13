-- 01_setup_metrics_table.sql
-- DDL para a tabela de histórico de métricas

CREATE TABLE DBA_METRICS_HISTORY (
    collection_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metric_name     VARCHAR2(50),
    metric_value    NUMBER,
    metadata        VARCHAR2(100)
);

CREATE INDEX IDX_METRICS_TIME ON DBA_METRICS_HISTORY(collection_time);
CREATE INDEX IDX_METRICS_NAME ON DBA_METRICS_HISTORY(metric_name);

-- Opcional: Tabela de crescimento de tablespace (para visão histórica longa)
CREATE TABLE DBA_TH_TS_USAGE (
    collection_date DATE,
    tablespace_name VARCHAR2(30),
    used_gb         NUMBER,
    total_gb        NUMBER
);

CREATE INDEX IDX_TS_USAGE_DATE ON DBA_TH_TS_USAGE(collection_date);

PROMPT Tabela de métricas criada com sucesso.
