/* SQL Server String Functions Practice */

/* Question 1 — Names longer than 10 characters. */
SELECT EmployeeID, EmployeeName, Salary
FROM Employees
WHERE LEN(EmployeeName) > 10;

/* Question 2 — Return each employee name and its character count. */
SELECT
    EmployeeID,
    EmployeeName,
    LEN(EmployeeName) AS NameLength
FROM Employees;

/* Question 3 — Detect trailing spaces.
DATALENGTH includes trailing spaces; RTRIM removes trailing spaces only. */
SELECT
    EmployeeID,
    EmployeeName,
    DATALENGTH(EmployeeName) AS StoredBytes,
    DATALENGTH(RTRIM(EmployeeName)) AS BytesAfterRemovingTrailingSpaces
FROM Employees
WHERE DATALENGTH(EmployeeName) <> DATALENGTH(RTRIM(EmployeeName));

/* Question 4 — Character count and storage bytes. */
SELECT
    EmployeeID,
    EmployeeName,
    LEN(EmployeeName) AS CharacterCount,
    DATALENGTH(EmployeeName) AS ByteCount
FROM Employees;

/* Question 5 — First three characters of each name. */
SELECT
    EmployeeID,
    EmployeeName,
    LEFT(EmployeeName, 3) AS NamePrefix
FROM Employees;

/* Question 6 — First two characters for names of at least five characters. */
SELECT
    EmployeeID,
    EmployeeName,
    LEFT(EmployeeName, 2) AS NameCode
FROM Employees
WHERE LEN(EmployeeName) >= 5;
