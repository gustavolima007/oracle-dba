SELECT *FROM public."RhDataApiFields" rdad # Oracle DBA Repository 🚀

Este repositório é um guia completo e prático para Administradores de Banco de Dados Oracle (DBAs). Ele concentra conhecimentos que vão desde a instalação básica até performance tuning avançado e governança de dados.

## 📂 Estrutura do Repositório

### 🏛️ Oracle/
Contém a base teórica e prática organizada por jornada de conhecimento:
- `01 - Oracle Linux`: Fundamentos de Oracle Linux para DBA.
- `02 - Oracle Windows Server 2022`: Instalação e configuração no Windows Server 2022.
- `03 - Administration`: Gerenciamento de instâncias, usuários e armazenamento.
- `04 - SQL Queries`: Consultas SQL essenciais.
- `05 - Data Modeling`: Modelagem de dados e design de esquemas.
- `06 - Security`: Privilégios, roles e gestão de usuários.
- `07 - Monitoring`: Monitoramento e diagnósticos.
- `08 - Backup Recovery`: Backup e recuperação.
- `09 - Performance Tuning`: Ajuste fino do banco de dados e instâncias.
- `10 - SQL Tuning`: Otimização de queries SQL.
- `11 - Multitenant`: CDB/PDB e administração multitenant.
- `12 - High Availability`: Alta disponibilidade.
- `13 - Governance Operations`: Governança e operações.

### 🎓 Curso Formação Oracle/
Contém scripts em SQL e laboratórios práticos organizados conforme as aulas do curso.
- Inclui temas como `Multitenant`, `Procedures`, `Triggers`, e laboratórios avançados de `Gerenciando TABLESPACES`.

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



---
**Status de Progresso:** Veja o arquivo [STATUS_DBA.md](STATUS_DBA.md) para acompanhar a evolução das habilidades.

