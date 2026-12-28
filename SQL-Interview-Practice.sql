/* SQL Interview Practice — Department and Salary Analysis
Expected table: Mulazim(EmployeeName, Department, Salary)
*/

/* Question 11 — Employees tied for the highest salary in their department. */
SELECT EmployeeName, Department, Salary
FROM Mulazim AS M
WHERE Salary =
(
    SELECT MAX(M2.Salary)
    FROM Mulazim AS M2
    WHERE M2.Department = M.Department
)
ORDER BY Department, EmployeeName;


/* Question 12 — Departments with average salary > 70,000
and more than five employees. */
SELECT
    Department,
    AVG(CAST(Salary AS DECIMAL(18, 2))) AS AvgSalary,
    COUNT(*) AS TotalEmployees
FROM Mulazim
GROUP BY Department
HAVING AVG(Salary) > 70000
   AND COUNT(*) > 5
ORDER BY AvgSalary DESC;


/* Question 15 — Salary difference from department average.
Positive = above average; negative = below average. */
;WITH DepartmentAverage AS
(
    SELECT
        Department,
        AVG(CAST(Salary AS DECIMAL(18, 2))) AS AvgSalary
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.EmployeeName,
    M.Department,
    M.Salary,
    M.Salary - A.AvgSalary AS DifferenceFromDeptAvg
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
ORDER BY M.Department, M.Salary DESC;
