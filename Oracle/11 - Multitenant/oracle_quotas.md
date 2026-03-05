# 📏 Gestão de Quotas e Espaço

Não basta criar o usuário; como DBA, você deve definir quanto ele pode "escrever" no disco.

---

## 📦 Permissão de Gravação (Quota)
Sem quota, o usuário recebe erro de `insufficient privileges` ao tentar inserir dados, mesmo que tenha a permissão de `INSERT`.

### Conceder Quota Ilimitada:
Ideal para schemas de aplicação principal.
```sql
ALTER USER APP_USER QUOTA UNLIMITED ON USERS;
```

### Limitar Espaço:
Útil para usuários de teste ou desenvolvedores.
```sql
ALTER USER TESTE_USER QUOTA 500M ON USERS;
```

---

## 🕵️ Verificando Quotas Atuais
```sql
SELECT username, tablespace_name, bytes, max_bytes 
FROM dba_ts_quotas;
```
- **BYTES:** O que o usuário já consumiu.
- **MAX_BYTES:** O limite configurado ( -1 significa ilimitado).
