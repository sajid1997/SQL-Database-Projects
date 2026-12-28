/* Task 1
 Return the employees who have the second-highest DISTINCT salary in each department.
 DENSE_RANK gives the same rank to employees with tied salaries. */
;WITH SalaryRanks AS
(
    SELECT
        Department,
        EmployeeName,
        Salary,
        DENSE_RANK() OVER
            (PARTITION BY Department ORDER BY Salary DESC) AS SalaryRank
    FROM Mulazim
)
SELECT Department, EmployeeName, Salary
FROM SalaryRanks
WHERE SalaryRank = 2;


/* Task 2
 Show each employee's salary against the department average. */
;WITH DepartmentAverage AS
(
    SELECT Department, AVG(Salary) AS AverageSalaryOfDepartment
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.Department,
    M.EmployeeName,
    M.Salary,
    A.AverageSalaryOfDepartment,
    CASE
        WHEN M.Salary > A.AverageSalaryOfDepartment THEN 'YES'
        ELSE 'NO'
    END AS AboveDeptAvg
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department;


/* Task 3
 Classify employees as Above Average, Average, or Below Average. */
;WITH DepartmentAverage AS
(
    SELECT Department, AVG(Salary) AS DepartmentAverageSalary
    FROM Mulazim
    GROUP BY Department
)
SELECT
    M.EmployeeName,
    M.Department,
    M.Salary,
    A.DepartmentAverageSalary,
    CASE
        WHEN M.Salary > A.DepartmentAverageSalary THEN 'Above Average'
        WHEN M.Salary = A.DepartmentAverageSalary THEN 'Average'
        ELSE 'Below Average'
    END AS PerformanceCategory
FROM Mulazim AS M
INNER JOIN DepartmentAverage AS A
    ON A.Department = M.Department
ORDER BY M.Department, M.Salary DESC;
