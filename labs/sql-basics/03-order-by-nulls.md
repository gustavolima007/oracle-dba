# ORDER BY with NULLS FIRST and NULLS LAST

Small Oracle SQL note from my studies: in Oracle, NULL is treated as larger than any value, so the default sort puts NULLs last in ASC order and first in DESC order. When that is not what I mean, I say it explicitly.

## Example

```sql
SELECT employee_id, last_name, commission_pct
FROM   employees
ORDER  BY commission_pct DESC NULLS LAST;
```

Without `NULLS LAST`, employees with no commission would come first in a DESC sort, which reads like they earn the most commission.

## What to check

- Oracle default: `ASC` puts NULLs last, `DESC` puts NULLs first, because NULL counts as the largest value.
- `NULLS FIRST` / `NULLS LAST` override the default without changing the sort direction of the real values.
- This is different from some other databases, where NULL counts as the smallest value. Porting a query without checking this flips the top rows silently.
- Counting first helps: `SELECT COUNT(*) FROM employees WHERE commission_pct IS NULL;` tells me how many rows the NULL placement will move.

## Rule of thumb

If the sorted column can be NULL, I write the NULL placement explicitly. The reader should not need to remember the database default to trust the first rows of the result.
