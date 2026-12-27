# Scripts de diagnóstico Oracle

Scripts SQL prontos para copiar e colar no SQL*Plus/SQLcl durante um incidente.
Somente leitura: nenhum altera dados ou parâmetros da instância.

| Script | Para quê |
|---|---|
| `01_sessoes_espera.sql` | Quem está esperando o quê agora (sessões ativas, evento de espera, SQL atual) |
| `02_locks_bloqueios.sql` | Cadeia de bloqueios: quem trava quem |
| `03_top_sql.sql` | SQLs mais pesados da última hora (AWR/ASH) |
| `04_tablespaces.sql` | Uso e espaço livre por tablespace |

Requer acesso às views `V$`/`DBA_` indicadas em cada script (perfil DBA ou
`SELECT_CATALOG_ROLE`). Em PDB, rode conectado no PDB alvo.
