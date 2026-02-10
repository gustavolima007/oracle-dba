# Lab de Recovery: Perda de Datafile

**Objetivo:** Simular a perda de um datafile de uma tablespace de dados e realizar o recovery.

## Cenário
1. Identificar o caminho do datafile.
2. Deletar o arquivo a nível de SO.
3. Tentar acessar os dados (deve falhar).
4. Realizar o Restore e Recover via RMAN.

## Comandos Úteis
```sql
select file_name from dba_data_files;
```
```bash
rman target /
RMAN> restore datafile '...';
RMAN> recover datafile '...';
```
