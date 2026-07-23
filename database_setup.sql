-- Employee Data Analysis Using MySQL
-- Database and table setup

DROP DATABASE IF EXISTS employee_analysis_db;
CREATE DATABASE employee_analysis_db;
USE employee_analysis_db;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100) NOT NULL,
    manager_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    gender VARCHAR(20),
    email VARCHAR(150),
    dept_id INT,
    job_title VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2),
    joining_date DATE NOT NULL,
    employment_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    emp_id INT NOT NULL,
    review_date DATE NOT NULL,
    performance_rating DECIMAL(3,1),
    attendance_percentage DECIMAL(5,2),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
