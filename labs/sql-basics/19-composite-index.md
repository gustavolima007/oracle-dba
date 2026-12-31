# Composite indexes: column order is the design

Small Oracle SQL note from my studies: an index on (department_id, salary) is sorted by department first, salary second. That order decides which queries it can serve well.

## Example

```sql
CREATE INDEX employees_dept_salary_idx
  ON employees (department_id, salary);

-- Uses the index well: equality on the first column, range on the second
SELECT employee_id, salary
FROM   employees
WHERE  department_id = 60
AND    salary > 5000;
```

## What to check

- Equality columns come before range columns. With department_id = 60 fixed, salaries inside that department are already sorted, so salary > 5000 is a clean range scan.
- A filter only on salary cannot use the leading column efficiently — Oracle may skip-scan, but that is a rescue, not a plan. If salary-only queries matter, they need their own index decision.
- More columns is not more better. Each extra column makes the index bigger and writes slower, and only pays when real queries filter or sort by it.
- A covering index includes every column the query needs, so Oracle answers from the index alone and skips the table visit. Great for one hot query, wasteful as a habit.
- I check the plan after creating it. An index the optimizer ignores is just write cost with a name.

## Rule of thumb

Order columns by how my queries filter: equality first, range last, and only the columns real queries use.
