# INSERT and MERGE: writing rows without duplicates

Small Oracle SQL note from my studies: a plain INSERT trusts that the row does not exist yet. When the same load can run twice, MERGE makes the write idempotent: update if it exists, insert if it does not.

## Example

```sql
MERGE INTO departments d
USING (SELECT 280 AS department_id, 'Data' AS department_name FROM dual) s
   ON (d.department_id = s.department_id)
WHEN MATCHED THEN
  UPDATE SET d.department_name = s.department_name
WHEN NOT MATCHED THEN
  INSERT (department_id, department_name)
  VALUES (s.department_id, s.department_name);
```

## What to check

- INSERT without a column list breaks the day someone adds a column to the table. I always name the columns, even when it is all of them.
- Running the same INSERT twice gives ORA-00001 on the primary key, or worse, duplicates when there is no key. A load that cannot run twice safely is a load that will hurt during a rerun at 3 a.m.
- MERGE needs a stable key in the ON clause. Without a real unique key, MATCHED becomes a guess and duplicates walk in through the NOT MATCHED door.
- I cannot update a column that is part of the ON condition in WHEN MATCHED — Oracle raises ORA-38104. If the key itself must change, that is a different operation, planned separately.

## Rule of thumb

One-time insert with named columns is fine. Anything that can rerun gets MERGE on a real key, and I test it by running it twice.
