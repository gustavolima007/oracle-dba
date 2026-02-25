# Oracle DBA Repository 🚀

Este repositório é um guia completo e prático para Administradores de Banco de Dados Oracle (DBAs). Ele concentra conhecimentos que vão desde a instalação básica até performance tuning avançado e governança de dados.

## 📂 Estrutura do Repositório

### 🏛️ Oracle/
Contém a base teórica e prática organizada por jornada de conhecimento:
- `01_installation_configuration`: Guias de instalação e setup inicial.
- `02_administration`: Gerenciamento de instâncias, usuários e armazenamento.
- `03_performance_tuning`: Ajuste fino do banco de dados e instâncias.
- `04_sql_tuning`: Otimização de queries SQL.
- `05_data_modeling`: Modelagem de dados e design de esquemas.
- ... e mais até Governança (`11_governance_operations`).

### 🧪 Labs/
Espaço para laboratórios práticos e simulações de cenários reais:
- `kaggle-chaos/`: Onde a mágica acontece. Inserção de grandes volumes de dados (Kaggle) seguida de simulações de "caos" e destruição para treinar recuperação.
- `docker-oracle/`: Agilidade extrema usando containers para subir ambientes de teste em segundos.
- `grafana-monitoring/`: Implementação de dashboards profissionais com métricas de performance (estilo Senior).
- `failures/`: Simulação de falhas críticas de hardware e software.
- `recovery/`: Exercícios avançados de restauração e Point-in-Time Recovery.

### 📊 Monitoramento & Observabilidade
Integração de ferramentas modernas para visão em tempo real do banco:
- **Grafana + Oracle Plugin**: Dashboards com Top SQL, Sessões Ativas e CPU.
- **Async Collection**: Coleta de métricas via JOB para impacto zero na performance.

### 📜 Scripts/
Automações essenciais para o dia a dia do DBA:
- `monitoring/`: Verificação de saúde, alertas e o novo `check_storage.sql`.
- `grafana/`: Scripts de DDL e Jobs para alimentação do dashboard.
- `maintenance/`: Purges, rebuilds e tarefas de rotina.
- `backup/`: Estratégias automáticas de RMAN e exportação.

## 🗺️ Roadmap de Evolução

- [ ] Implementar scripts avançados de monitoramento de armazenamento.
- [ ] Criar estrutura de monitoramento com Grafana.
- [ ] Implementar lab de Docker para agilidade em testes.
- [ ] Expandir o `kaggle-chaos` com novas simulações de destruição.
- [ ] Criar lab de simulação de perda de `system.dbf`.
- [ ] Documentar arquitetura PDB/CDB detalhadamente.

## 🔗 Links Úteis

- [🚀 Guia de Startup e Shutdown](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_startup_shutdown.md): O que fazer antes e depois de ligar o servidor.
- [🔎 Guia de Identificação de Locks](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_locks.md): Como detectar e resolver travamentos.
- [🏛️ Arquitetura Multitenant](file:///z:/Github/DBA/oracle-dba/docs/architecture/multitenant/oracle_multitenant.md): CDB, PDB e estrutura do prédio.
- [🧭 Navegação de Containers](file:///z:/Github/DBA/oracle-dba/docs/architecture/multitenant/oracle_acessos_cdb_pdb.md): Como transitar entre CDB e PDB.
- [👤 Criação de Usuários](file:///z:/Github/DBA/oracle-dba/docs/architecture/multitenant/oracle_create_user.md): Common vs. Local e conexão.
- [📏 Gestão de Quotas](file:///z:/Github/DBA/oracle-dba/docs/architecture/multitenant/oracle_quotas.md): Controlando espaço em disco por usuário.
- [🔐 Roles e Privilégios](file:///z:/Github/DBA/oracle-dba/docs/architecture/oracle_roles_privileges.md): O que cada usuário pode fazer.
- [🚫 Guia de Revoke](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_revoke.md): Como retirar permissões e testar.
- [📊 Guia de Monitoramento](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_monitoring.md): Raio-X da instância e containers.
- [🐧 Monitoramento Linux](file:///z:/Github/DBA/oracle-dba/docs/oracle_linux/monitoramento_linux.md): Comandos essenciais de SO para o dia a dia do DBA.
- [📝 Views Principais de DBA](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_dba_views.md): Comandos essenciais (`v$instance`, `v$session`, `dba_users`, etc.).
- [🕵️‍♂️ Análise de Histórico (AWR)](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_awr_history.md): Investigação de performance passada (ASH e Snapshots).
- [📦 Criação e Clonagem de PDB](file:///z:/Github/DBA/oracle-dba/docs/cheat_sheets/oracle_pdb_creation_cloning.md): Comandos para gerenciar Pluggable Databases.

---
**Status de Progresso:** Veja o arquivo [STATUS_DBA.md](file:///c:/Git/database/oracle-dba/STATUS_DBA.md) para acompanhar a evolução das habilidades.

