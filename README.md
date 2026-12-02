# SQL Practice Assessment – 3

## Student Details

- **Name:** Machavarapu Abhiram
- **Student ID:** 2300080099
- **Database:** MySQL
- **Version:** MySQL 8.0
- **Tool Used:** MySQL Workbench

## Project Overview

This assessment demonstrates practical knowledge of SQL database design, CRUD operations, joins, aggregation functions, views, indexes, constraints, transactions and AI-generated SQL validation.

The project uses Department and Employee tables connected through a foreign key relationship.

## Tasks Completed

| Task | Description | Marks |
|---|---|---:|
| 1 | Database Design | 5 |
| 2 | CRUD and Filtering | 10 |
| 3 | Joins and Aggregation | 15 |
| 4 | Views, Indexes and Constraints | 5 |
| 5 | Transactions | 5 |
| 6 | AI SQL Validation | 10 |
| Total | | 50 |

## SQL File Description

| File | Description |
|---|---|
| 01_create_tables.sql | Creates the database, Department and Employee tables with primary and foreign keys. |
| 02_insert_sample_data.sql | Inserts department records and five employee records. |
| 03_crud_queries.sql | Performs update, delete and filtering operations using WHERE, LIKE and AND. |
| 04_joins_aggregations.sql | Demonstrates INNER JOIN, LEFT JOIN, COUNT, AVG, GROUP BY and HAVING. |
| 05_views_indexes_constraints.sql | Creates a high-salary view, City index and positive salary CHECK constraint. |
| 06_transactions.sql | Demonstrates COMMIT and ROLLBACK operations. |
| 07_validation_queries.sql | Contains AI-generated SQL and independent validation queries. |
| 07_ai_generated_sql_validation.md | Documents the AI-generated query, logical issues, corrections and validation results. |

## Database Design

### Department Table

- DepartmentID – Primary Key
- DepartmentName – Unique and NOT NULL

### Employee Table

- EmployeeID – Primary Key
- EmployeeName – NOT NULL
- Salary – Positive decimal value
- City – Employee location
- DepartmentID – Foreign Key

The Department and Employee tables have a one-to-many relationship.

## Execution Instructions

1. Open MySQL Workbench.
2. Connect to the local MySQL server.
3. Open and execute the SQL scripts in numerical order from 01 to 06.
4. Execute 07_validation_queries.sql to validate the AI-generated query.
5. Verify the results using the Result Grid and Action Output.

The scripts are intended to be executed in order on a fresh assessment database. Repeated execution of table, index or constraint creation statements may produce duplicate-object errors.

Database used:

```sql
CREATE DATABASE EmployeeDB;
USE EmployeeDB;
```

## Transactions

- COMMIT permanently updates Ravi's salary from 48000 to 50000.
- ROLLBACK cancels the temporary update of Priya's salary from 55000 to 70000.
- Priya's final salary remains 55000.

## AI SQL Validation

ChatGPT was used to generate a department summary practice query.

The initial example intentionally included a common logical error involving COUNT(*) with LEFT JOIN.

### Corrections

- Replaced COUNT(*) with COUNT(e.EmployeeID).
- Used COALESCE to display zero total salary for empty departments.
- Retained NULL for average salary in departments without employees.

### Corrected Query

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

### Validation Results

- Total employees: 4
- Total salary: 200000
- Marketing employees: 0

Detailed documentation is available in the [AI SQL Validation Report](ai-validation/07_ai_generated_sql_validation.md).

## Execution Screenshots

### Table Creation

![Table Creation](screenshots/table_creation.png)

### CRUD Operations

![Query Execution](screenshots/query_execution.png)

### Joins and Aggregations

![Joins and Aggregations](screenshots/joins_aggregations.png)

### Transactions

![Transactions](screenshots/transactions.png)

### AI SQL Validation

![AI Validation](screenshots/ai_validation.png)

## Conclusion

This assessment provided practical experience in relational database design, SQL query execution, data manipulation, transaction management and AI-generated SQL validation using MySQL Workbench.