USE EmployeeDB;
CREATE VIEW HighSalaryEmployees AS
SELECT EmployeeID, EmployeeName, Salary, City
FROM Employee
WHERE Salary > 50000;

SELECT * FROM HighSalaryEmployees;

CREATE INDEX idx_city
ON Employee(City);

SHOW INDEX FROM Employee;

ALTER TABLE Employee
ADD CONSTRAINT chk_salary
CHECK (Salary > 0);

SELECT * FROM Employee
WHERE EmployeeID = 101;