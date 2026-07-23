# Employee Data Analysis Using MySQL

## Project Overview

This project analyses a synthetic employee dataset using MySQL. The objective is to examine workforce distribution, salary patterns, department-level expenses, performance ratings, hiring trends and missing data.

The project contains 100 employee records, 8 departments and 89 performance-review records.

## Project Objectives

- Analyse employee distribution across departments
- Examine salary ranges and department-level salary expenses
- Compare employee salaries with company and department averages
- Analyse department-wise performance ratings
- Identify employees with missing department, salary, email or review information
- Study employee joining trends
- Generate business insights using SQL query results

## Database Structure

### departments

Contains department information:

- Department ID
- Department name
- Location
- Manager name

### employees

Contains employee information:

- Employee ID and name
- Gender and email
- Department ID
- Job title and salary
- Joining date
- Employment status

### performance_reviews

Contains performance information:

- Review ID
- Employee ID
- Review date
- Performance rating
- Attendance percentage

## Tools Used

- MySQL
- MySQL Workbench
- SQL

## SQL Concepts Applied

- SELECT, WHERE and ORDER BY
- BETWEEN, DISTINCT and LIMIT
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries and correlated subqueries
- String functions
- Date functions
- NULL handling with COALESCE
- CASE expressions
- CAST and TIMESTAMPDIFF

## Analysis Performed

The project contains 30 business-analysis questions divided into:

1. Database verification
2. Basic employee analysis
3. Department analysis
4. JOIN analysis
5. Subqueries and advanced analysis
6. String, date and NULL analysis

## Key Business Insights

- 84% of employees are active, 11% have resigned and 5% are on leave.
- Employee salaries range from ₹32,000 to ₹95,000, with an average salary of ₹54,918.37.
- Data Analytics, Finance and Marketing have the highest employee count with 13 employees each.
- Data Analytics has the highest total salary expense at ₹8,67,000.
- Data Analytics has the highest average salary at ₹66,692.31.
- Sales has the highest average performance rating at 4.26.
- Data Analytics has the lowest departmental average performance rating at 3.20.
- The second-highest distinct salary is ₹87,000.
- Employee hiring peaked in 2019 with 20 new employees.
- Three employees do not have a department assignment.

Detailed insights are available in `business_insights.md`.

## Project Files

- `database_setup.sql` — creates the database and tables
- `employee_dataset.sql` — inserts the synthetic dataset
- `analysis_queries.sql` — contains 30 verified SQL analyses
- `business_questions.md` — contains the business questions
- `business_insights.md` — contains the final insights
- `README.md` — project documentation

## How to Run the Project

1. Open MySQL Workbench.
2. Run `database_setup.sql`.
3. Run `employee_dataset.sql`.
4. Open and execute `analysis_queries.sql`.
5. Review the query results and business insights.

## Author

**Shubham Gupta**

Aspiring Data Analyst  
Microsoft Excel | SQL | MySQL | Data Analysis

[LinkedIn Profile](https://www.linkedin.com/in/shubham-gupta-b58725423/)