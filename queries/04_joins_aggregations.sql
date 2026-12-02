USE EmployeeDB;
SELECT Employee.EmployeeName,
       Employee.Salary,
       Department.DepartmentName
FROM Employee
INNER JOIN Department
ON Employee.DepartmentID = Department.DepartmentID;
SELECT Department.DepartmentName,
       Employee.EmployeeName
FROM Department
LEFT JOIN Employee
ON Department.DepartmentID = Employee.DepartmentID;
SELECT Department.DepartmentName,
       COUNT(Employee.EmployeeID) AS TotalEmployees
FROM Department
LEFT JOIN Employee
ON Department.DepartmentID = Employee.DepartmentID
GROUP BY Department.DepartmentID,
         Department.DepartmentName;
         SELECT AVG(Salary) AS AverageSalary
FROM Employee;
SELECT Department.DepartmentName,
       AVG(Employee.Salary) AS AverageSalary
FROM Department
LEFT JOIN Employee
ON Department.DepartmentID = Employee.DepartmentID
GROUP BY Department.DepartmentID,
         Department.DepartmentName;
         SELECT Department.DepartmentName,
       AVG(Employee.Salary) AS AverageSalary
FROM Department
INNER JOIN Employee
ON Department.DepartmentID = Employee.DepartmentID
GROUP BY Department.DepartmentID,
         Department.DepartmentName
HAVING AVG(Employee.Salary) > 50000;