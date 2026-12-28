/* Departments with average salary above 70,000 and more than five employees.
Expected table: Mulazim(Department, Salary). */

SELECT
    Department,
    AVG(CAST(Salary AS DECIMAL(18, 2))) AS AvgSalary,
    COUNT(*) AS TotalEmployees
FROM Mulazim
GROUP BY Department
HAVING AVG(Salary) > 70000
   AND COUNT(*) > 5
ORDER BY AvgSalary DESC;
