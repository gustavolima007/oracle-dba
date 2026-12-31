# Aggregate functions: MIN, MAX, SUM and the NULL rules

Small Oracle SQL note from my studies: aggregate functions compute one value over a set of rows, and almost all of them quietly ignore NULLs.

## Example

```sql
SELECT MIN(salary) AS lowest,
       MAX(salary) AS highest,
       SUM(salary) AS payroll,
       COUNT(commission_pct) AS with_commission,
       COUNT(*) AS total
FROM   employees;
```

## What to check

- `MIN` and `MAX` work on numbers, dates and text. On dates, `MIN(hire_date)` is the oldest hire and `MAX(hire_date)` the newest — no conversion needed.
- `SUM`, `AVG`, `MIN` and `MAX` ignore NULL values. If every value in the group is NULL, the result is NULL, not zero. That difference matters in a report: zero is a fact, NULL is "no data".
- `COUNT(*)` is the exception: it counts rows, NULLs included. `COUNT(column)` counts only non-NULL values of that column.
- Aggregates without GROUP BY treat the whole table as one group and always return exactly one row, even when the table is empty — COUNT gives 0, the others give NULL.

## Rule of thumb

When a total looks lower than expected, my first suspect is NULLs being skipped, not the data. I count NULLs explicitly before blaming the sum.
