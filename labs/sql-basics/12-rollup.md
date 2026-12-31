# ROLLUP: detail, subtotals and grand total in one query

Small Oracle SQL note from my studies: GROUP BY ROLLUP adds subtotal rows to the grouped result, so one query returns the detail, each subtotal and the grand total.

## Example

```sql
SELECT department_id,
       job_id,
       COUNT(*)    AS employees,
       SUM(salary) AS payroll
FROM   employees
GROUP  BY ROLLUP (department_id, job_id)
ORDER  BY department_id NULLS LAST, job_id NULLS LAST;
```

## What to check

- Three levels come back: one row per department and job, one subtotal row per department (job_id NULL), and one grand total row (both NULL). Without ROLLUP that report takes three queries and a UNION ALL.
- Column order in ROLLUP matters: `ROLLUP (department_id, job_id)` subtotals by department. Swapping the columns subtotals by job instead — a different report, no error.
- Subtotal NULLs look like data NULLs. `GROUPING(job_id)` returns 1 on subtotal rows and 0 on detail rows, which is how I label them: `CASE WHEN GROUPING(job_id) = 1 THEN 'subtotal' ELSE job_id END`.
- Report trap: never sum the whole payroll column of a ROLLUP result. Detail plus subtotals plus grand total counts the same money three times.

## Rule of thumb

ROLLUP when the report needs detail and totals from the same grouping, in hierarchy order. And I always mark subtotal rows with GROUPING, so nobody reads a subtotal NULL as missing data.
