# Indexes: faster reads, slower writes

Small Oracle SQL note from my studies: a B-tree index is a sorted shortcut to rows. It makes selective reads fast and every write a little more expensive, because the index must be maintained too.

## Example

```sql
CREATE INDEX employees_department_idx
  ON employees (department_id);

SELECT employee_id, last_name
FROM   employees
WHERE  department_id = 60;
```

## What to check

- An index helps when the filter is selective: few rows out of many. Filtering half the table through an index is usually slower than reading the table once, and the optimizer knows it.
- Primary keys and unique constraints already create an index. Creating a second index on the same column is pure write cost with no read benefit.
- Foreign key columns deserve an index in most cases: joins use them, and deleting a parent row without an index on the child FK can lock the child table.
- Every INSERT, UPDATE of the indexed column and DELETE also maintains the index. Ten indexes on a write-heavy table is a design decision, not a free lunch.
- I never create an index on a guess. First the slow query, then the execution plan, then the index — and I measure before and after with the same data.

## Rule of thumb

Index for the queries I actually run, prove it with the plan and the timing, and remember the write side pays for every index I add.
