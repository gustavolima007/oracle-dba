# Oracle DBA — meus estudos e scripts

Sou o Gustavo Lima, dev e DBA Oracle no Oba Hortifruti. Trabalho com PL/SQL, tuning e performance no dia a dia, e este repositório é onde organizo o que estudo e os scripts que uso de verdade: instalação, administração, segurança, multitenant e, principalmente, tuning de SQL e de instância.

Não é um curso e não está completo. É meu caderno de trabalho aberto: o que já estudei está marcado como concluído, o que ainda não fechei está marcado como em estudo. Prefiro deixar isso honesto do que fingir que domino backup, alta disponibilidade e governança antes da hora.

## Meu nível hoje

Base sólida nos fundamentos e em tuning: instalo e administro Oracle em Linux e Windows Server, gerencio usuários, roles, privilégios e tablespaces, escrevo PL/SQL (procedures, functions, packages, triggers), modelo esquemas e trabalho com CDB/PDB. Em performance, meu foco é diagnóstico antes de otimização: plano de execução com estatísticas reais, wait events, ASH/AWR e top SQL.

O que ainda estou construindo: monitoramento estruturado, backup e recovery com RMAN, alta disponibilidade (Data Guard/RAC) e governança de operações. Esses módulos estão na lista abaixo como em estudo.

## Módulos

| # | Módulo | Status |
|---|--------|--------|
| 01 | [Oracle Linux](Oracle/01%20-%20Oracle%20Linux/) — fundamentos de Oracle Linux para DBA | ✅ Concluído |
| 02 | [Oracle Windows Server 2022](Oracle/02%20-%20Oracle%20Windows%20Server%202022/) — instalação e configuração | ✅ Concluído |
| 03 | [Administration](Oracle/03%20-%20Administration/) — instâncias, usuários e armazenamento | ✅ Concluído |
| 04 | [PL-SQL](Oracle/04%20-%20PL-SQL/) — procedures, functions, packages e tuning | ✅ Concluído |
| 05 | [Data Modeling](Oracle/05%20-%20Data%20Modeling/) — modelagem de dados e design de esquemas | ✅ Concluído |
| 06 | [Security](Oracle/06%20-%20Security/) — privilégios, roles e gestão de usuários | ✅ Concluído |
| 07 | [Monitoring](Oracle/07%20-%20Monitoring/) — monitoramento e diagnósticos | ⏳ Em estudo |
| 08 | [Backup Recovery](Oracle/08%20-%20Backup%20Recovery/) — backup e recuperação | ⏳ Em estudo |
| 09 | [Performance Tuning](Oracle/09%20-%20Performance%20Tuning/) — ajuste fino do banco e da instância | ✅ Concluído |
| 10 | [SQL Tuning](Oracle/10%20-%20SQL%20Tuning/) — otimização de queries SQL | ✅ Concluído |
| 11 | [Multitenant](Oracle/11%20-%20Multitenant/) — CDB/PDB e administração multitenant | ✅ Concluído |
| 12 | [High Availability](Oracle/12%20-%20High%20Availability/) — alta disponibilidade | ⏳ Em estudo |
| 13 | [Governance Operations](Oracle/13%20-%20Governance%20Operations/) — governança e operações | ⏳ Em estudo |

## O que mais tem aqui

- **`Curso Formação Oracle/`** — scripts e laboratórios do curso de formação: multitenant, procedures, triggers, tablespaces, redo logs, flashback.
- **`labs/`** — laboratórios práticos: procedures, Docker com Oracle, Grafana, simulações de falha e recovery.
- **`scripts/diagnostico/`** — scripts que uso nos primeiros minutos de um incidente: sessões em espera, locks, top SQL e tablespaces.
- **[STATUS_DBA.md](STATUS_DBA.md)** — meu progresso detalhado por competência.

## Diagnóstico rápido (primeiros 5 minutos de um incidente)

Ordem que uso antes de qualquer tuning — primeiro descobrir onde o tempo está indo, depois otimizar:

1. **Sessões ativas e espera atual** — quem está rodando e em que evento está esperando (`V$SESSION`, `WAIT_CLASS`, `SECONDS_IN_WAIT`).
2. **Top SQL por tempo decorrido** — `V$SQL` ordenado por `ELAPSED_TIME / EXECUTIONS`, não só pelo total: SQL lento uma vez é diferente de SQL mediano um milhão de vezes.
3. **ASH recente** — `V$ACTIVE_SESSION_HISTORY` dos últimos 15 minutos mostra se o gargalo é CPU, I/O ou lock.
4. **Locks bloqueando** — `V$LOCK` + `V$SESSION.BLOCKING_SESSION`: um blocker antigo derruba a aplicação inteira parecendo "banco lento".
5. **Tablespaces e espaço** — `DBA_TABLESPACE_USAGE_METRICS` antes que o erro seja `ORA-01653` em produção.

Regra de bolso: não otimize query sem plano de execução (`DBMS_XPLAN.DISPLAY_CURSOR` com estatísticas reais) e não crie índice sem medir o custo de escrita que ele adiciona. E escrita sem `WHERE` não roda: conto as linhas com o mesmo predicado antes, olho uma amostra e declaro quantas linhas espero afetar.

## Roadmap

- [ ] Fechar o módulo de monitoramento com dashboards e alertas
- [ ] Estratégia de backup RMAN testada de ponta a ponta (backup que nunca restaurou não é backup)
- [ ] Lab de Data Guard com switchover
- [ ] Governança: padrões de mudança, incidente e operação

Se algum script aqui te ajudar, deixa uma estrela. Se encontrar erro, abre uma issue — DBA aprende apanhando de plano de execução e de revisão dos outros.
