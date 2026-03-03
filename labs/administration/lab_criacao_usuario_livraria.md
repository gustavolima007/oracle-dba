# 🧪 Lab: Administração de PDBs e Gestão de Usuários (Livraria)

Este laboratório foca na criação de um usuário em um ambiente Multitenant, seguindo as melhores práticas de isolamento e privilégios.

---

## 1. Contextualização e Navegação
Antes de qualquer operação, é preciso garantir que estamos no container correto. No ambiente Multitenant, o Oracle inicia por padrão no `CDB$ROOT`.

```sql
-- Alterna o contexto para o Pluggable Database específico
ALTER SESSION SET CONTAINER = pdb2;

-- Valida se a mudança foi aplicada com sucesso
SHOW con_name;
```

---

## 2. Verificação de Pré-requisitos (Storage)
Um erro comum é tentar criar usuários sem garantir que a estrutura de armazenamento (TABLESPACE) existe no PDB.

```sql
-- Lista as tablespaces disponíveis no container atual
SELECT tablespace_name FROM dba_tablespaces;
```

> [!NOTE]
> Se a tablespace **USERS** não existir, ela deve ser criada antes do próximo passo para evitar o erro `ORA-00959`.

---

## 3. Gestão de Identidade e Acesso
Ao criar usuários, evite o uso de aspas duplas no nome para prevenir problemas de *Case Sensitivity*.

```sql
-- Criação do usuário (O Oracle salvará internamente como LIVRARIA)
CREATE USER livraria IDENTIFIED BY a123;

-- Validação da existência no dicionário de dados
SELECT username, account_status 
FROM dba_users 
WHERE username = 'LIVRARIA';
```

---

## 4. Configuração de Quotas e Privilégios
Sem quota, o usuário não pode gravar dados, mesmo que tenha permissão de criar tabelas.

```sql
-- Define cota ilimitada para o usuário na tablespace de dados
ALTER USER livraria QUOTA UNLIMITED ON users;

-- Atribuição de privilégios administrativos para ambiente de LAB
-- Nota: Em produção, utilize o princípio do privilégio mínimo.
GRANT ALL PRIVILEGES TO livraria;
```

---

## 5. Padronização de Perfil (Fix de Sintaxe)
Evite aspas no nome do usuário. No Oracle, `USERS` e `TEMP` são objetos padrão do sistema.

```sql
-- Ajuste de tablespaces padrão e desbloqueio de conta
ALTER USER livraria 
  DEFAULT TABLESPACE users 
  TEMPORARY TABLESPACE temp 
  ACCOUNT UNLOCK;
```

---

## 6. Teste de Objeto (DDL)
```sql
-- Criando a primeira tabela no schema do usuário
CREATE TABLE livraria.autor (
    id   INT, 
    nome VARCHAR2(30)
);
```
