# Safe DELETE, and why TRUNCATE is not a fast DELETE

Small Oracle SQL note from my studies: DELETE removes rows I choose, TRUNCATE empties the table. They look similar in a hurry and behave nothing alike.

## Example

```sql
-- 1. Count with the same predicate
SELECT COUNT(*)
FROM   job_history
WHERE  end_date < DATE '2010-01-01';

-- 2. Sample what will go
SELECT employee_id, start_date, end_date
FROM   job_history
WHERE  end_date < DATE '2010-01-01'
FETCH  FIRST 10 ROWS ONLY;

-- 3. Only then, the DELETE
DELETE FROM job_history
WHERE  end_date < DATE '2010-01-01';
-- Check the affected row count against step 1 before COMMIT.
```

## What to check

- Same routine as a safe UPDATE: count, sample, delete, verify, commit. A DELETE without WHERE empties the table one row at a time, and Oracle does it without asking.
- DELETE is DML: it respects WHERE, generates undo, fires delete triggers and can be rolled back before COMMIT.
- TRUNCATE is DDL: no WHERE, implicit COMMIT before and after, no rollback, and it resets the high water mark, releasing space. It is fast because it does not process rows — which is exactly why it cannot be selective or undone.
- The trap is treating TRUNCATE as "a faster DELETE" in a script. One wrong table name and there is no transaction to roll back, only a restore.

## Rule of thumb

Rows I choose: DELETE, with the count-first routine. Whole table, on purpose, accepting no rollback: TRUNCATE. If I hesitate on the second sentence, it is a DELETE.
