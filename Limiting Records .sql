/* Chapter 6 — Limiting Records in SQL Server
 Topics: TOP, TOP PERCENT, WITH TIES, OFFSET and FETCH. */

 /* Question 1 — Five oldest employees. */
 SELECT TOP (5) EmployeeName, Age
 FROM Employees
 ORDER BY Age DESC, EmployeeName ASC;

 /* Question 2 — Five youngest employees. */
 SELECT TOP (5) EmployeeName, Age
 FROM Employees
 ORDER BY Age ASC, EmployeeName ASC;

 /* Question 3 — Three longest employee names. */
 SELECT TOP (3)
     EmployeeName,
     LEN(EmployeeName) AS NameLength
 FROM Employees
 ORDER BY LEN(EmployeeName) DESC, EmployeeName ASC;

 /* Question 4 — Five oldest employees in selected departments.
 NOTE: Department join assumes DepartmentName stores DepartmentID; verify schema. */
 SELECT TOP (5)
     E.EmployeeName,
     E.Age,
     D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE D.DepartmentName IN ('IT', 'HR', 'Finance')
 ORDER BY E.Age DESC, E.EmployeeName ASC;

 /* Question 5 — Employees 11–20 by EmployeeID. */
 SELECT *
 FROM Employees
 ORDER BY EmployeeID
 OFFSET 10 ROWS
 FETCH NEXT 10 ROWS ONLY;

 /* Question 6 — Top 10 percent by salary, including ties. */
 SELECT TOP (10) PERCENT WITH TIES
     EmployeeName,
     Salary
 FROM Employees
 ORDER BY Salary DESC;
