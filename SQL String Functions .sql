/*Question 1 — LEN()

You’re preparing an employee report and HR wants to identify employees whose names are unusually long.
Write a query to return EmployeeID, EmployeeName, and Salary for employees whose EmployeeName contains more than 10 characters.
Your query ??*/

Select * from Employees

Select EmployeeID, EmployeeName, Salary from Employees 
Where Len(EmployeeName) >10


/*Question 2 — LEN()

Level: Intermediate / Work-Style
HR wants a report showing each employee's name and the number of characters in their name.
Return:
EmployeeID | EmployeeName | NameLength*/

SELECT EmployeeID,
EmployeeName,
LEN(EmployeeName) as NameLength
from Employees 


/*Question 3 — LEN()

Level: Intermediate+ / Work-Style
You’re doing a data-quality check. HR suspects some employee names contain trailing spaces, which can cause reporting issues.
Write a query to find employees where the stored name length is different from the length after removing trailing spaces.

Return:
EmployeeID | EmployeeName | StoredLength | CleanLength
Use LEN() and an appropriate string function. ??*/

Select EmployeeID, EmployeeName, DATALENGTH(EmployeeName) AS StoredLength, DATALENGTH(TRIM(EmployeeName)) CleanLength from Employees

/*Question 4 — DATALENGTH()

Level: Intermediate / Work-Style

You are preparing a database-size audit report. Return:

EmployeeID | EmployeeName | CharacterCount | ByteCount

Use both LEN() and DATALENGTH().*/

Select EmployeeID,
EmployeeName,
LEN(EmployeeName) as CharacterCount,
DATALENGTH (EmployeeName) AS ByteCount
from Employees

/*Question 5 — LEFT()
Level: Intermediate / Work-Style
You’re preparing an employee directory, and HR wants a quick name prefix for reporting.

Return:
EmployeeID | EmployeeName | NamePrefix
Where NamePrefix contains the first 3 characters of EmployeeName.
Use LEFT(). ??*/

Select EmployeeID,
EmployeeName,
LEft(Employeename,3) as NamePrefix
from Employees 

/*Question 6 — LEFT()

Level: Intermediate+ / Work-Style
You’re generating employee codes from names. HR wants the first 2 characters of the employee name, but only for employees 
whose names contain at least 5 characters.

Return:
EmployeeID | EmployeeName | NameCode
Use LEFT() and LEN() together. ??*/

Select EmployeeId, EmployeeName, LEft(EmployeeName,2) as NameCode from Employees
Where LEN(EmployeeName) >= 5
