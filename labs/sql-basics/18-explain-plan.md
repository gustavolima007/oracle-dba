# Reading an EXPLAIN PLAN

Small Oracle SQL note from my studies: the execution plan is the optimizer telling me how it intends to fetch the rows. Reading it before tuning anything saves me from guessing.

## Example

```sql
EXPLAIN PLAN FOR
SELECT employee_id, last_name
FROM   employees
WHERE  department_id = 60;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
```

## What to check

- TABLE ACCESS FULL means Oracle reads the whole table. INDEX RANGE SCAN plus TABLE ACCESS BY INDEX ROWID means it walks the index to the matching rowids, then fetches those rows. Neither is "good" or "bad" by itself.
- A full scan wins when the query returns a large share of the table: jumping through an index row by row costs more than reading it once, in order. The index wins when the filter is selective.
- Cost and cardinality in the plan are optimizer estimates, not measurements. They come from table statistics — stale statistics mean a wrong estimate and possibly the wrong plan.
- EXPLAIN PLAN shows the estimated plan without running the query. For what actually ran, I check DBMS_XPLAN.DISPLAY_CURSOR after execution, ideally with actual row counts, and compare estimated vs actual rows.

## Rule of thumb

Slow query: plan first, change second, plan again. If the estimate and reality disagree, I fix the statistics before I blame the SQL.
