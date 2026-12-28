/* Chapter 5 — Sorting Data in SQL Server
Expected table: Employees(EmployeeName, Age, DepartmentName, Salary). */

/* Question 1 — Sort by department, then age descending. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
ORDER BY DepartmentName ASC, Age DESC, EmployeeName ASC;

/* Question 2 — Department headcount, largest first. */
SELECT
    DepartmentName,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentName
ORDER BY TotalEmployees DESC, DepartmentName ASC;

/* Question 3 — Average age and headcount by department. */
SELECT
    DepartmentName,
    AVG(Age) AS AverageAge,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DepartmentName
ORDER BY AverageAge DESC, TotalEmployees DESC;

/* Question 4 — Exactly five oldest employees.
Ties are broken alphabetically by employee name. */
SELECT TOP (5)
    EmployeeName,
    Age,
    DepartmentName
FROM Employees
ORDER BY Age DESC, EmployeeName ASC;
