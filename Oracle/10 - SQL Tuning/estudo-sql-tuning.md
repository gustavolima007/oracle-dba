# SQL tuning — meu resumo

A maior parte do "banco lento" que já vi era meia dúzia de SQLs comendo o DB Time. Tuning de SQL é achar esses SQLs e entender o plano deles.

## Achar o SQL culpado

```sql
-- Top SQL por tempo médio por execução (não só pelo total)
SELECT sql_id,
       executions,
       ROUND(elapsed_time/1e6, 2)            AS elapsed_s,
       ROUND(elapsed_time/NULLIF(executions,0)/1e6, 4) AS s_por_exec,
       buffer_gets,
       disk_reads,
       SUBSTR(sql_text, 1, 80)               AS trecho
FROM v$sql
WHERE executions > 0
ORDER BY elapsed_time / executions DESC
FETCH FIRST 20 ROWS ONLY;
```

SQL mediano executado um milhão de vezes pesa mais que SQL lento executado uma vez. Olho os dois: total e média.

## Plano de execução de verdade

- `EXPLAIN PLAN` mostra o plano **estimado**, sem executar e sem estatísticas reais de execução. Serve para uma primeira olhada, não para concluir.
- O plano que importa é o do cursor que executou: `DBMS_XPLAN.DISPLAY_CURSOR(sql_id, child_number, 'ALLSTATS LAST')`. Comparo **linhas estimadas x linhas reais** em cada operação — onde a estimativa erra feio, ali está o problema (estatística velha, correlação de colunas, bind com valor atípico).
- `A-Rows` muito maior que `E-Rows` em join = o otimizador escolheu join e ordem pensando numa tabela pequena que não é.

## Estatísticas

- Estatística desatualizada é causa número um de plano ruim. `DBMS_STATS.GATHER_TABLE_STATS` com método adequado; em tabela grande, amostragem automática costuma bastar.
- Histograma quando a coluna tem distribuição torta (status com 99% 'FECHADO' e 1% 'ABERTO'): sem histograma, o otimizador chuta média e erra o plano dos dois lados.
- Estatística de índice junto, e preferência salva (`DBMS_STATS.SET_TABLE_PREFS`) para a coleta automática não desfazer o ajuste.

## Índices

- Índice resolve busca seletiva; não resolve query que lê 40% da tabela — aí full scan é o plano certo e forçar índice piora.
- Função na coluna do `WHERE` (`TRUNC(data) = ...`, `UPPER(nome) = ...`) impede uso de índice comum: ou reescrevo a query, ou crio índice de função sabendo o custo.
- Conversão implícita de tipo (`WHERE codigo = '123'` numa coluna `NUMBER`, ou o contrário) também mata índice e ainda pode virar erro. Tipo certo no bind.
- Índice composto: ordem das colunas pelo padrão de filtro. Igualdade primeiro, faixa por último.
- Todo índice novo cobra em escrita. Antes de criar, meço; depois de criar, confirmo que o plano mudou e o tempo caiu. Índice que ninguém usa, removo.

## Bind variables e parse

- Literal diferente a cada execução = hard parse a cada execução = shared pool cheia e CPU gasta parseando. Bind variable resolve e ainda protege contra SQL injection.
- Bind peeking: o primeiro valor do bind pode gerar plano bom para ele e ruim para os outros (coluna torta). Adaptive cursor sharing ajuda, mas vale conferir os child cursors em `V$SQL` quando "a mesma query às vezes é lenta".

## Reescrever antes de hint

- Hint é último recurso e vira dívida: o dado muda, o hint continua forçando plano velho. Prefiro corrigir estatística, índice e a própria query.
- `SELECT *` em produção: traz coluna que ninguém usa, impede index-only scan e quebra quando a tabela muda. Lista de colunas explícita.
- Join duplicando ou sumindo linha: conferir cardinalidade e `NULL` em `NOT IN` (prefiro `NOT EXISTS`) antes de culpar o otimizador. Tuning não pode mudar o resultado — comparo contagem e agregados antes/depois da otimização.

## Meu roteiro para uma query lenta

1. Reproduzir com os mesmos binds e volume parecido com produção.
2. Plano real com `ALLSTATS LAST`; achar onde estimativa e realidade divergem.
3. Estatística está atual? Histograma faz falta?
4. Índice existente está sendo usado? Se não, por quê (função na coluna, conversão de tipo, seletividade baixa)?
5. Uma mudança por vez, medir tempo e buffer gets antes/depois, conferir que o resultado não mudou.
