#!/bin/bash

# 💥 1. Simular a falha (DELETAR O ARQUIVO - CUIDADO!)
# rm /u01/app/oracle/oradata/XE/users01.dbf

# 🛠️ 2. Entrar no RMAN e realizar o Restore/Recover
rman target / <<EOF
RESTORE DATAFILE 4;
RECOVER DATAFILE 4;
ALTER DATABASE DATAFILE 4 ONLINE;
EXIT;
EOF
