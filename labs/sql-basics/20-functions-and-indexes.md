# Functions in WHERE that kill the index

Small Oracle SQL note from my studies: an index stores the column values as they are. Wrap the column in a function and the optimizer can no longer match my filter to the index entries.

## Example

```sql
-- Index on hire_date exists, but this cannot use it as a range:
SELECT employee_id, hire_date
FROM   employees
WHERE  TRUNC(hire_date) = DATE '2026-01-15';

-- Same question, index-friendly:
SELECT employee_id, hire_date
FROM   employees
WHERE  hire_date >= DATE '2026-01-15'
AND    hire_date <  DATE '2026-01-15' + 1;
```

## What to check

- UPPER(last_name) = 'SILVA' cannot use a plain index on last_name. Fixes: a function-based index on UPPER(last_name), or storing the value normalized and filtering the column directly.
- TRUNC on a date column is the classic trap. A range on the raw column says the same thing and lets the index do a clean range scan.
- Implicit conversion is a hidden function: comparing a VARCHAR2 column to a number makes Oracle convert every value, index included in the damage. I match types in the filter.
- LIKE '%silva' starts with a wildcard, so there is no starting point for a range scan. LIKE 'silva%' has one and can use the index.
- I prove it in the plan: same query before and after the rewrite, checking whether INDEX RANGE SCAN appears.

## Rule of thumb

Keep the column bare on one side of the comparison and put the work on the value side. If the function is truly needed, index the function.
