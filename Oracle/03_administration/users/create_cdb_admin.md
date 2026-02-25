# 🌍 Criação de Usuário Admin (CDB Root)

Este guia detalha como criar um **Common User** com privilégios administrativos globais para gerenciar todos os PDBs.

## 🛠️ Procedimento

### 1. Conectar ao CDB$ROOT
Para criar um usuário comum, você deve estar conectado ao container raiz.
```sql
ALTER SESSION SET CONTAINER=CDB$ROOT;
```

### 2. Criar Usuário Comum (C##)
Usuários comuns devem obrigatoriamente começar com o prefixo `C##`.
```sql
CREATE USER C##ADMIN_CORP 
IDENTIFIED BY "senha_forte" 
CONTAINER=ALL;
```
> [!IMPORTANT]
> `CONTAINER=ALL` garante que o usuário exista em todos os PDBs atuais e futuros dentro deste CDB.

### 3. Atribuir Privilégios Globais
Conceda permissões que permitam a administração de todos os containers.
```sql
GRANT CONNECT, RESOURCE, DBA TO C##ADMIN_CORP CONTAINER=ALL;
```

---
[⬅️ Voltar para Gestão de Usuários](../oracle_user_management.md)
