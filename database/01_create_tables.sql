CREATE DATABASE EmployeeDB;
USE EmployeeDB;
SHOW DATABASES;
USE EmployeeDB;

CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);
CREATE TABLE Employee (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    City VARCHAR(50),
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
);
SHOW TABLES;
DESC Department;
DESC Employee;