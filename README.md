# Oracle SQL EMP/DEPT Assignments (Corrected)

This repository contains cleaned and corrected SQL for EMP and DEPT assignment practice based on your provided questions.

## Structure

- `assignments/ass01` to `assignments/ass10` - 10 separate assignment folders in sequence (each file has Q1 to Q10)
- `assignments/run_all_assignments.sql` - run all 10 assignment folders
- `sql/00_schema_and_sample_data.sql` - EMP/DEPT table create + your exact sample data
- `sql/01_expression_alias.sql` - expressions and aliases
- `sql/02_where_conditions.sql` - WHERE clause, logical operators, LIKE, NULL checks
- `sql/03_aggregate_groupby_having.sql` - aggregate, GROUP BY, HAVING
- `sql/04_subqueries_emp.sql` - single-row subqueries on EMP
- `sql/05_emp_dept_subqueries_and_ranked.sql` - EMP+DEPT subqueries, Nth salary/hiredate patterns
- `sql/99_run_all.sql` - run all scripts in one shot (SQL*Plus)

## Notes

1. These queries are written in Oracle style (SQL*Plus compatible).
2. If your environment is MySQL, replace Oracle-specific functions:
   - `NVL(x, 0)` -> `IFNULL(x, 0)`
   - Oracle date literal `DATE 'YYYY-MM-DD'` can stay, or use `STR_TO_DATE`.
3. Your screenshot data matches classic EMP/DEPT style, so these queries should run directly after table setup.

## Run

```sql
@sql/00_schema_and_sample_data.sql
@sql/01_expression_alias.sql
@sql/02_where_conditions.sql
@sql/03_aggregate_groupby_having.sql
@sql/04_subqueries_emp.sql
@sql/05_emp_dept_subqueries_and_ranked.sql
```

Or just run:

```sql
@sql/99_run_all.sql
```

For folder-wise assignment run:

```sql
@assignments/run_all_assignments.sql
```
