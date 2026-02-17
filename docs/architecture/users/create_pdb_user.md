# 📍 Criação de Usuário de PDB (Local User)

Este guia detalha como criar um **Local User** com acesso completo a um PDB específico. Este é o tipo de usuário mais comum para aplicações.

## 🛠️ Procedimento

### 1. Entrar no PDB Alvo
Troque para o container onde o usuário deve ser criado.
```sql
ALTER SESSION SET CONTAINER=PDB_PRODUCAO;
```

### 2. Criar Usuário Local
Usuários locais não precisam de prefixo especial.
```sql
CREATE USER APP_USER 
IDENTIFIED BY "senha_app" 
CONTAINER=CURRENT;
```

### 3. Atribuir Quota e Privilégios
Configure as permissões básicas para o funcionamento da aplicação.
```sql
-- Garante que ele possa gravar dados no tablespace
ALTER USER APP_USER QUOTA UNLIMITED ON USERS;

-- Permite conexão e criação de objetos
GRANT CONNECT, RESOURCE TO APP_USER;
```

---
[⬅️ Voltar para Gestão de Usuários](../oracle_user_management.md)
