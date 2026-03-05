# 🧭 Navegação de Containers: CDB vs. PDB

A principal diferença no Multitenant é o escopo. Este guia foca em como transitar entre o "Prédio" (CDB) e os "Apartamentos" (PDBs).

---

## 🧭 Onde eu estou?
Sempre confirme seu contexto antes de executar comandos administrativos.

```sql
show con_name; -- Exibe o nome do container atual
show user;     -- Exibe o usuário logado
```

- **CDB$ROOT:** O container raiz (o Prédio). O `con_id` é sempre 1.
- **PDB_NAME:** O container plugável (o Apartamento).

---

## 🧭 Trocando de Container
Para gerenciar um banco específico, você precisa "entrar" nele.

### Entrar em um PDB:
```sql
ALTER SESSION SET CONTAINER=NOME_PDB;
```

### Voltar para o Root:
```sql
ALTER SESSION SET CONTAINER=CDB$ROOT;
```

---

## 🚀 Verificando PDBs Disponíveis
```sql
show pdbs; -- Lista os PDBs e seu estado atual (READ WRITE, MOUNTED, etc)
```

> [!TIP]
> Use o `show pdbs` logo após conectar como `SYS` para saber quais "apartamentos" estão prontos para uso.
