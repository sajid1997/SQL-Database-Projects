/* Employees whose salary is higher than their department average.
The original file mixed Employees and Mulazim. This corrected version
uses Mulazim consistently, based on the department-average practice set. */
;WITH DepartmentAverage AS
(
    SELECT
        Department,
        AVG(CAST(Salary AS DECIMAL(18, 2))) AS AvgDepartmentSalary
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.EmployeeName,
    M.Department,
    M.Salary,
    A.AvgDepartmentSalary
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
WHERE M.Salary > A.AvgDepartmentSalary
ORDER BY M.Department, M.Salary DESC;
