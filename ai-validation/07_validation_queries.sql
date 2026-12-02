USE EmployeeDB;
SELECT d.DepartmentName,
       COUNT(*) AS TotalEmployees,
       SUM(e.Salary) AS TotalSalary,
       AVG(e.Salary) AS AverageSalary
FROM Department d
LEFT JOIN Employee e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;
SELECT d.DepartmentName,
       COUNT(e.EmployeeID) AS TotalEmployees,
       COALESCE(SUM(e.Salary), 0) AS TotalSalary,
       AVG(e.Salary) AS AverageSalary
FROM Department d
LEFT JOIN Employee e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;
SELECT COUNT(*) AS ActualEmployees
FROM Employee;
SELECT SUM(Salary) AS ActualTotalSalary
FROM Employee;
SELECT COUNT(*) AS MarketingEmployees
FROM Employee
WHERE DepartmentID = 4;