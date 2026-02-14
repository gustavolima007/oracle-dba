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

### 1. Verificar tempo de atividade (Startup Time)
🔬 **Validação nível DBA:** Verifique se o banco subiu automaticamente com o boot do Windows.

```sql
select instance_name, startup_time from v$instance;
```
> [!NOTE]
> Se o `startup_time` for exatamente o horário do boot do Windows, o banco subiu via serviço. Caso contrário, ele pode ter sido iniciado manualmente.

### 2. Verificar Pluggable Databases (PDBs)
Em ambientes Multitenant (CDB), os PDBs precisam estar abertos.

```sql
show pdbs;
```

> [!TIP]
> Se os PDBs estiverem em estado `MOUNTED`, você pode abri-los com:
> `alter pluggable database all open;`

---

## 📌 Dicas Úteis
- **Windows Services:** Verifique o serviço `OracleService[SID]` no `services.msc`.
- **Alert Log:** Em caso de erros, consulte o alert log para diagnósticos detalhados.
