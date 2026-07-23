-- Add verified analysis queries here.

/*  Question 1

Display all three tables and verify that data was imported correctly.  */ 

SHOW DATABASES;

USE employee_analysis_db;

SELECT * FROM departments;

SELECT * FROM employees;

SELECT * FROM performance_reviews;

/* Question 2 
 Find the total number of rows in each table.  */ 

SELECT COUNT(*) AS departments_count
FROM departments;

SELECT COUNT(*) AS employees_count
FROM employees;

SELECT COUNT(*) AS performance_reviews_count
FROM performance_reviews;

/* Question 3:

Display the structure of all three tables. */ 

DESCRIBE departments;

DESCRIBE employees;

DESCRIBE performance_reviews;

/* Question 4:

Count NULL values in important employee columns: email, dept_id and salary.   */ 

SELECT COUNT(*) - COUNT(email)AS Missing_emails,
	   COUNT(*) - COUNT(dept_id)AS Missing_departments,
       COUNT(*) - COUNT(salary) AS Missing_salaries
FROM employees;

            /*         OR            */ 
                     
SELECT
SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS missing_emails,
SUM(CASE WHEN dept_id IS NULL THEN 1 ELSE 0 END) AS missing_departments,
SUM(CASE WHEN salary IS NULL THEN 1 ELSE 0 END) AS missing_salaries
FROM employees;

/*  Question 5

Find how many employees do not have a performance review. */ 

SELECT COUNT(e.emp_name) AS no_performance_review
FROM employees e
LEFT JOIN performance_reviews p
ON e.emp_id = p.emp_id 
WHERE p.emp_id IS NULL;


/*   DATA VERIFICATION COMPLETE   */ 

/* Question 6

Find the total number of employees by employment status. */ 


SELECT employment_status,
COUNT(*) AS Total_employees
FROM employees
GROUP BY employment_status;

/* Question 7

Display all unique job titles. */ 

SELECT * FROM employees;

SELECT DISTINCT job_title 
FROM employees
ORDER BY job_title ASC;

/* Question 8

Find the highest, lowest and average employee salary. */

SELECT MAX(salary) AS highest_salary,
	   MIN(salary) AS lowest_salary,
       ROUND(AVG(salary),2) AS average_salary
FROM employees;


/* Question 9

Display the five most recently joined employees. */ 

SELECT emp_id,
	   emp_name,
       job_title,
       joining_date
FROM employees
ORDER BY joining_date DESC
LIMIT 5;

/*  Question 10

Find employees whose salary is between 50,000 and 70,000. */ 

SELECT emp_id,
	   emp_name,
	   job_title,
	   salary
FROM employees
WHERE salary BETWEEN 50000 AND 70000
ORDER BY salary DESC, emp_name ASC;

/*    Basic employee analysis     */
 
/* Question 11
Count employees in each department, including employees without a department. */ 

SELECT
    COALESCE(d.dept_name, 'Unassigned') AS department_name,
    COUNT(e.emp_id) AS employee_count
FROM employees e
LEFT JOIN departments d
    ON e.dept_id = d.dept_id
GROUP BY COALESCE(d.dept_name, 'Unassigned')
ORDER BY employee_count DESC, department_name ASC;


/* Question 12

Calculate department-wise average salary.  */ 

SELECT COALESCE(d.dept_name, 'Unassigned') AS Dept_name,
       ROUND(AVG(e.salary),2) AS dept_avg
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id  
GROUP BY COALESCE(d.dept_name, 'Unassigned')
ORDER BY  AVG(e.salary) DESC;

/*  Question 13

Calculate the total salary expense of every department. */ 

SELECT COALESCE(d.dept_name,'Unassigned') AS Dept_name,
       ROUND(SUM(e.salary),2) AS Total_salary_expense 
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
GROUP BY COALESCE(d.dept_name,'Unassigned')
ORDER BY SUM(e.salary) DESC;


/* Question 14

Find departments whose average salary is greater than 55,000. */

SELECT COALESCE(d.dept_name,'Unassigned') AS Dept_name,
       ROUND(AVG(e.salary),2) AS AVG_Salary
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
GROUP BY COALESCE(d.dept_name,'Unassigned')
HAVING AVG(e.salary) > 55000
ORDER BY AVG(e.salary) DESC;

/* Question 15
Find the department with the highest average salary. */ 

SELECT COALESCE(d.dept_name,'Unassigned') AS Department_name,
       ROUND(AVG(e.salary),2) AS AVG_salary
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
GROUP BY COALESCE(d.dept_name,'Unassigned')
ORDER BY AVG(e.salary) DESC
LIMIT 1;

/*   Department Analysis complete  */ 

/* Question 16

Display employee name, job title, department name and department location. */ 

SELECT e.emp_name,
       e.job_title,
	   COALESCE(d.dept_name,'Unassigned') AS department_name,
       COALESCE(d.location,'Location Not Available') AS department_location
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_name ASC;


/*  Question 17
Display employee name along with department manager name. */ 

SELECT e.emp_name,
	   COALESCE(d.dept_name,'Unassigned') AS Department_name,
       COALESCE(d.manager_name,'Manager Not Assigned') AS Manager_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
ORDER BY COALESCE(d.dept_name,'Unassigned') ASC, e.emp_name ASC;

/*  Question 18

Display employee name, department and performance rating.*/ 

SELECT e.emp_name,
       COALESCE(d.dept_name,'Unassigned') AS Department_name,
       COALESCE(
             CAST(p.performance_rating AS CHAR),'Not Reviewed') AS performance_rating
FROM employees e
LEFT JOIN departments d 
ON e.dept_id = d.dept_id 
LEFT JOIN performance_reviews p
ON e.emp_id = p.emp_id 
ORDER BY p.performance_rating IS NULL ASC,
		 p.performance_rating DESC, 
         e.emp_name ASC;

/*  Logic:

p.performance_rating IS NULL ASC → available ratings pehle, missing ratings last
p.performance_rating DESC → highest numeric rating pehle
emp_name ASC → same rating par alphabetical order
CAST(... AS CHAR) → numeric rating aur Not Reviewed ko safely same display column mein rakhta hai */ 



/*  Question 19

Display employee name, department and performance rating.  */ 

SELECT e.emp_id AS EMP_ID,
       e.emp_name AS EMP_NAME,
       e.job_title AS JOB_TITLE,
       COALESCE(d.dept_name,'Unassigned') AS DEPARTMENT_NAME
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
LEFT JOIN performance_reviews p
ON e.emp_id = p.emp_id 
WHERE p.review_id IS NULL
ORDER BY e.emp_name ASC;

/* Question 20

Calculate department-wise average performance rating.  */ 

SELECT COALESCE(d.dept_name,'Unassigned') AS Dept_name,
       ROUND(AVG(p.performance_rating),2) AS Average_performance_rating
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
LEFT JOIN performance_reviews p
ON e.emp_id = p.emp_id
GROUP BY  Dept_name
ORDER BY Average_performance_rating DESC;

/*   JOIN ANALYSIS COMPLETE   */ 

/*  Question 21

Find employees earning more than the company-wide average salary.  */ 

SELECT emp_id,
	   emp_name,
       job_title,
       salary
FROM employees
WHERE salary >
              (
              SELECT AVG(salary)
              FROM employees
              ) ORDER BY salary DESC;

/* Question 22

22. Find employees earning more than their own department's average salary.  */   

SELECT e.emp_id AS emp_id, 
       e.emp_name AS emp_name,
       d.dept_name AS dept_name,
       e.salary AS salary
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.salary > 
                (
                SELECT AVG(e1.salary)
                FROM employees e1
                WHERE e1.dept_id = e.dept_id 
                ) ORDER BY e.salary DESC;


/*  Question 23

 Find the second-highest distinct salary. 

-- Question 23: Find the second-highest distinct salary  */ 

SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);   
                
/*  Ab Question 24:

Find the highest-paid employee in each department.  */ 

SELECT e.emp_id AS emp_id,
       e.emp_name AS emp_name,
       d.dept_name AS Department_name,
       e.salary AS Salary
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id 
WHERE e.salary = 
                (
                SELECT MAX(e1.salary)
                FROM employees e1
                WHERE e1.dept_id = e.dept_id
                )
ORDER BY d.dept_name ASC , e.emp_name ASC;
                
/*  Question 25

Find employees whose performance rating is below the overall average rating. */

SELECT e.emp_id AS emp_id,
       e.emp_name AS emp_name,
       p.performance_rating AS performance_rating
FROM employees e
INNER JOIN performance_reviews p
ON e.emp_id = p.emp_id 
WHERE p.performance_rating < 
                            (
                            SELECT 	AVG(p1.performance_rating)
                            FROM performance_reviews p1
                            )
ORDER BY p.performance_rating ASC, e.emp_name ASC;

/*   Subqueries and advanced analysis COMPLETE    */ 

/* Question 26

Display employee names in uppercase with their name length. */ 

SELECT emp_id,
	   UPPER(emp_name) AS employee_name_uppercase,
       LENGTH(emp_name) AS name_length
FROM employees 
ORDER BY name_length DESC, employee_name_uppercase ASC;


/*  Question 27

Extract the joining year and count employees who joined in each year.   */ 

SELECT YEAR(joining_date) AS joining_year,
       Count(emp_name) AS employee_count
FROM employees
GROUP BY joining_year
ORDER BY joining_year DESC;

/*  Question 28

28. Calculate completed years of service for active employees.  */ 

SELECT emp_id,
       emp_name,
       joining_date,
       TIMESTAMPDIFF(YEAR, joining_date, CURRENT_DATE) AS completed_years_of_service
FROM employees
WHERE employment_status = 'Active'
ORDER BY completed_years_of_service DESC, joining_date ASC;

/*  Question 29

Replace missing email values with `Email Not Available` in the query output. */ 

SELECT emp_id,
       emp_name,
       COALESCE(email,'Email Not Available') AS email_status
FROM employees
ORDER BY email IS NULL DESC, emp_name ASC;

/*  Question 30 — Final Combined Analysis

Create a final analysis showing employee, department, salary, performance rating and employment status, while handling missing values clearly.  */ 

SELECT e.emp_id AS Emp_id,
       e.emp_name AS Emp_name,
       COALESCE(d.dept_name,'Unassigned') AS Dept_name,
       COALESCE(CAST(e.salary AS CHAR),'Salary Not Available') AS Salary,
	   COALESCE(CAST(p.performance_rating AS CHAR),'Not Reviewed') AS performance_status,
       e.employment_status AS employment_status
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id 
LEFT JOIN performance_reviews p
ON e.emp_id = p.emp_id 
ORDER BY Dept_name ASC, Emp_name ASC; 

/*  Logic:

CAST(number AS CHAR) numeric value ko text mein बदलता है.
Uske baad COALESCE() numeric-text aur replacement-label ko safely ek column mein दिखाता है.
LEFT JOIN ki वजह से सभी 100 employees output mein आते हैं.                */  