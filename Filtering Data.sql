-- Chapter 4 — Filtering Data (reviewed corrections)

 /*Question 1 — Basic
 Display all employees whose age is greater than 25.*/
 SELECT *
 FROM Employees
 WHERE Age > 25;

 /*Question 2 — Intermediate
 Display employee name, age, and department for employees aged 25–35
 in IT, HR, or Finance.
 NOTE: This join assumes Employees.DepartmentName stores Department.DepartmentID.
 Verify the key relationship against your actual schema.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE E.Age BETWEEN 25 AND 35
   AND D.DepartmentName IN ('IT', 'HR', 'Finance');

 /*Question 3 — Advanced
 Employees not in IT or HR and whose age is NOT between 25 and 30.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE D.DepartmentName NOT IN ('IT', 'HR')
   AND E.Age NOT BETWEEN 25 AND 30;

 /*Question 4 — Advanced
 Name starts with A OR ends with n, and age > 25.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE (E.EmployeeName LIKE 'A%' OR E.EmployeeName LIKE '%n')
   AND E.Age > 25;

 /*Question 5 — Name contains a but does not start with A.*/
 SELECT EmployeeName, Age, DepartmentName
 FROM Employees
 WHERE EmployeeName LIKE '%a%'
   AND EmployeeName NOT LIKE 'a%';

 /*Question 6 — Exactly five characters in the name.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE LEN(E.EmployeeName) = 5;

 /*Question 7 — Starts with A and has exactly five characters.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE E.EmployeeName LIKE 'A%'
   AND LEN(E.EmployeeName) = 5;

 /*Question 8 — Starts with A or S, has at least five characters, age > 25.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE (E.EmployeeName LIKE 'A%' OR E.EmployeeName LIKE 'S%')
   AND LEN(E.EmployeeName) >= 5
   AND E.Age > 25;

 /*Question 9 — Exactly two occurrences of letter a, case-insensitive.*/
 SELECT E.EmployeeName, E.Age, D.DepartmentName
 FROM Employees AS E
 INNER JOIN Department AS D
     ON D.DepartmentID = E.DepartmentName
 WHERE LEN(E.EmployeeName)
       - LEN(REPLACE(LOWER(E.EmployeeName), 'a', '')) = 2
   AND E.Age > 25;
