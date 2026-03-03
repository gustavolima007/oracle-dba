# 🎯 Meu Progresso como DBA Oracle

Acompanhe aqui a evolução das competências técnicas em banco de dados Oracle.

## 💻 Ambiente de Estudo

- **SO:** Oracle Linux 8.x / Windows Server 2022
- **DB:** Oracle Database 21c
- **Virtualização:** Oracle VM VirtualBox

---

## 🛠️ Habilidades Técnicas

### 1. Instalação e Infraestrutura

#### Oracle Linux

- [ ] Instalação e Configuração do Oracle Linux
- [ ] Configuração de Rede e Hostname
- [ ] Execução do `oracle-database-preinstall-19c`
- [ ] Instalação do Oracle Database Software e Criação de Instância
- [ ] Configuração de HugePages

#### Windows Server

- [X] Instalação e Configuração do Windows Server
- [X] Configuração de Rede, Hostname e Firewall
- [X] Instalação do Oracle Database 21c no Windows
- [X] Gerenciamento de Serviços Oracle (Services.msc)

### 2. Arquitetura e Fundamentos

- [X] Arquitetura Multitenant (CDB/PDB)
- [ ] Processos de Background (PMON, SMON, DBW, LGWR)
- [ ] Ciclo de Vida do Database (Startup/Shutdown)
- [ ] Gerenciamento do Listener
- [ ] Gerenciamento de Logs (Alert log e Traces)

### 3. Administração de Objetos e Espaço

- [X] Gerenciamento de Usuários, Roles e Privilégios
- [ ] Criação e Gestão de Tablespaces (Permanent, Temporary, Undo)
- [ ] Profiles de Segurança e Quotas
- [ ] Implementação de Resource Manager

### 4. Proteção de Dados (Backup & Recovery)

- [ ] Configuração de ARCHIVELOG Mode
- [ ] Estratégia de Backup Full RMAN
- [ ] Backups Incrementais (Level 0 e Level 1)
- [ ] Point-in-Time Recovery (PITR)
- [ ] Simulação de Desastres (Perda de Datafiles/Redo)

### 5. Performance e Diagnóstico

- [ ] Geração e Leitura de Explain Plan
- [ ] Análise de AWR e ADDM Reports
- [ ] Diagnóstico de Eventos de Espera (Wait Events)
- [ ] SQL Tuning Advisor e SQL Access Advisor

### 6. Monitoramento & Observabilidade (Grafana)

- [ ] Configuração de Datasource Oracle no Grafana
- [ ] Implementação de Tabela de Métricas para Performance
- [ ] Automação de Coleta via Oracle Job
- [ ] Criação de Dashboards (Sessões, CPU, Tablespaces)

### 7. Labs Avançados & Automação (SRE/Senior)

- [ ] Agilidade com Docker (Subir banco em segundos)
- [ ] Kaggle-Chaos: Ingestão de Grandes Volumes
- [ ] Kaggle-Chaos: Simulador de Falhas e Recuperação

---

## 🚀 Próximos Desafios

1. **Script de Monitoramento:** [check_storage.sql](file:///c:/Git/database/oracle-dba/scripts/monitoring/check_storage.sql) - Concluído.
2. **Setup Grafana:** [grafana-monitoring](file:///c:/Git/database/oracle-dba/labs/grafana-monitoring/README.md) - Implementado modelo Senior.
3. **Docker Lab:** [docker-oracle](file:///c:/Git/database/oracle-dba/labs/docker-oracle/README.md) - Concluído.
4. **Kaggle-Chaos:** Evoluir simulações de destruição de Datafiles.
5. **Laboratório de Falhas:** Simular corrupção de bloco e recuperar usando RMAN.
6. **Segurança:** Implementar Data Masking básico em um esquema de teste.

---

*Última atualização: 2026-02-13*
