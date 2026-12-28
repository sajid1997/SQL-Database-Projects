/* Chapter 5 — Sorting Data in SQL Server

IMPORTANT SCHEMA NOTE:
The original queries join Department.DepartmentID to Employees.DepartmentName.
That relationship looks unusual. Confirm whether Employees should contain DepartmentID.
If so, change the ON clause to D.DepartmentID = E.DepartmentID.
*/

/* Question 1 — Sort by department, then age descending.
Assumes the original join key is valid. */
SELECT E.EmployeeName, E.Age, D.DepartmentName
FROM Employees AS E
INNER JOIN Department AS D
    ON D.DepartmentID = E.DepartmentName
ORDER BY D.DepartmentName ASC, E.Age DESC, E.EmployeeName ASC;

/* Question 2 — Department headcount, largest first. */
SELECT
    D.DepartmentName,
    COUNT(*) AS TotalEmployees
FROM Employees AS E
INNER JOIN Department AS D
    ON D.DepartmentID = E.DepartmentName
GROUP BY D.DepartmentName
ORDER BY TotalEmployees DESC, D.DepartmentName ASC;

/* Question 3 — Average age and headcount by department. */
SELECT
    D.DepartmentName,
    AVG(E.Age) AS AverageAge,
    COUNT(*) AS TotalEmployees
FROM Employees AS E
INNER JOIN Department AS D
    ON D.DepartmentID = E.DepartmentName
GROUP BY D.DepartmentName
ORDER BY AverageAge DESC, TotalEmployees DESC;

/* Question 4 — Exactly five oldest employees.
Ties are broken alphabetically by employee name. */
SELECT TOP (5)
    E.EmployeeName,
    E.Age,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Department AS D
    ON D.DepartmentID = E.DepartmentName
ORDER BY E.Age DESC, E.EmployeeName ASC;
