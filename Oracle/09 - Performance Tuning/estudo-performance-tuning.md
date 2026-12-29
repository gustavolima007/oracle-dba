# Performance tuning de instância — meu resumo

Tuning de instância não é girar parâmetro até melhorar. É descobrir onde o tempo do banco está indo e atacar a maior fatia primeiro.

## Método: tempo, não achismo

1. **DB Time** é a moeda: tempo total que as sessões gastam trabalhando ou esperando. Se o DB Time não cai, o tuning não funcionou, por mais bonito que o gráfico fique.
2. **Wait events** mostram onde o tempo vai: CPU, I/O (`db file sequential/scattered read`), lock (`enq: TX - row lock contention`), commit (`log file sync`), rede (`SQL*Net message from client` — esse é tempo ocioso esperando a aplicação, não é problema do banco).
3. **ASH** (`V$ACTIVE_SESSION_HISTORY`) para o agora e para os últimos minutos; **AWR** para comparar períodos (antes/depois, hoje x semana passada no mesmo horário). AWR/ASH completo depende de licença do Diagnostics Pack — confira antes de usar em produção.

## Memória

- **SGA**: buffer cache (blocos de dados), shared pool (SQL parseado e dicionário), redo log buffer.
- **PGA**: memória por sessão — sorts, hash joins. `PGA_AGGREGATE_TARGET` mal dimensionado vira sort em disco (`temp`) e query arrastando.
- Automatic Memory Management (`MEMORY_TARGET`) simplifica, mas em servidor grande prefiro controlar SGA/PGA separadamente para previsibilidade.
- HugePages no Linux evita overhead de page table com SGA grande — item que deixei pendente no meu checklist de instalação justamente por ser ajuste fino, não fundamento.

## I/O e armazenamento

- Leitura física alta com buffer cache hit baixo pode ser falta de memória **ou** SQL lendo muito mais do que precisa (full scan em tabela grande por falta de índice/estatística). Antes de comprar disco, confira o SQL.
- Redo log em disco lento aparece como `log file sync` alto: commit esperando. Separar redo de datafile ajuda quando o storage é compartilhado.
- Tablespace temporária pequena ou mal dimensionada: sort/hash transborda e a sessão espera I/O em temp.

## Locks e concorrência

- `enq: TX - row lock contention` quase sempre é aplicação segurando transação aberta: usuário abriu tela, alterou e foi almoçar. O banco está certo; o processo é que está errado.
- Deadlock (`ORA-00060`) é ordem de acesso inconsistente entre transações — resolve no código, não em parâmetro.
- Transação longa também segura undo e pode gerar `ORA-01555` para quem lê.

## Parâmetros: poucos e com motivo

- Não existe "parâmetro mágico de performance". `OPTIMIZER_MODE`, `CURSOR_SHARING` e afins mudam comportamento global e podem piorar o que estava bom.
- `CURSOR_SHARING = FORCE` só como remédio temporário para aplicação que não usa bind variable — o conserto de verdade é na aplicação.
- Toda mudança de parâmetro: registrar antes, mudar uma coisa por vez, medir DB Time e top waits depois, no mesmo perfil de carga.

## Checklist rápido de instância lenta

```sql
-- Quem está ativo e esperando o quê, agora
SELECT sid, username, status, wait_class, event, seconds_in_wait, sql_id
FROM v$session
WHERE status = 'ACTIVE' AND type = 'USER'
ORDER BY seconds_in_wait DESC;

-- Top waits da instância desde o startup (cuidado: acumulado, não é "agora")
SELECT event, total_waits, time_waited_micro/1e6 AS segundos
FROM v$system_event
WHERE wait_class <> 'Idle'
ORDER BY time_waited_micro DESC
FETCH FIRST 15 ROWS ONLY;
```

Regra que sigo: uma mudança por vez, com medição antes e depois. Tuning sem medição é superstição com acesso de DBA.
