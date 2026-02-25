# Oracle AWR & Histórico de Performance

Este guia foca na investigação do passado para entender o que aconteceu no banco de dados (ex: lentidão durante a noite ou fora do horário comercial) utilizando as tabelas do **AWR (Automatic Workload Repository)**.

---

## 1. Histórico de Sessões Ativas (ASH) 🕵️‍♂️
Este é o select mais importante para o seu monitoramento. Ele mostra o que estava "travando" o banco em um horário específico.

```sql
SELECT 
    sample_time, 
    session_id, 
    user_id, 
    sql_id, 
    event,           -- O que a sessão estava esperando (ex: CPU, Disco, Lock)
    wait_time, 
    program 
FROM DBA_HIST_ACTIVE_SESS_HISTORY
WHERE sample_time BETWEEN TO_DATE('2026-02-14 08:00:00', 'YYYY-MM-DD HH24:MI:SS')
                      AND TO_DATE('2026-02-14 09:00:00', 'YYYY-MM-DD HH24:MI:SS')
ORDER BY sample_time DESC;
```

---

## 2. Descobrindo o SQL "Vilão" do passado 🦹‍♂️
Se você achou um `sql_id` suspeito no select acima, use este para ver exatamente qual era o comando:

```sql
SELECT 
    sql_id, 
    dbms_lob.substr(sql_text, 4000, 1) as sql_texto 
FROM DBA_HIST_SQLTEXT
WHERE sql_id = 'SUO_SQL_ID_AQUI'; -- Substitua pelo ID encontrado no ASH
```

---

## 3. Histórico de Performance do Banco (Snapshots) 📸
O Oracle tira "fotos" (snapshots) do desempenho periodicamente. Use este comando para listar os IDs disponíveis para análise:

```sql
SELECT 
    snap_id, 
    begin_interval_time, 
    end_interval_time 
FROM DBA_HIST_SNAPSHOT
ORDER BY snap_id DESC;
```
