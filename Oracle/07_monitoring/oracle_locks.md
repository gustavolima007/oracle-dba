# 🔎 Guia de Emergência: Identificação de Locks

Este guia contém os comandos essenciais para identificar quem está bloqueando quem no banco de dados e como resolver essas situações.

---

## 🚨 1. Visão Direta: Quem está bloqueado?

Use este comando para ver rapidamente quais sessões estão esperando por outras.

```sql
select
    blocking_session "Bloqueador",
    sid "Esperando",
    serial#,
    wait_class,
    seconds_in_wait "Segundos em Espera",
    event "Evento de Espera"
from v$session
where blocking_session is not null;
```

---

## 🔍 2. Detalhando o Lock (Objetos e Modos)

Se precisar saber **qual objeto** está sendo travado e por qual usuário.

```sql
select
    s.sid,
    s.serial#,
    s.username,
    s.status,
    l.type "Tipo Lock",
    decode(l.lmode, 
        0, 'None', 
        1, 'Null', 
        2, 'Row-S (SS)', 
        3, 'Row-X (SX)', 
        4, 'Share', 
        5, 'S/Row-X (SSX)', 
        6, 'Exclusive', 'Any') "Modo",
    o.object_name "Objeto Travado"
from v$session s
join v$lock l on s.sid = l.sid
left join dba_objects o on l.id1 = o.object_id
where s.username is not null
  and l.type = 'TM'; -- TM = Table Lock / Enqueue
```

---

## 🧠 3. Auditoria de Sessão Específica

Se você tem o SID (ex: 9) e quer saber mais sobre essa sessão.

### Identificar Máquina e Programa:
```sql
select sid, serial#, username, status, program, machine, osuser
from v$session
where sid = 9;
```

### Ver o que ela está fazendo/esperando:
```sql
select event, wait_class, seconds_in_wait, state
from v$session
where sid = 9;
```

---

## 🔥 4. Resolvendo o Problema (KILL SESSION)

> [!CAUTION]
> Use com cuidado. Derrubar uma sessão de produção pode causar rollback em processos importantes.

Se você identificou o `SID` e o `SERIAL#` do **Bloqueador** e precisa removê-lo:

```sql
-- Formato: alter system kill session 'SID,SERIAL#';
alter system kill session '9,1234';
```

---

## 🎯 Dicas Rápidas
- **Ninguém preso?** Se `select count(*) from v$session where blocking_session is not null` retornar 0, não há bloqueios ativos.
- **Sessão Inativa?** Às vezes o lock é mantido por uma sessão `INACTIVE` que esqueceu de dar `COMMIT` ou `ROLLBACK`. O Kill Session resolve.
