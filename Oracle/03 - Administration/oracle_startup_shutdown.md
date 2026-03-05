# Guia de Startup e Shutdown - Oracle Database

Este guia detalha o procedimento correto para desligar e ligar o banco de dados Oracle, garantindo a integridade dos dados e a validação do estado do banco.

---

## 🛑 Desligando o Banco de Dados

Sempre desligue o banco de dados manualmente **antes** de desligar a máquina virtual ou o servidor Windows.

### 1. Conectar via SQL*Plus como SYSDBA
```sql
sqlplus / as sysdba
```

### 2. Comando de Shutdown
Use o `immediate` para garantir que o banco feche de forma consistente, esperando o término das transações atuais mas impedindo novas conexões.

```sql
shutdown immediate;
```

---

## ⚡ Subindo o Banco Manualmente

Se você desligou o banco e quer subir ele sem reiniciar o servidor Windows.

### 1. Conectar via SQL*Plus como SYSDBA
```sql
sqlplus / as sysdba
```

### 2. Comando de Startup
Isso vai subir a instância e abrir o CDB (Container Database).

```sql
startup;
```

### 3. Abrir os PDBs (Importante!)
O comando `startup` costuma abrir apenas o CDB$ROOT. Para subir seus PDBs:

```sql
alter pluggable database all open;
```

---

## 🚀 Validando o Banco

Após subir o banco (automática ou manualmente), use estes comandos para confirmar se tudo está 100% operacional.

### 1. Status da Instância e CDB
🔬 **Validação nível DBA:** Verifique se a instância está aberta e o modo de operação do CDB.

```sql
-- Verifica se o banco está aberto para leitura e escrita
SELECT instance_name, status, startup_time FROM v$instance;
SELECT name, open_mode FROM v$database;
```
- **STATUS:** Deve ser `OPEN`.
- **OPEN_MODE:** Deve ser `READ WRITE`.

### 2. Status Detalhado dos PDBs
Confirme se todos os seus "apartamentos" (PDBs) subiram no modo correto.

```sql
-- Lista todos os PDBs e seu modo de abertura
SELECT name, open_mode FROM v$pdbs;
```
> [!IMPORTANT]
> Se um PDB estiver em `MOUNTED`, as aplicações não conseguirão conectar. Use:
> `ALTER PLUGGABLE DATABASE ALL OPEN;`

### 3. Verificação do Listener (OS)
Saia do SQL*Plus (`exit`) e verifique se o Listener está aceitando conexões.

```bash
lsnrctl status
```
Verifique se os serviços dos seus PDBs aparecem com o status `READY`.

---

## 📌 Dicas Úteis
- **Startup Time:** O `startup_time` em `v$instance` ajuda a confirmar se o banco reiniciou sozinho com o Windows ou se alguém executou o comando manualmente.
- **Windows Services:** Em caso de falha total ao iniciar, verifique o serviço `OracleService[SID]` no `services.msc`.
