/* Third-highest DISTINCT salary in the entire company.
DENSE_RANK assigns the same rank to tied salaries. */
;WITH SalaryRanks AS
(
    SELECT
        EmployeeName,
        Salary,
        DENSE_RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
    FROM Mulazim
)
SELECT EmployeeName, Salary
FROM SalaryRanks
WHERE SalaryRank = 3
ORDER BY EmployeeName;
