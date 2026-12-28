# SQL Server Practice and Query Projects

A collection of SQL Server exercises focused on employee, department, attendance, and salary data. The repository includes foundational queries and more advanced analytical patterns.

## Topics Covered

- SELECT, DISTINCT, WHERE, and filtering
- ORDER BY, TOP, OFFSET, and FETCH
- String functions and data-quality checks
- Aggregate functions, GROUP BY, and HAVING
- Subqueries and Common Table Expressions (CTEs)
- Window functions: RANK, DENSE_RANK, and running totals
- Salary bands and department-level salary comparisons
- Stored procedures and parameterized queries
- Attendance-based employee ranking

## Selected Scripts

| File | Topics |
|---|---|
| [SQL-Basics-to-Advanced.sql](./SQL-Basics-to-Advanced.sql) | Foundational queries, filtering, aggregates, CTEs, and stored procedures |
| [Filtering Data.sql](./Filtering%20Data.sql) | WHERE, BETWEEN, IN, LIKE, and filtering conditions |
| [Sorting-Queries.sql](./Sorting-Queries.sql) | ORDER BY, grouped results, and sorting |
| [Limiting-Records.sql](./Limiting-Records.sql) | TOP, OFFSET, FETCH, and WITH TIES |
| [SQL-String-Functions.sql](./SQL-String-Functions.sql) | LEN, LEFT, DATALENGTH, and trailing-space checks |
| [CTE-Practice.sql](./CTE-Practice.sql) | CTEs and department salary comparisons |
| [Salary-Band-Analysis.sql](./Salary-Band-Analysis.sql) | CASE expressions and salary grouping |
| [Top-2-Employees-by-Attendance.sql](./Top-2-Employees-by-Attendance.sql) | Ranking employees by present attendance records |
| [Third-Highest-Salary.sql](./Third-Highest-Salary.sql) | Third-highest distinct salary using DENSE_RANK |

Other scripts cover department averages, top salaries, and interview-style SQL questions.

## Database Requirements

The exercises reference practice tables such as `Mulazim`, `Employees`, `Department`, and `Attendances`. These are separate practice schemas; prepare the matching tables and columns before running each script.

Some exercises use a Department-to-Employee join key that should be checked against the actual schema before execution.

## Tools

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL

**Author:** Sajid Karim
