# 👤 Criação de Usuários: Common vs. Local

No Oracle Multitenant, a criação de usuários depende do container onde você está.

---

## 🌍 Usuário Comum (Common User)
Criado no `CDB$ROOT` e replicado para todos os PDBs.

- **Comando de Criação:**
```sql
CREATE USER C##ADMIN_CORP IDENTIFIED BY "senha_forte" CONTAINER=ALL;
```
> [!IMPORTANT]
> O prefixo `C##` é obrigatório. `CONTAINER=ALL` garante que o usuário exista em todo o ambiente.

- **Exemplo de Conexão:**
```sql
SQL> conn C##ADMIN_CORP/senha_forte;
Connected.
```

---

## 📍 Usuário Local (Local User)
Criado dentro de um PDB específico para uso de uma única aplicação.

- **Comando de Criação (Dentro do PDB):**
```sql
CREATE USER APP_USER IDENTIFIED BY "senha_app" CONTAINER=CURRENT;
```
> [!NOTE]
> `CONTAINER=CURRENT` (padrão se estiver no PDB) indica que o usuário pertence apenas a este container.

---

## 🧹 Removendo Usuários
```sql
DROP USER nome_usuario CASCADE;
```
O `CASCADE` remove o usuário e todos os objetos (tabelas, views) que pertencem ao seu schema.
