/* Salary difference from the department average.
Positive = above average; negative = below average.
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
    M.EmployeeName,
    M.Department,
    M.Salary,
    M.Salary - A.AvgSalary AS DifferenceFromDeptAvg
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
ORDER BY M.Department, M.Salary DESC;
