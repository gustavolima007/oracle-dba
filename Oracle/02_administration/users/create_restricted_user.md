# 🛡️ Criação de Usuário Restrito

Este guia detalha como criar um usuário com permissões limitadas, ideal para relatórios ou integrações que só podem ver tabelas específicas.

## 🛠️ Procedimento

### 1. Criar o Usuário (Sem Quota)
Crie o usuário apenas com permissão de conexão, sem permissão de criar objetos próprios por padrão.
```sql
CREATE USER USER_RELATORIO 
IDENTIFIED BY "senha_leitura" 
CONTAINER=CURRENT;

GRANT CONNECT TO USER_RELATORIO;
```

### 2. Conceder Acesso a Tabelas Específicas
Em vez de dar `SELECT ANY TABLE`, conceda permissão apenas ao que é necessário.
```sql
-- Garante acesso de leitura em tabelas específicas do schema APP_USER
GRANT SELECT ON APP_USER.PEDIDOS TO USER_RELATORIO;
GRANT SELECT ON APP_USER.CLIENTES TO USER_RELATORIO;
```

### 3. Criar Sinônimos (Opcional)
Para facilitar a consulta sem precisar digitar o nome do schema original.
```sql
CREATE SYNONYM USER_RELATORIO.PEDIDOS FOR APP_USER.PEDIDOS;
```

---
[⬅️ Voltar para Gestão de Usuários](../oracle_user_management.md)
