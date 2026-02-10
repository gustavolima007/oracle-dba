# 🎭 Cenário: Perda Crítica de Datafile

## 🚩 O Problema
Um administrador de sistemas executou um `rm -rf` no diretório de dados por engano, removendo um dos datafiles da tablespace `USERS`. O banco ainda está no ar, mas queries que acessam essa tablespace começaram a falhar com `ORA-01110`.

## 🎯 Objetivo
Restaurar e recuperar o datafile perdido sem causar downtime nas outras tablespaces (se possível) ou realizando o recovery completo.

## 📑 Requisitos
- Banco em modo `ARCHIVELOG`.
- Pelo menos um backup full disponível no RMAN.
