# Oracle DBA Repository 🚀

Este repositório é um guia completo e prático para Administradores de Banco de Dados Oracle (DBAs). Ele concentra conhecimentos que vão desde a instalação básica até performance tuning avançado e governança de dados.

## 📂 Estrutura do Repositório

### 🏛️ Oracle/
Contém a base teórica e prática organizada por jornada de conhecimento:
- `01_oracle_linux`: Fundamentos de Oracle Linux para DBA.
- `02_oracle_windows_server_2022`: Instalação e configuração no Windows Server 2022.
- `03_administration`: Gerenciamento de instâncias, usuários e armazenamento.
- `04_sql_queries`: Consultas SQL essenciais.
- `05_data_modeling`: Modelagem de dados e design de esquemas.
- `06_security`: Privilégios, roles e gestão de usuários.
- `07_monitoring`: Monitoramento e diagnósticos.
- `08_backup_recovery`: Backup e recuperação.
- `09_performance_tuning`: Ajuste fino do banco de dados e instâncias.
- `10_sql_tuning`: Otimização de queries SQL.
- `11_multitenant`: CDB/PDB e administração multitenant.
- `12_high_availability`: Alta disponibilidade.
- `13_governance_operations`: Governança e operações.

### 🧪 Labs/
Espaço para laboratórios práticos e simulações de cenários reais:
- `kaggle-chaos/`: Onde a mágica acontece. Inserção de grandes volumes de dados (Kaggle) seguida de simulações de "caos" e destruição para treinar recuperação.
- `docker-oracle/`: Agilidade extrema usando containers para subir ambientes de teste em segundos.
- `grafana-monitoring/`: Implementação de dashboards profissionais com métricas de performance (estilo Senior).
- `failures/`: Simulação de falhas críticas de hardware e software.
- `recovery/`: Exercícios avançados de restauração e Point-in-Time Recovery.

### 📊 Grafana/
Integração de ferramentas modernas para visão em tempo real do banco:
- **Grafana + Oracle Plugin**: Dashboards com Top SQL, Sessões Ativas e CPU.
- **Async Collection**: Coleta de métricas via JOB para impacto zero na performance.
- Scripts e queries documentados em Markdown.

## 🗺️ Roadmap de Evolução

- [ ] Implementar scripts avançados de monitoramento de armazenamento.
- [ ] Criar estrutura de monitoramento com Grafana.
- [ ] Implementar lab de Docker para agilidade em testes.
- [ ] Expandir o `kaggle-chaos` com novas simulações de destruição.
- [ ] Criar lab de simulação de perda de `system.dbf`.
- [ ] Documentar arquitetura PDB/CDB detalhadamente.

## 🔗 Links Úteis

- [🚀 Guia de Startup e Shutdown](Oracle/03_administration/oracle_startup_shutdown.md): O que fazer antes e depois de ligar o servidor.
- [🔎 Guia de Identificação de Locks](Oracle/07_monitoring/oracle_locks.md): Como detectar e resolver travamentos.
- [🏛️ Arquitetura Multitenant](Oracle/11_multitenant/oracle_multitenant.md): CDB, PDB e estrutura do prédio.
- [🧭 Navegação de Containers](Oracle/11_multitenant/oracle_acessos_cdb_pdb.md): Como transitar entre CDB e PDB.
- [👤 Criação de Usuários](Oracle/11_multitenant/oracle_create_user.md): Common vs. Local e conexão.
- [📏 Gestão de Quotas](Oracle/11_multitenant/oracle_quotas.md): Controlando espaço em disco por usuário.
- [🔐 Roles e Privilégios](Oracle/06_security/oracle_roles_privileges.md): O que cada usuário pode fazer.
- [🚫 Guia de Revoke](Oracle/06_security/oracle_revoke.md): Como retirar permissões e testar.
- [📊 Guia de Monitoramento](Oracle/07_monitoring/oracle_monitoring.md): Raio-X da instância e containers.
- [🐧 Monitoramento Linux](Oracle/01_oracle_linux/comandos_oracle_linux.md): Comandos essenciais de SO para o dia a dia do DBA.
- [📝 Views Principais de DBA](Oracle/03_administration/oracle_dba_views.md): Comandos essenciais (`v$instance`, `v$session`, `dba_users`, etc.).
- [🕵️‍♂️ Análise de Histórico (AWR)](Oracle/09_performance_tuning/oracle_awr_history.md): Investigação de performance passada (ASH e Snapshots).
- [📦 Criação e Clonagem de PDB](Oracle/11_multitenant/oracle_pdb_creation_cloning.md): Comandos para gerenciar Pluggable Databases.

---
**Status de Progresso:** Veja o arquivo [STATUS_DBA.md](STATUS_DBA.md) para acompanhar a evolução das habilidades.

