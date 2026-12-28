/* Employees tied for the highest salary in each department.
Expected table: Employees(EmployeeName, Department, Salary). */

;WITH SalaryRanking AS
(
    SELECT
        EmployeeName,
        Department,
        Salary,
        DENSE_RANK() OVER
        (
            PARTITION BY Department
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
)
SELECT EmployeeName, Department, Salary
FROM SalaryRanking
WHERE SalaryRank = 1
ORDER BY Department, EmployeeName;
