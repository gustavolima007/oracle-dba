# Transactions: COMMIT, ROLLBACK and SAVEPOINT

Small Oracle SQL note from my studies: a transaction starts at the first DML and only ends at COMMIT or ROLLBACK. Until then, the changes are mine alone — and still undoable.

## Example

```sql
UPDATE employees
SET    salary = salary * 1.10
WHERE  department_id = 60;

SAVEPOINT after_raise;

UPDATE employees
SET    commission_pct = 0.10
WHERE  department_id = 60
AND    job_id LIKE 'SA%';

-- Second update looks wrong? Undo only that part:
ROLLBACK TO after_raise;

COMMIT;
```

## What to check

- Read consistency: another session does not see my uncommitted changes. It reads the last committed version, so my half-finished work never leaks into someone else's report.
- ROLLBACK undoes everything since the last COMMIT. ROLLBACK TO a savepoint undoes only the stretch after it and keeps the transaction alive.
- DDL commits implicitly, before and after itself. Running a CREATE or ALTER in the middle of a DML transaction commits the DML too — there is no rollback past that point, whatever the script intended.
- Row locks are held until the transaction ends. An UPDATE left uncommitted over lunch blocks everyone trying to change the same rows, and the wait looks like a hang.

## Rule of thumb

Short transactions, deliberate COMMIT, savepoints for partial undo. And never mix DDL into a DML transaction expecting to roll it all back — the DDL already decided for me.
