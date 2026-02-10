# 🎯 Meu Progresso como DBA Oracle

Acompanhe aqui a evolução das competências técnicas em banco de dados Oracle.

## 💻 Ambiente de Estudo
- **SO:** Oracle Linux 8.x
- **DB:** Oracle Database 19c (RU atualizada)
- **Virtualização:** Oracle VM VirtualBox

---

## 🛠️ Habilidades Técnicas

### 1. Instalação e Infraestrutura
- [x] Instalação e Configuração do Oracle Linux
- [x] Configuração de Rede e Hostname
- [x] Execução do `oracle-database-preinstall-19c`
- [x] Instalação do Oracle Database Software e Criação de Instância
- [ ] Configuração de HugePages

### 2. Arquitetura e Fundamentos
- [x] Arquitetura Multitenant (CDB/PDB)
- [x] Processos de Background (PMON, SMON, DBW, LGWR)
- [x] Ciclo de Vida do Database (Startup/Shutdown)
- [x] Gerenciamento do Listener
- [ ] Gerenciamento de Logs (Alert log e Traces)

### 3. Administração de Objetos e Espaço
- [x] Gerenciamento de Usuários, Roles e Privilégios
- [x] Criação e Gestão de Tablespaces (Permanent, Temporary, Undo)
- [x] Profiles de Segurança e Quotas
- [ ] Implementação de Resource Manager

### 4. Proteção de Dados (Backup & Recovery)
- [x] Configuração de ARCHIVELOG Mode
- [x] Estratégia de Backup Full RMAN
- [x] Backups Incrementais (Level 0 e Level 1)
- [ ] Point-in-Time Recovery (PITR)
- [ ] Simulação de Desastres (Perda de Datafiles/Redo)

### 5. Performance e Diagnóstico
- [x] Geração e Leitura de Explain Plan
- [ ] Análise de AWR e ADDM Reports
- [ ] Diagnóstico de Eventos de Espera (Wait Events)
- [ ] SQL Tuning Advisor e SQL Access Advisor

---

## 🚀 Próximos Desafios
1. **Script de Monitoramento:** Criar `check_tablespace_usage.sql`.
2. **Laboratório de Falhas:** Simular corrupção de bloco e recuperar usando RMAN.
3. **Segurança:** Implementar Data Masking básico em um esquema de teste.

---
*Última atualização: 2026-02-10*
