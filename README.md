# SQL Server Practice and Query Projects

A collection of SQL Server exercises focused on employee, department, attendance, and salary data. The repository includes foundational querying, interview-style problems, and analytical SQL patterns.

## Topics Covered

- SELECT, DISTINCT, WHERE, and filtering
- ORDER BY, TOP, OFFSET, and FETCH
- String functions and data-quality checks
- Aggregate functions, GROUP BY, and HAVING
- Subqueries and Common Table Expressions (CTEs)
- Window functions: RANK and DENSE_RANK
- Salary bands and department-level salary comparisons
- Stored procedures and parameters
- Attendance-based employee ranking

## Selected Scripts

| File | Topics |
|---|---|
| [SQL-Basics-to-Advanced.sql](./SQL-Basics-to-Advanced.sql) | Foundational SQL, aggregates, subqueries, CTEs, window functions, and stored procedures |
| [Filtering Data.sql](./Filtering%20Data.sql) | WHERE, BETWEEN, IN, LIKE, and filtering conditions |
| [Sorting-Queries.sql](./Sorting-Queries.sql) | ORDER BY and grouped-result sorting |
| [Limiting-Records.sql](./Limiting-Records.sql) | TOP, OFFSET, FETCH, and WITH TIES |
| [SQL-String-Functions.sql](./SQL-String-Functions.sql) | LEN, LEFT, and DATALENGTH |
| [CTE-Practice.sql](./CTE-Practice.sql) | CTEs and department salary comparisons |
| [Salary-Band-Analysis.sql](./Salary-Band-Analysis.sql) | CASE expressions and salary grouping |
| [Department-Salary-Ranking.sql](./Department-Salary-Ranking.sql) | DENSE_RANK and top-earner labels |
| [Department-Average-Salary-Comparison.sql](./Department-Average-Salary-Comparison.sql) | Employee salary versus department average |
| [Employees-Above-Department-Average.sql](./Employees-Above-Department-Average.sql) | Correlated department-average comparison |
| [Highest-Salary-by-Department.sql](./Highest-Salary-by-Department.sql) | Highest-paid employees by department |
| [Third-Highest-Salary.sql](./Third-Highest-Salary.sql) | Third-highest distinct salary |
| [Top-2-Employees-by-Attendance.sql](./Top-2-Employees-by-Attendance.sql) | Ranking employees by present attendance records |
| [SQL-Interview-Practice.sql](./SQL-Interview-Practice.sql) | Interview-style salary and department questions |
| [Employee-Salary-Difference-from-Department-Average.sql](./Employee-Salary-Difference-from-Department-Average.sql) | Salary variance from department average |
| [Departments-Avg-Salary-Above-70000-and-Headcount-Over-5.sql](./Departments-Avg-Salary-Above-70000-and-Headcount-Over-5.sql) | HAVING with multiple aggregate conditions |
| [Employees-at-Department-Max-Salary.sql](./Employees-at-Department-Max-Salary.sql) | Employees tied for department maximum salary |

## Database Requirements

The exercises use different practice schemas and tables, including `Mulazim`, `Employees`, `Department`, and `Attendances`. These are not assumed to be one unified database. Check the table and column names in each script and prepare the matching schema before execution.

Stored procedure examples use `CREATE OR ALTER PROCEDURE` and require SQL Server 2016 SP1 or later. Check each script's header for its expected table and columns.

## Tools

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- T-SQL

**Author:** Sajid Karim
