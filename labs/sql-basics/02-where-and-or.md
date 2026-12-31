# WHERE with AND, OR and parentheses

Small Oracle SQL note from my studies: AND binds stronger than OR, so without parentheses the database may filter differently from what I meant.

## Example

```sql
SELECT employee_id, last_name, department_id, salary
FROM   employees
WHERE  (department_id = 60 OR department_id = 90)
AND    salary > 5000
ORDER  BY department_id, salary DESC;
```

## What to check

- Without the parentheses, `department_id = 60 OR department_id = 90 AND salary > 5000` reads as `department_id = 60 OR (department_id = 90 AND salary > 5000)` — everyone from department 60 comes back, salary filter or not.
- I write the parentheses even when the precedence would already do the right thing. The next person reading the query should not need to remember operator precedence to trust the filter.
- `BETWEEN` includes both ends; for dates with time, `>= start AND < next_day` avoids missing rows at 23:59.
- Comparing with NULL needs `IS NULL` / `IS NOT NULL`. `= NULL` never returns true, it returns unknown, and the row disappears silently.

## Rule of thumb

If the WHERE mixes AND and OR, parentheses are mandatory in my queries. And before trusting a filter on real data, I count with the same predicate first and look at a small sample.
