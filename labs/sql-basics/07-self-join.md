# Self-join: joining a table to itself

Small Oracle SQL note from my studies: a self-join is the same table twice in the FROM, with two aliases playing two roles. The classic case is employee and manager living in the same table.

## Example

```sql
SELECT e.last_name  AS employee,
       m.last_name  AS manager
FROM   employees e
LEFT   JOIN employees m
  ON   m.employee_id = e.manager_id
ORDER  BY manager NULLS LAST, employee;
```

## What to check

- The aliases are not decoration here, they are the whole trick: `e` is the employee, `m` is the manager. Without two aliases Oracle cannot tell which copy of the table each column comes from.
- I use LEFT JOIN on purpose: the president has `manager_id` NULL, and with INNER JOIN the top of the company would silently disappear from the report.
- The join condition connects the foreign key to the primary key of the same table: `e.manager_id = m.employee_id`. Reading it backwards is the most common mistake, and the result still runs — it just lists subordinates as if they were managers.
- One level only. For the full hierarchy chain, a self-join is not enough; that is `CONNECT BY` territory in Oracle, or a recursive CTE.

## Rule of thumb

Same table, two roles, two aliases. And I sanity-check with the president: if the person with no manager is missing from the result, the join type is wrong.
