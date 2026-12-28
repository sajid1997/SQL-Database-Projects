/* Salary Band Analysis
 Business rule:
 - Below 30,000: Low
 - 30,000 to less than 70,000: Medium
 - 70,000 and above: High
 This assigns exactly 70,000 to High to avoid overlapping band boundaries. */

SELECT
    CASE
        WHEN Salary < 30000 THEN 'Low'
        WHEN Salary < 70000 THEN 'Medium'
        ELSE 'High'
    END AS SalaryBand,
    COUNT(*) AS EmployeeCount
FROM Mulazim
GROUP BY
    CASE
        WHEN Salary < 30000 THEN 'Low'
        WHEN Salary < 70000 THEN 'Medium'
        ELSE 'High'
    END
ORDER BY
    CASE
        WHEN Salary < 30000 THEN 1
        WHEN Salary < 70000 THEN 2
        ELSE 3
    END;
