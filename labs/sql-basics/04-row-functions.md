# Row functions: UPPER, LOWER, SUBSTR and ROUND

Small Oracle SQL note from my studies: row functions transform each row's values before the result comes back, without changing the stored data.

## Example

```sql
SELECT UPPER(last_name)          AS name_upper,
       LOWER(email)              AS email_lower,
       SUBSTR(job_id, 1, 2)      AS job_prefix,
       ROUND(salary / 12, 2)     AS monthly_salary
FROM   employees;
```

## What to check

- `UPPER` and `LOWER` are handy for comparisons: `WHERE UPPER(last_name) = 'KING'` matches regardless of how the name was typed — but wrapping a column in a function can stop a plain index from being used.
- `SUBSTR(text, start, length)` counts from 1 in Oracle, not 0: `SUBSTR('Oracle', 1, 3)` returns `Ora`.
- `ROUND(number, decimals)` rounds half up; `ROUND(2.5)` is 3 and `ROUND(salary / 12, 2)` keeps cents readable.
- None of these change the table — they only shape the result set. To persist a change, an UPDATE is still needed.

## Rule of thumb

Format in the SELECT, filter on the raw column when possible. If I must filter on a function result, I check whether an index supports it first.
