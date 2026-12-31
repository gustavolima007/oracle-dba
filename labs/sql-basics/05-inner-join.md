# INNER JOIN: only rows that match on both sides

Small Oracle SQL note from my studies: an INNER JOIN returns only the rows that find a match in both tables. Everything else silently disappears from the result.

## Example

```sql
SELECT e.employee_id,
       e.last_name,
       d.department_name
FROM   employees   e
JOIN   departments d
  ON   d.department_id = e.department_id
ORDER  BY d.department_name, e.last_name;
```

## What to check

- An employee with `department_id` NULL does not appear. Neither does a department with no employees. If the question needs those rows, INNER JOIN is the wrong tool — that is LEFT JOIN territory.
- I always qualify columns with the table alias (`e.department_id`). With two tables in the FROM, an unqualified column that exists in both raises ORA-00918, and even when it does not error, the reader has to guess where it came from.
- The join condition belongs in `ON`, the filter belongs in `WHERE`. Mixing them works for INNER JOIN, but keeping them separate makes the intent clear and avoids surprises when the join type changes later.
- Before trusting the row count, I compare: count of the join vs count of employees. If the join returns more rows than employees, the other table has duplicate keys and the join is multiplying rows.

## Rule of thumb

INNER JOIN answers "which rows have a partner on the other side?". If missing partners matter, I count them first with a LEFT JOIN and `IS NULL`, then decide.
