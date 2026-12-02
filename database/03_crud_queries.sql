USE EmployeeDB;
UPDATE Employee
SET Salary = 48000
WHERE EmployeeID = 101;
SELECT * FROM Employee;
DELETE FROM Employee
WHERE EmployeeID = 105;
SELECT * FROM Employee;
SELECT * FROM Employee
WHERE Salary > 50000;
SELECT * FROM Employee
WHERE City = 'Guntur';
SELECT * FROM Employee
WHERE EmployeeName LIKE 'R%';
SELECT * FROM Employee
WHERE City = 'Guntur'
AND EmployeeName LIKE 'R%';