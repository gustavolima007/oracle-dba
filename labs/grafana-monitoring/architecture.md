# Arquitetura de Monitoramento

Uma abordagem de alta performance para monitoramento de bancos Oracle com Grafana.

## 🏗️ Fluxo de Dados

```mermaid
graph LR
    DB[(Oracle Instance)] -- "Asynchronous Job" --> TABLE((Metric History Table))
    TABLE -- "Optimized Queries" --> GRAFANA{Grafana Dashboard}
```

### Componentes:

1.  **Metric History Table (`DBA_METRICS_HISTORY`)**:
    *   Armazena snapshots de performance.
    *   Índices otimizados por timestamp para queries rápidas no Grafana.
    *   Retenção controlada (ex: 30 dias).

2.  **Oracle Job (`MONITORING_COLLECTOR_JOB`)**:
    *   Executa a cada 1 ou 5 minutos.
    *   Executa as queries custosas de arquitetura uma única vez e persiste o resultado.
    *   Desacopla a carga de monitoramento das sessões do Grafana.

3.  **Grafana Panels**:
    *   Focam na visualização.
    *   Consomem dados pré-processados.
    *   Baixíssimo overhead no banco durante o "auto-refresh" do dashboard.
