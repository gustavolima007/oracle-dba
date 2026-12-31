# SELECT with alias and DISTINCT

Small Oracle SQL note from my studies: column aliases make the result readable, and DISTINCT removes duplicate rows from the result set.

## Example

```sql
SELECT DISTINCT department_id AS dept,
       job_id        AS job
FROM   employees
ORDER  BY dept, job;
```

## What to check

- `AS` is optional for a column alias, but I keep it because the intent is clearer when reading the query later.
- `DISTINCT` applies to the whole selected row, not to a single column: two rows are duplicates only when every selected column matches.
- The alias can be used in `ORDER BY`, but not in `WHERE`, because `WHERE` is evaluated before the alias exists.
- If I only need to know whether duplicates exist, counting first is cheaper than eyeballing the result:

```sql
SELECT department_id, job_id, COUNT(*) AS qty
FROM   employees
GROUP  BY department_id, job_id
HAVING COUNT(*) > 1
ORDER  BY qty DESC;
```

## Rule of thumb

Use `DISTINCT` when the question is "which combinations exist?". If the question is "how many of each?", use `GROUP BY` with `COUNT(*)` instead — hiding duplicates with DISTINCT can mask a join that is multiplying rows.
