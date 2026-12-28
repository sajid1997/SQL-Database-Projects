-- Chapter 4 — Filtering Data (SQL Server)
-- Expected table: Employees(EmployeeName, Age, DepartmentName).

/* Question 1 — Employees older than 25. */
SELECT *
FROM Employees
WHERE Age > 25;

/* Question 2 — Employees aged 25–35 in IT, HR, or Finance. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE Age BETWEEN 25 AND 35
  AND DepartmentName IN ('IT', 'HR', 'Finance');

/* Question 3 — Exclude IT and HR, and exclude ages 25–30. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE DepartmentName NOT IN ('IT', 'HR')
  AND Age NOT BETWEEN 25 AND 30;

/* Question 4 — Name starts with A or ends with n; age > 25. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE (EmployeeName LIKE 'A%' OR EmployeeName LIKE '%n')
  AND Age > 25;

/* Question 5 — Name contains a but does not start with a. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE EmployeeName LIKE '%a%'
  AND EmployeeName NOT LIKE 'a%';

/* Question 6 — Exactly five characters in the name. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE LEN(EmployeeName) = 5;

/* Question 7 — Starts with A and has exactly five characters. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE EmployeeName LIKE 'A%'
  AND LEN(EmployeeName) = 5;

/* Question 8 — Starts with A or S, has at least five characters, age > 25. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE (EmployeeName LIKE 'A%' OR EmployeeName LIKE 'S%')
  AND LEN(EmployeeName) >= 5
  AND Age > 25;

/* Question 9 — Exactly two occurrences of letter a, case-insensitive. */
SELECT EmployeeName, Age, DepartmentName
FROM Employees
WHERE LEN(EmployeeName)
      - LEN(REPLACE(LOWER(EmployeeName), 'a', '')) = 2
  AND Age > 25;
