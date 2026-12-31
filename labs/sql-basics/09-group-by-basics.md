# GROUP BY: one row per group

Small Oracle SQL note from my studies: GROUP BY collapses many rows into one row per group, and aggregate functions like COUNT, SUM and AVG compute over each group.

## Example

```sql
SELECT department_id,
       COUNT(*)        AS employees,
       ROUND(AVG(salary), 2) AS avg_salary,
       SUM(salary)     AS total_salary
FROM   employees
GROUP  BY department_id
ORDER  BY department_id;
```

## What to check

- Every column in the SELECT that is not inside an aggregate must be in the GROUP BY. Forgetting one raises ORA-00979, which is Oracle protecting me from an ambiguous result: which row's value would it show for the group?
- `COUNT(*)` counts rows, `COUNT(commission_pct)` counts only non-NULL commissions, and `COUNT(DISTINCT job_id)` counts distinct jobs. Same function name, three different questions.
- `AVG` ignores NULLs. Average commission over sellers only is a different number from average over everybody, and AVG quietly picks the first one. When NULL should count as zero, I say so: `AVG(NVL(commission_pct, 0))`.
- Rows with NULL in the grouping column form their own group. The employee with no department shows up as a NULL department group, which is actually useful to spot bad data.

## Rule of thumb

Before writing the query I say the grain out loud: "one row per department". If the SELECT does not match that sentence, the GROUP BY is wrong.
