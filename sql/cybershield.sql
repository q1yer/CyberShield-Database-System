-- CyberShield: Cybersecurity Firm Management System

CREATE DATABASE IF NOT EXISTS cybershield
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE cybershield;

-- Drop tables in dependency order so the script can be rerun.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS Security_Reports;
DROP TABLE IF EXISTS Assignments;
DROP TABLE IF EXISTS Contracts;
DROP TABLE IF EXISTS Devices;
DROP TABLE IF EXISTS Vulnerabilities;
DROP TABLE IF EXISTS Tools;
DROP TABLE IF EXISTS Projects;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Clients;
DROP TABLE IF EXISTS Departments;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Departments
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(50) NOT NULL
);

-- 2. Employees
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    dept_id INT NOT NULL,
    CONSTRAINT fk_employees_department
      FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

-- 3. Clients
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- 4. Projects
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    client_id INT NOT NULL,
    CONSTRAINT fk_projects_client
      FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

-- 5. Tools
CREATE TABLE Tools (
    tool_id INT PRIMARY KEY,
    tool_name VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL
);

-- 6. Vulnerabilities
CREATE TABLE Vulnerabilities (
    vuln_id INT PRIMARY KEY,
    cve_id VARCHAR(30) NOT NULL,
    risk_level VARCHAR(20) NOT NULL
);

-- 7. Assignments (many-to-many relationship between Employees and Projects)
CREATE TABLE Assignments (
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    PRIMARY KEY (emp_id, project_id),
    CONSTRAINT fk_assignments_employee
      FOREIGN KEY (emp_id) REFERENCES Employees(emp_id),
    CONSTRAINT fk_assignments_project
      FOREIGN KEY (project_id) REFERENCES Projects(project_id)
);

-- 8. Devices
CREATE TABLE Devices (
    device_id INT PRIMARY KEY,
    device_name VARCHAR(50) NOT NULL,
    client_id INT NOT NULL,
    CONSTRAINT fk_devices_client
      FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

-- 9. Contracts
CREATE TABLE Contracts (
    contract_id INT PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    client_id INT NOT NULL,
    CONSTRAINT fk_contracts_client
      FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

-- 10. Security_Reports
CREATE TABLE Security_Reports (
    report_id INT PRIMARY KEY,
    project_id INT NOT NULL,
    vuln_id INT NOT NULL,
    CONSTRAINT fk_reports_project
      FOREIGN KEY (project_id) REFERENCES Projects(project_id),
    CONSTRAINT fk_reports_vulnerability
      FOREIGN KEY (vuln_id) REFERENCES Vulnerabilities(vuln_id)
);

-- Sample records
INSERT INTO Departments (dept_id, dept_name, location) VALUES
(1, 'Testing', 'Riyadh'),
(2, 'Design', 'Jeddah'),
(3, 'Admin', 'Riyadh');

INSERT INTO Employees (emp_id, name, job_title, salary, dept_id) VALUES
(10, 'Ahmed', 'Analyst', 12000, 1),
(20, 'Saud', 'Manager', 15000, 3),
(30, 'Mona', 'Tester', 11000, 1);

INSERT INTO Clients (client_id, company_name, city) VALUES
(100, 'Aramco', 'Dhahran'),
(200, 'STC', 'Riyadh'),
(300, 'Neom', 'Tabuk');

INSERT INTO Projects (project_id, project_name, client_id) VALUES
(1, 'Audit1', 100),
(2, 'WebSec', 200);

INSERT INTO Tools (tool_id, tool_name, price) VALUES
(1, 'Nmap', 0),
(2, 'Nessus', 4000),
(3, 'Burp', 500);

INSERT INTO Vulnerabilities (vuln_id, cve_id, risk_level) VALUES
(1, 'CVE-1', 'High'),
(2, 'CVE-2:XSS', 'Medium'),
(3, 'CVE-3', 'Low');

INSERT INTO Assignments (emp_id, project_id) VALUES
(10, 1),
(30, 1),
(20, 2);

INSERT INTO Devices (device_id, device_name, client_id) VALUES
(1, 'Router', 100),
(2, 'Laptop', 200),
(3, 'Server', 300);

-- Contract amounts below are taken from the query result screenshot (page 7).
INSERT INTO Contracts (contract_id, amount, client_id) VALUES
(1, 50000, 100),
(2, 20000, 200),
(3, 90000, 300);

-- listed Projects data contains only project IDs 1 and 2. To keep the
-- reconstructed foreign key valid without inventing a third project,
-- the third report is linked to existing project 2.
INSERT INTO Security_Reports (report_id, project_id, vuln_id) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 2, 3);

-- =========================================================
-- Query Design: queries shown in the submitted report
-- =========================================================

-- 1. Display clients and their contract amounts (LEFT JOIN).
SELECT Clients.company_name, Contracts.amount
FROM Clients
LEFT JOIN Contracts
  ON Clients.client_id = Contracts.client_id;

-- 2. Find high-risk vulnerabilities.
SELECT *
FROM Vulnerabilities
WHERE risk_level LIKE 'High%';

-- 3. List employees in departments located in Riyadh (subquery).
SELECT name, job_title
FROM Employees
WHERE dept_id IN (
    SELECT dept_id
    FROM Departments
    WHERE location = 'Riyadh'
);

-- 4. Count employees.
SELECT COUNT(*) AS Total_Employees
FROM Employees;

-- 5. List employees belonging to the Testing department (subquery).
SELECT name
FROM Employees
WHERE dept_id = (
    SELECT dept_id
    FROM Departments
    WHERE dept_name = 'Testing'
);

-- 6. Show employees, projects, and client names using joins.
SELECT Employees.name, Projects.project_name, Clients.company_name
FROM Employees
JOIN Assignments
  ON Employees.emp_id = Assignments.emp_id
JOIN Projects
  ON Assignments.project_id = Projects.project_id
JOIN Clients
  ON Projects.client_id = Clients.client_id;

-- 7. Combine client company names and department names (UNION ALL).
SELECT company_name
FROM Clients
UNION ALL
SELECT dept_name
FROM Departments;

-- 8. Find projects for selected clients.
SELECT *
FROM Projects
WHERE client_id IN (100, 200)
  AND project_id > 0;

-- 9. List distinct client cities in descending order.
SELECT DISTINCT city AS Available_Cities
FROM Clients
ORDER BY city DESC;

-- 10. Calculate average salary per department, keeping averages above 10000.
SELECT dept_id, AVG(salary)
FROM Employees
GROUP BY dept_id
HAVING AVG(salary) > 10000;
