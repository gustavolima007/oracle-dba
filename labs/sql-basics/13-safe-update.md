# Safe UPDATE: count first, then write

Small Oracle SQL note from my studies: an UPDATE without WHERE updates the whole table, and Oracle will happily do it. My habit is to count and sample with the exact same predicate before writing anything.

## Example

```sql
-- 1. Count with the same predicate
SELECT COUNT(*)
FROM   employees
WHERE  department_id = 60
AND    salary < 5000;

-- 2. Look at a sample of what will change
SELECT employee_id, last_name, salary
FROM   employees
WHERE  department_id = 60
AND    salary < 5000
FETCH  FIRST 10 ROWS ONLY;

-- 3. Only then, the UPDATE
UPDATE employees
SET    salary = salary * 1.10
WHERE  department_id = 60
AND    salary < 5000;
-- Check the affected row count against step 1 before COMMIT.
```

## What to check

- The predicate in the count and in the UPDATE must be identical, copy and paste, not retyped. A retyped predicate is how a safe plan turns into a different update.
- I declare the expected number of affected rows before running. If the UPDATE reports a different count, that is a stop sign: ROLLBACK and investigate, no COMMIT on hope.
- No COMMIT in the same breath. Run the UPDATE, verify with a SELECT in the same session, then commit as a separate deliberate step.
- If the scope is ambiguous — which rows, exactly? — I stop and ask before writing. Guessing the scope of a write is how incidents start.

## Rule of thumb

Count, sample, update, verify, commit. Five steps, in this order, every time the table matters.
