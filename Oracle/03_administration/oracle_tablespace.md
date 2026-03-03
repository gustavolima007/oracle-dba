# 🗳️ Gerenciamento de Tablespaces

Um **Tablespace** é uma unidade lógica de armazenamento no Oracle que agrupa um ou mais arquivos físicos (Datafiles).

---

## 🛠️ Comandos Básicos de Criação

### Tablespace Padrão (Smallfile)
```sql
CREATE TABLESPACE tbs_dados
DATAFILE 'C:\app\administrator\oradata\ORCL\dados01.dbf' 
SIZE 100M 
AUTOEXTEND ON NEXT 10M MAXSIZE 2G;
```

### Tablespace Temporária (Temporary)
```sql
CREATE TEMPORARY TABLESPACE tbs_temp 
TEMPFILE 'C:\app\administrator\oradata\ORCL\temp01.dbf' 
SIZE 50M;
```

---

## 🏢 Exemplo Prático: Isolamento no PDB2

Para o **PDB2**, é uma boa prática criar uma subpasta para manter os arquivos isolados.

### 1. Criar a pasta fisicamente (Windows)
Navegue até o diretório e crie a pasta `pdb2`:
`C:\app\administrator\oradata\ORCL\pdb2\`

### 2. Executar o comando no SQL*Plus
Certifique-se de estar conectado ao PDB2 e que ele esteja em modo `READ WRITE`.

```sql
-- Verificar container atual
show con_name;

-- Criar a tablespace com isolamento de path
CREATE TABLESPACE users 
DATAFILE 'C:\app\administrator\oradata\ORCL\pdb2\users01.dbf' 
SIZE 100M 
AUTOEXTEND ON NEXT 10M MAXSIZE UNLIMITED;
```

---

## 🔍 Consultas de Monitoramento

### Verificar Tablespaces Existentes
```sql
SELECT tablespace_name, status, contents, extent_management 
FROM dba_tablespaces;
```

### Verificar Arquivos de Dados (Datafiles)
```sql
SELECT file_name, tablespace_name, bytes/1024/1024 AS size_mb 
FROM dba_data_files;
```

### Verificar Espaço Utilizado
```sql
SELECT tablespace_name, 
       ROUND(SUM(bytes) / 1024 / 1024, 2) AS total_mb
FROM dba_data_files 
GROUP BY tablespace_name;
```
