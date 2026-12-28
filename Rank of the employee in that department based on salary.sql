/* Rank employees by salary within each department.
Tied salaries receive the same rank.
Expected table: Employees(EmployeeName, Department, Salary). */

;WITH DepartmentSalaryRanks AS
(
    SELECT
        Department,
        EmployeeName,
        Salary,
        DENSE_RANK() OVER
        (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
)
SELECT
    Department,
    EmployeeName,
    Salary,
    SalaryRank,
    CASE
        WHEN SalaryRank = 1 THEN 'Top Earner'
        ELSE 'Not Top Earner'
    END AS EarnerStatus
FROM DepartmentSalaryRanks
ORDER BY Department, SalaryRank, EmployeeName;
