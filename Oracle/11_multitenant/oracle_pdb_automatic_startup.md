
# Alteração do PDB para inicialização automática

Por padrão, os Pluggable Databases (PDBs) não são iniciados automaticamente quando o Container Database (CDB) é iniciado. É necessário alterar o estado deles para que iniciem junto com o CDB.

Verifique o status atual dos PDBs:
```sql
show pdbs;
```

Para abrir um PDB manualmente, utilize o comando `ALTER PLUGGABLE DATABASE`:
```sql
alter pluggable database orclpdb open;
alter pluggable database pdb3 open;
```

Verifique novamente para confirmar que estão abertos:
```sql
show pdbs;
```

## Salvando o estado do PDB para inicialização automática

Use o comando `SAVE STATE` para que, na próxima vez que o CDB for reiniciado, os PDBs entrem no modo READ WRITE automaticamente.

```sql
alter pluggable database orclpdb save state;
alter pluggable database pdb3 save state;
```

Com isso, o estado dos PDBs é preservado.

## Testando a configuração

Para testar, reinicie o banco de dados:
```sql
-- Desligar o banco
shu;

-- Iniciar o banco
startup;

-- Verificar o status dos PDBs
sho pdbs;
```

Após o reinício, os PDBs para os quais o estado foi salvo devem estar no modo READ WRITE.
