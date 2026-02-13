# Configuração do Grafana para Oracle

Este guia descreve como conectar o Grafana ao seu banco de dados Oracle utilizando o plugin oficial.

## 🥇 Plugin Oracle Database
O plugin "Oracle Database" da Grafana Labs é a forma mais simples e eficiente de conectar.

### Passos para Instalação:
1. No Grafana, vá em **Configuration** > **Plugins**.
2. Procure por **Oracle Database** e clique em **Install**.

### Configuração do Datasource:
Após instalar, configure a conexão com os seguintes parâmetros:

| Parâmetro | Descrição | Exemplo |
| :--- | :--- | :--- |
| **Host** | IP ou Hostname do Servidor | `192.168.1.100` |
| **Port** | Porta do Listener | `1521` |
| **Service Name** | Nome do Serviço (CDB ou PDB) | `ORCLPDB1` |
| **User** | Usuário de monitoramento | `C##GRAFANA_MON` |
| **Password** | Senha segura | `********` |

## 🚀 Estratégia Senior (Performance)
Para evitar impacto no banco de produção:
1. **Tabela de Métricas**: Criamos uma tabela local para armazenar o histórico.
2. **Job de Coleta**: Um Job do Oracle (`DBMS_SCHEDULER`) coleta os dados periodicamente.
3. **Leitura Leve**: O Grafana lê apenas a tabela de histórico, sem rodar queries pesadas em tempo real.
