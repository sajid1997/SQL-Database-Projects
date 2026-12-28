/*
Top 2 employees per department by number of days marked Present.

Assumption based on the original column names and joins:
- Employees(EmployeeID, EmployeeName, DepartmentName)
- Attendances(EmployeeID, Status)
- Each Present attendance row represents one attendance record/day.
If the table can contain multiple Present records per employee per day,
use a distinct attendance date instead.
*/
;WITH EmployeePresentCounts AS
(
    SELECT
        E.EmployeeID,
        E.EmployeeName,
        E.DepartmentName,
        COUNT(*) AS PresentCount
    FROM Employees AS E
    INNER JOIN Attendances AS A
        ON A.EmployeeID = E.EmployeeID
    WHERE A.Status = 'Present'
    GROUP BY
        E.EmployeeID,
        E.EmployeeName,
        E.DepartmentName
),
RankedEmployees AS
(
    SELECT
        EmployeeID,
        EmployeeName,
        DepartmentName,
        PresentCount,
        DENSE_RANK() OVER
        (
            PARTITION BY DepartmentName
            ORDER BY PresentCount DESC
        ) AS DepartmentRank
    FROM EmployeePresentCounts
)
SELECT
    EmployeeID,
    EmployeeName,
    DepartmentName,
    PresentCount,
    DepartmentRank
FROM RankedEmployees
WHERE DepartmentRank <= 2
ORDER BY DepartmentName, DepartmentRank, EmployeeName;
