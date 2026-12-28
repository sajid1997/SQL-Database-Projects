/* Compare every employee salary with the department average.
Expected table: Mulazim(EmployeeName, Department, Salary). */

;WITH DepartmentAverage AS
(
    SELECT
        Department,
        AVG(CAST(Salary AS DECIMAL(18, 2))) AS AvgSalary
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.Department,
    M.EmployeeName,
    M.Salary,
    A.AvgSalary,
    CASE
        WHEN M.Salary > A.AvgSalary THEN 'Above Average'
        WHEN M.Salary = A.AvgSalary THEN 'Average'
        ELSE 'Below Average'
    END AS SalaryCategory
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
ORDER BY M.Department, M.EmployeeName;
