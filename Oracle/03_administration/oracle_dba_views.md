# Oracle DBA Views Cheat Sheet

Este guia contém os comandos `SELECT` mais importantes e frequentes para administração de bancos de dados Oracle, focando em visualizações de performance dinâmica (`V$`) e dicionário de dados (`DBA_`).

---

## 1. Informações da Instância e Banco de Dados

### Status da Instância
```sql
SELECT instance_name, host_name, version, startup_time, status, database_status FROM v$instance;
```

### Informações do Banco de Dados
```sql
SELECT name, dbid, log_mode, open_mode, database_role, created FROM v$database;
```

### Versão do Oracle
```sql
SELECT banner FROM v$version;
```

---

## 2. Multitenant (CDB/PDB)

### Listar PDBs e seus Status
```sql
SELECT con_id, name, open_mode, total_size FROM v$pdbs;
```

### Verificar Container Atual
```sql
SELECT sys_context('USERENV', 'CON_NAME') FROM dual;
```

---

## 3. Sessões e Processos

### Sessões Ativas
```sql
SELECT sid, serial#, username, osuser, status, machine, program, sql_id 
FROM v$session 
WHERE status = 'ACTIVE' AND username IS NOT NULL;
```

### SQL sendo executado agora
```sql
SELECT s.sid, s.username, t.sql_text, t.sql_fulltext
FROM v$session s
JOIN v$sql t ON s.sql_id = t.sql_id
WHERE s.status = 'ACTIVE';
```

---

## 4. Armazenamento e Tablespaces

### Uso de Tablespaces
```sql
SELECT tablespace_name, 
       ROUND(used_space * 8192 / 1024 / 1024 / 1024, 2) AS used_gb,
       ROUND(tablespace_size * 8192 / 1024 / 1024 / 1024, 2) AS total_gb,
       ROUND(used_percent, 2) AS pct_used
FROM dba_tablespace_usage_metrics;
```

### Datafiles e Status
```sql
SELECT file_id, file_name, tablespace_name, bytes/1024/1024 AS size_mb, status, online_status 
FROM dba_data_files;
```

---

## 5. Memória (SGA/PGA)

### Resumo da SGA
```sql
SELECT name, value/1024/1024 AS size_mb FROM v$sga;
```

### Uso da PGA por Processo
```sql
SELECT p.spid, s.sid, s.username, p.pga_used_mem/1024/1024 AS pga_used_mb, p.pga_alloc_mem/1024/1024 AS pga_alloc_mb
FROM v$process p
JOIN v$session s ON p.addr = s.paddr
ORDER BY pga_used_mem DESC;
```

---

## 6. Usuários e Segurança

### Listar Usuários e Status
```sql
SELECT username, account_status, created, default_tablespace, profile 
FROM dba_users 
ORDER BY username;
```

### Roles de um Usuário
```sql
SELECT grantee, granted_role, admin_option FROM dba_role_privs WHERE grantee = 'NOME_USUARIO';
```

### Privilégios de Sistema
```sql
SELECT grantee, privilege, admin_option FROM dba_sys_privs WHERE grantee = 'NOME_USUARIO';
```

---

## 7. Logs e Arquivamento

### Redo Logs e Status
```sql
SELECT group#, thread#, sequence#, bytes/1024/1024 AS size_mb, members, status FROM v$log;
```

### Membros dos Redo Logs
```sql
SELECT group#, member FROM v$logfile;
```

### Verificar se Archive Log está ativo
```sql
SELECT log_mode FROM v$database;
```
```
