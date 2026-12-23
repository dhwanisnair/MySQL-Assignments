CREATE DATABASE employee;
USE employee;
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);
SHOW TABLES;
CREATE TABLE Location (
    location_id INT,
    location_name VARCHAR(100)
);
SHOW TABLES;
CREATE TABLE Employees (
    employee_id INT,
    employee_name VARCHAR(100),
    age INT,
    gender CHAR(1),
    designation VARCHAR(50),
    hire_date DATE,
    department_id INT,
    location_id INT
);
SHOW TABLES;
ALTER TABLE Employees
ADD email VARCHAR(100);
DESCRIBE Employees;

ALTER TABLE Employees
MODIFY designation VARCHAR(100);
DESCRIBE Employees;


ALTER TABLE Employees
DROP COLUMN age;
DESCRIBE Employees;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;
DESCRIBE Employees;

RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;
SHOW TABLES;


TRUNCATE TABLE Employees;
SELECT * FROM Employees;

DROP TABLE Employees;
SHOW TABLES;

DROP DATABASE employee;

CREATE DATABASE employee;

USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
DESCRIBE Departments;

CREATE TABLE Location (
    location_id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(30) NOT NULL UNIQUE
);
DESCRIBE Location;

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M', 'F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
    REFERENCES Departments(department_id),

    FOREIGN KEY (location_id)
    REFERENCES Location(location_id)
);
DESCRIBE Employees;
SHOW CREATE TABLE Employees;
SHOW CREATE TABLE Departments;
SHOW CREATE TABLE Location;