# LEFT JOIN: keep every row from the left table

Small Oracle SQL note from my studies: a LEFT JOIN returns every row from the left table, and rows without a match come back with NULL in the columns from the right table.

## Example

```sql
SELECT d.department_id,
       d.department_name,
       e.employee_id,
       e.last_name
FROM   departments d
LEFT JOIN employees e
  ON   e.department_id = d.department_id
ORDER  BY d.department_name, e.last_name;
```

## What to check

- A department with no employees still appears, once, with NULL employee columns. That is the whole point: missing partners stay visible instead of disappearing like in an INNER JOIN.
- Anti-join pattern: add `WHERE e.employee_id IS NULL` to list only departments with nobody in them.
- Classic trap: filtering the right table in `WHERE`, like `WHERE e.salary > 5000`, silently turns the LEFT JOIN into an INNER JOIN, because the NULL rows fail the filter. A condition on the right table that should not remove left rows belongs in `ON`.
- Row count can still grow: a department with 10 employees returns 10 rows. LEFT JOIN preserves left rows, it does not deduplicate them.

## Rule of thumb

LEFT JOIN answers "show me everything on the left, and the partner when there is one". If I filter the right side, I decide consciously whether that filter goes in ON or WHERE — they mean different things.
