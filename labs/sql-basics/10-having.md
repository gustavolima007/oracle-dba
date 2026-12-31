# HAVING: filtering groups, not rows

Small Oracle SQL note from my studies: WHERE filters rows before grouping, HAVING filters groups after the aggregates are computed.

## Example

```sql
SELECT department_id,
       COUNT(*)              AS employees,
       ROUND(AVG(salary), 2) AS avg_salary
FROM   employees
WHERE  hire_date >= DATE '2015-01-01'
GROUP  BY department_id
HAVING COUNT(*) > 5
   AND AVG(salary) > 6000
ORDER  BY avg_salary DESC;
```

## What to check

- Order of evaluation matters: WHERE runs first and removes rows, GROUP BY forms the groups, HAVING keeps only the groups that pass. The hire-date filter above changes which rows enter the average; the HAVING conditions judge the finished groups.
- Aggregate conditions cannot go in WHERE: `WHERE COUNT(*) > 5` raises ORA-00934, because at WHERE time the groups do not exist yet.
- The opposite mistake also happens: putting a plain row condition in HAVING, like `HAVING department_id <> 90`. Oracle may accept it when the column is in the GROUP BY, but it groups rows that could have been discarded earlier and makes the reader guess the intent. Row filters belong in WHERE.
- HAVING without GROUP BY treats the whole table as one group: `SELECT COUNT(*) FROM employees HAVING COUNT(*) > 100;` returns the count only if the condition holds, otherwise no rows.

## Rule of thumb

Filter rows in WHERE, filter groups in HAVING. If the condition mentions an aggregate, it is HAVING; if it judges a single row, it is WHERE — and earlier is cheaper.
