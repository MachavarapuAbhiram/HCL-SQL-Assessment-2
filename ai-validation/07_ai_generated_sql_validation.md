# AI-Generated SQL Query Validation

## 1. Objective

To generate a department summary query using AI, identify logical errors, correct the query and independently validate the results.

## 2. AI Tool Used

ChatGPT

## 3. Prompt Used

Generate a MySQL query to display all department names, total employees, total salary and average salary for each department, including departments that have no employees.

## 4. Initial AI-Generated Practice Query

```sql
SELECT d.DepartmentName,
       COUNT(*) AS TotalEmployees,
       SUM(e.Salary) AS TotalSalary,
       AVG(e.Salary) AS AverageSalary
FROM Department d
LEFT JOIN Employee e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;
```

## 5. Issues Identified

The initial practice query intentionally included a common logical error.

- COUNT(*) counts all joined rows, including unmatched rows.
- Marketing has no employees, but the query returns an employee count of 1.
- SUM returns NULL for departments without employees.

## 6. Corrected SQL Query

```sql
SELECT d.DepartmentName,
       COUNT(e.EmployeeID) AS TotalEmployees,
       COALESCE(SUM(e.Salary), 0) AS TotalSalary,
       AVG(e.Salary) AS AverageSalary
FROM Department d
LEFT JOIN Employee e
ON d.DepartmentID = e.DepartmentID
GROUP BY d.DepartmentID, d.DepartmentName;
```

## 7. Corrections Made

- Replaced COUNT(*) with COUNT(e.EmployeeID) to count actual employees.
- Used COALESCE to return zero for departments without salary records.
- Retained NULL for average salary when no employees exist.

## 8. Independent Validation Queries

```sql
SELECT COUNT(*) AS ActualEmployees
FROM Employee;

SELECT SUM(Salary) AS ActualTotalSalary
FROM Employee;

SELECT COUNT(*) AS MarketingEmployees
FROM Employee
WHERE DepartmentID = 4;
```

## 9. Expected Validation Results

| Department | Employees | Total Salary | Average Salary |
|---|---:|---:|---:|
| IT | 2 | 110000 | 55000 |
| HR | 1 | 55000 | 55000 |
| Finance | 1 | 35000 | 35000 |
| Marketing | 0 | 0 | NULL |

- Total employees: 4
- Total salary: 200000
- Marketing employees: 0

## 10. Conclusion

This exercise demonstrates the importance of validating AI-generated SQL queries. A query may execute without syntax errors but still produce logically incorrect results. Independent validation helps ensure accuracy.

## 11. Execution Evidence

![AI SQL Validation](../screenshots/ai_validation.png)
