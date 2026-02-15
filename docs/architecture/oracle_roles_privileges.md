# 🔐 Roles e Privilégios: O Poder de Ação

O controle de acesso no Oracle é baseado no que o usuário **pode fazer** (Privilégios) e em **grupos de funções** (Roles).

---

## 🏗️ Privilégios de Sistema vs. Objeto

### 1. Privilégio de Sistema (Geral)
Concede permissões em nível de banco.
```sql
GRANT CREATE TABLE TO APP_USER;
GRANT SELECT ANY TABLE TO C##AUDITOR;
```

### 2. Privilégio de Objeto (Específico)
Concede permissão em uma tabela específica de outro usuário.
```sql
GRANT SELECT ON RH.SALARIOS TO JOAO_SILVA;
```

---

## 🌍 Roles (Papéis)
Facilitam a gestão. Em vez de dar privilégios um a um, você os agrupa.

```sql
GRANT CONNECT, RESOURCE TO APP_USER;
```
- **CONNECT:** Apenas para logar.
- **RESOURCE:** Permite criar e gerenciar objetos próprios (tabelas, triggers, etc).

---

## 💡 Regra do Menor Privilégio
Sempre dê apenas o necessário. 
- **Exemplo:** Se o usuário só precisa ler, não dê `GRANT ALL PRIVILEGES`. Dê apenas `GRANT SELECT`.
