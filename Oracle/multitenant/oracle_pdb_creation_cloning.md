# Oracle PDB: Criação e Clonagem

Este guia descreve os comandos essenciais para gerenciar a criação e clonagem de **Pluggable Databases (PDBs)** no Oracle Multitenant.

---

## 1. Preparação: Destino dos Arquivos (OMF)
Antes de criar um PDB, é recomendável definir onde os arquivos de dados serão criados automaticamente (Oracle Managed Files).

```sql
-- Definir o destino dos arquivos
ALTER SYSTEM SET db_create_file_dest='C:\app\newpdbs' SCOPE=BOTH;

-- Verificar o parâmetro
SHOW PARAMETER db_create_file_dest;
```

---

## 2. Criação de um Novo PDB
Criação a partir do `PDB$SEED`.

### Criação Simples
```sql
CREATE PLUGGABLE DATABASE pdb1 
ADMIN USER admin IDENTIFIED BY benvindo1;
```

### Criação com Limite de Espaço (Storage)
```sql
CREATE PLUGGABLE DATABASE pdb2 
ADMIN USER admin IDENTIFIED BY benvindo1 
STORAGE (MAXSIZE 1G);
```

---

## 3. Clonagem de PDB
Utilizado para criar bases de teste ou desenvolvimento a partir de uma base existente.

```sql
-- Criar um clone (pdb2_test) a partir de um PDB existente (pdb2)
CREATE PLUGGABLE DATABASE pdb2_test FROM pdb2;
```

---

## 4. Monitoramento e Status
Comandos para verificar o estado dos PDBs no CDB.

```sql
-- Listar PDBs e seus modos de abertura (MOUNTED, READ WRITE, etc)
SELECT name, open_mode FROM v$pdbs;

-- Abrir um PDB após a criação (PDBs novos nascem em modo MOUNTED)
ALTER PLUGGABLE DATABASE pdb1 OPEN;

-- Abrir todos os PDBs de uma vez
ALTER PLUGGABLE DATABASE ALL OPEN;
```
