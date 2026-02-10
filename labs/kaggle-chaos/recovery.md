# 🏥 Guia de Recuperação: Kaggle Chaos

## 🔴 Solução: Performance
1. **Identificar:** Usar `EXPLAIN PLAN` para ver o Full Table Scan.
2. **Corrigir:** Criar índice e coletar estatísticas.
   ```sql
   CREATE INDEX idx_product ON lab_kaggle.sales_data(product_name);
   EXEC DBMS_STATS.GATHER_TABLE_STATS('LAB_KAGGLE', 'SALES_DATA');
   ```

## 🔴 Solução: Espaço
1. **Identificar:** `SELECT * FROM dba_free_space;`
2. **Corrigir:** Adicionar datafile ou habilitar autoextend.
   ```sql
   ALTER TABLESPACE tbs_chaos ADD DATAFILE 'tbs_chaos02.dbf' SIZE 50M;
   ```

## 🔴 Solução: UNDO
1. **Identificar:** Monitorar `v$undostat`.
2. **Corrigir:** Aumentar a UNDO tablespace ou otimizar o tamanho das transações (commits intermediários).
