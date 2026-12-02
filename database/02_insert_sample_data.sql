INSERT INTO Department
(DepartmentID, DepartmentName)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing');
SELECT * FROM Department;
INSERT INTO Employee
(EmployeeID, EmployeeName, Salary, City, DepartmentID)
VALUES
(101, 'Ravi', 45000, 'Guntur', 1),
(102, 'Priya', 55000, 'Hyderabad', 2),
(103, 'Rahul', 60000, 'Chennai', 1),
(104, 'Sneha', 35000, 'Guntur', 3),
(105, 'Kiran', 50000, 'Bangalore', 2);
SELECT * FROM Employee;
