# 👥 Gestão de Usuários e Privilégios no Oracle

Este guia detalha a criação de usuários, conceitos de schema e a gestão de permissões tanto em ambientes CDB quanto PDB.

---

## 📂 User vs. Schema: A Diferença Crucial

No Oracle, os conceitos de usuário e schema são interligados mas distintos:
- **User:** É o ID de login, a identidade que se autentica no banco. 🔑
- **Schema:** É o conjunto de objetos (tabelas, views, procedures) que pertencem a um usuário. 📦

> [!IMPORTANT]
> **Regra de Ouro:** Ao criar um usuário (`CREATE USER FINANCE...`), o Oracle cria automaticamente um Schema vazio com o mesmo nome para ele.

> [!TIP]
> **Dica de Especialista:** Para aplicações, use nomes genéricos (ex: `APP_PRODUCAO`) em vez de nomes de pessoas, para que o schema e seus objetos sobrevivam à rotatividade da equipe.

---

## 🌍 Usuários e Acessos: CDB vs. PDB 

A grande diferença no Multitenant é o **escopo**. Um usuário comum (Common) vê tudo, enquanto o local fica "preso" ao seu PDB.

### 📍 No CDB (Container Root)
Usuários para administração global e monitoramento de todos os PDBs.

- **Criar Usuário Comum (Common User):**
```sql
CREATE USER C##ADMIN_CORP IDENTIFIED BY "senha_forte" CONTAINER=ALL;
```
> [!IMPORTANT]
> O prefixo `C##` é obrigatório para usuários comuns. `CONTAINER=ALL` garante que o usuário exista em todos os PDBs atuais e futuros.

- **Dar Privilégio Global:**
```sql
GRANT CONNECT, SELECT ANY TABLE TO C##ADMIN_CORP CONTAINER=ALL;
```

#### 💻 Exemplo Prático de Conexão (Console)
```sql
SQL> show user;
USER is "SYS"

SQL> conn C##ADMIN_CORP/senha_forte;
Connected.

SQL> show user;
USER is "C##ADMIN_CORP"
```

### 📍 No PDB (Pluggable Database)
Aqui é onde vivem os usuários das aplicações e usuários locais.

- **Entrar no PDB antes de criar:**
```sql
ALTER SESSION SET CONTAINER=PDB_PRODUCAO;
```

- **Criar Usuário Local:**
```sql
CREATE USER APP_USER IDENTIFIED BY "senha_app" CONTAINER=CURRENT;
```

- **Remover Usuário (e seus objetos):**
```sql
DROP USER APP_USER CASCADE;
```

---

## 🛡️ Privilégios e Quotas (Essencial para o DBA)

### 1. Permissão de Gravação (Quota)
Sem isso, o usuário não consegue inserir dados mesmo tendo permissão de `INSERT`.
```sql
ALTER USER APP_USER QUOTA UNLIMITED ON USERS;
```

### 2. Privilégios Básicos
```sql
GRANT CONNECT, RESOURCE TO APP_USER;
```
- **CONNECT:** Permite logar no banco.
- **RESOURCE:** Permite gerenciar objetos (tabelas, sequências, etc).

---

## 📝 Resumo de Comandos

| Comando | Onde usar | Função |
| :--- | :--- | :--- |
| `CREATE USER C##...` | `CDB$ROOT` | Cria usuário para gerenciar todos os PDBs 🌍 |
| `CREATE USER nome...` | PDB Específico | Cria usuário local para uma aplicação 📍 |
| `GRANT ... TO ...` | Qualquer um | Dá permissões de acesso ou de objetos 🔑 |
| `ALTER SESSION...` | Sessão | Troca o "apartamento" (PDB) 🧭 |
| `DROP USER ... CASCADE` | Qualquer um | Deleta o usuário e todo o seu "Schema" 🧹 |
