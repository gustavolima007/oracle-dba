# 🏛️ Arquitetura Multitenant: O Prédio e os Apartamentos

A arquitetura Multitenant do Oracle permite consolidar vários bancos de dados em uma única instância, otimizando recursos e simplificando a gestão.

---

## 🏢 O Conceito: Prédio vs. Apartamentos

- **CDB (Container Database):** Pense como o **Prédio**. 
  - É o "pai" que gerencia a memória (SGA/PGA) e os processos de background.
  - Só existe uma instância carregada na memória para todo o CDB.
- **PDB (Pluggable Database):** São os **Apartamentos**.
  - São bancos de dados "plugáveis" e isolados.
- **PDB$SEED:** O apartamento modelo (espelho) usado para criar novos PDBs.

### 🛡️ Isolamento e Vantagens
- **Isolamento:** Se você precisar dar um Flashback no PDB de um sistema de ERP, os outros PDBs não são afetados.
- **Consolidação:** Você consolida vários sistemas em um único servidor físico, otimizando licenciamento e hardware.

---

## 👥 Usuários e Acessos: Quem manda onde?

No Oracle Multitenant, existem dois tipos de "cidadãos":

### 🌍 COMMON Users (C##)
- Criados no `CDB$ROOT`.
- O nome obrigatoriamente começa com `C##` (ex: `C##ADMIN_CORP`).
- Podem logar em qualquer PDB se tiverem permissão. Ideal para monitoramento e DBAs globais.

### 📍 LOCAL Users
- Criados dentro de um PDB específico.
- Só existem e só "enxergam" o que está naquele PDB (ex: usuário `APP_USER` no `PDB_PROD`).

---

## 📂 User vs. Schema: A Diferença

Diferente do SQL Server ou MySQL, no Oracle:
- **User:** É o ID de login (quem acessa). 🔑
- **Schema:** É a coleção de objetos (tabelas, views) daquele usuário. 📦

> [!IMPORTANT]
> **Regra de Ouro:** Ao criar um usuário (`CREATE USER FINANCE...`), o Oracle cria automaticamente um Schema com o mesmo nome.

> [!TIP]
> **Dica de Especialista:** Para aplicações, use nomes genéricos (ex: `APP_PRODUCAO`) em vez de nomes de pessoas, para que o schema sobreviva à rotatividade da equipe.

---

## � Gestão Física: Onde os Dados "Moram"

No Oracle, você define onde os arquivos físicos serão criados no disco:

### O Parâmetro Mestre
```sql
ALTER SYSTEM SET db_create_file_dest='C:\app\oracle\oradata\newpdbs' SCOPE=both;
```
- **db_create_file_dest:** Diz ao Oracle onde salvar os arquivos de novos PDBs.
- **SCOPE=both:** A alteração vale para a memória (imediato) e para o `spfile` (permanece após reboot).

### Verificação de Configuração
```sql
show parameter create
```

---

## 🛠️ Manipulação Avançada de PDBs

Recursos para agilizar o dia a dia e controlar o uso de recursos.

### Clonagem de PDBs (The Power of Clone)
Útil para criar ambientes de teste ou desenvolvimento instantâneos.
```sql
CREATE PLUGGABLE DATABASE PDB_DEV FROM PDB_PROD;
```

### Definição de Limites (Storage)
Evita que um PDB "engula" todo o disco do servidor.
```sql
-- Exemplo de criação com limite de tamanho
CREATE PLUGGABLE DATABASE PDB_APP 
  ADMIN USER admin_app IDENTIFIED BY senha123 
  STORAGE (MAXSIZE 2G);
```

### Exclusão com Limpeza Total
```sql
DROP PLUGGABLE DATABASE NOME_PDB INCLUDING DATAFILES;
```
> [!WARNING]
> O `INCLUDING DATAFILES` é vital. Sem ele, o banco é removido da lista lógica, mas os arquivos continuam ocupando espaço físico no disco.

---

## �🛠️ Comandos de Sobrevivência (Cheat Sheet)

### Navegação de Containers
```sql
show con_name;                         -- Onde eu estou agora? 🧭
show pdbs;                             -- Quais PDBs estão abertos?
alter session set container=NOME_PDB;  -- Entrar em um PDB.
alter session set container=CDB$ROOT;  -- Voltar para o "Prédio" (CDB).
```

### Gestão de PDBs
```sql
alter pluggable database NOME_PDB open;              -- Ligar o PDB (iniciam fechados por padrão).
create pluggable database PDB_DEV from PDB_PROD;     -- Clonagem instantânea para teste!
drop pluggable database NOME_PDB including datafiles; -- ⚠️ Excluir tudo (remove arquivos do disco).
```

### Permissões e Segurança
```sql
GRANT CONNECT TO usuario;              -- Apenas deixa logar.
GRANT ALL PRIVILEGES TO usuario;       -- Dá as chaves do castelo (cuidado!).
REVOKE SELECT ANY TABLE FROM usuario;  -- Retira o "super-olho" de ver tudo.
```
