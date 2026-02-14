# 02 - Oracle MultiTenant (CDB e PDB)


![alt text](CDB_e_PDB.png)

CDB = Container Database
PDB = Pluggable Database


Utilização:

![alt text](Comun_e_local.png)

PDBs:

![alt text](PDBs.png)

- Criando usuario

```sql
create user C##COMMONUSER identified by "commonuser" container=all;

grant connect to C##COMMONUSER container=all;

grant create table to C##COMMONUSER container=current;
```


create table t1(a number ); 
-- EU ESTOU CRIANDO TABELA NO CONTEXTO DO SUPER USER SYS

- Vamos nos conectar agora no CDB com o user C##COMMONUSER.

```sql
conn  C##COMMONUSER/commonuser;

SHOW USER;
show con_name;

CON_NAME
```