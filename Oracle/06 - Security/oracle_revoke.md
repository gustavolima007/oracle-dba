# 🚫 Guia de Revoke: Retirada de Acessos

O comando `REVOKE` é o inverso do `GRANT`. Ele serve para remover privilégios que foram concedidos anteriormente.

---

## 🧪 Exemplo Prático (Lab)
Cenário: Remover a permissão de criar tabelas de um usuário comum.

### 1. Retirar o Privilégio:
```sql
-- Executado como SYS no CDB$ROOT
REVOKE CREATE TABLE FROM C##COMMONUSER CONTAINER=CURRENT;
```

### 2. Validar a Retirada:
Ao tentar criar uma tabela com o usuário, o erro esperado é:
```sql
SQL> create table t1(a number);
-- ORA-01031: insufficient privileges
```

---

## 🏗️ Sintaxe Comum

### Revogar Privilégio de Sistema:
```sql
REVOKE SELECT ANY TABLE FROM C##USER_ANTIGO;
```

### Revogar Privilégio de Objeto:
```sql
REVOKE UPDATE ON FINANCE.FATURAMENTO FROM ANALISTA_JUNIOR;
```

### Revogar uma Role:
```sql
REVOKE DBA FROM USUARIO_TESTE;
```

---

## 📍 Cuidados no Multitenant
Ao lidar com usuários comuns (`C##`), lembre-se da cláusula `CONTAINER`:
- `CONTAINER=CURRENT`: Revoga apenas no container atual.
- `CONTAINER=ALL`: Revoga em todo o CDB.
