# Subqueries: a query inside a query

Small Oracle SQL note from my studies: a subquery answers a smaller question first, and the outer query uses that answer to filter or compare.

## Example

```sql
SELECT employee_id, last_name, salary
FROM   employees
WHERE  salary > (SELECT AVG(salary) FROM employees)
ORDER  BY salary DESC;
```

## What to check

- Scalar subquery: the inner query returns one value — here, the average salary — and the outer query compares each row against it. If it ever returns more than one row, Oracle raises ORA-01427 instead of guessing.
- `IN` for a list: `WHERE department_id IN (SELECT department_id FROM departments WHERE location_id = 1700)` keeps employees whose department is in that location.
- Correlated `EXISTS`: `WHERE EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.department_id)` asks "does a partner exist?" row by row, without bringing the partner's columns along.
- Classic trap: `NOT IN` with a NULL in the list returns no rows at all, silently — the comparison becomes unknown for every row. When the column can be NULL, `NOT EXISTS` is the safe anti-join.
- A subquery that only matches keys often reads better as a JOIN. I keep the subquery when the inner question is an aggregate or an existence check, and switch to JOIN when I need columns from both sides.

## Rule of thumb

One value: scalar subquery. A list: IN. Existence: EXISTS. And never NOT IN over a nullable column — that is the bug that returns empty and looks like "no data".
