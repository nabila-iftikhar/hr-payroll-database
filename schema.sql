-- HR & Payroll Database (Level 4: Intermediate-Advanced)
-- MySQL 8 / XAMPP. Sample/practice data only.
CREATE DATABASE IF NOT EXISTS hr_payroll_db;
USE hr_payroll_db;

CREATE TABLE departments (
  department_id INT PRIMARY KEY AUTO_INCREMENT,
  department_name VARCHAR(60) NOT NULL UNIQUE,
  location VARCHAR(60) NOT NULL DEFAULT 'Lahore'
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(80) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  department_id INT NOT NULL,
  job_title VARCHAR(60) NOT NULL,
  hire_date DATE NOT NULL,
  basic_salary DECIMAL(12,2) NOT NULL CHECK (basic_salary > 0),
  status ENUM('Active','On Leave','Left') NOT NULL DEFAULT 'Active',
  CONSTRAINT fk_emp_dept FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

CREATE TABLE attendance (
  attendance_id INT PRIMARY KEY AUTO_INCREMENT,
  employee_id INT NOT NULL,
  work_date DATE NOT NULL,
  status ENUM('Present','Absent','Late','Leave') NOT NULL,
  CONSTRAINT fk_att_emp FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id),
  CONSTRAINT uq_att_day UNIQUE (employee_id, work_date)
);

CREATE TABLE payroll (
  payroll_id INT PRIMARY KEY AUTO_INCREMENT,
  employee_id INT NOT NULL,
  pay_month CHAR(7) NOT NULL,               -- format YYYY-MM
  basic_salary DECIMAL(12,2) NOT NULL CHECK (basic_salary > 0),
  allowances DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (allowances >= 0),
  deductions DECIMAL(12,2) NOT NULL DEFAULT 0 CHECK (deductions >= 0),
  net_salary DECIMAL(12,2) GENERATED ALWAYS AS
    (basic_salary + allowances - deductions) STORED,
  paid_on DATE NULL,
  CONSTRAINT fk_pay_emp FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id),
  CONSTRAINT uq_pay_month UNIQUE (employee_id, pay_month)
);

INSERT INTO departments (department_name, location) VALUES
('Information Technology','Lahore'), ('Human Resources','Lahore'),
('Finance','Lahore'), ('Sales','Karachi'), ('Operations','Lahore');

INSERT INTO employees (full_name,email,department_id,job_title,hire_date,basic_salary) VALUES
('Ali Raza','ali.raza@example.com',1,'Database Administrator','2023-02-01',140000),
('Fatima Noor','fatima.noor@example.com',1,'Data Analyst','2024-06-15',110000),
('Usman Tariq','usman.tariq@example.com',1,'IT Support Officer','2024-01-10',75000),
('Ayesha Khan','ayesha.khan@example.com',2,'HR Executive','2023-09-01',90000),
('Bilal Ahmed','bilal.ahmed@example.com',3,'Accountant','2022-11-20',105000),
('Hira Shahid','hira.shahid@example.com',3,'Finance Assistant','2025-03-03',65000),
('Omar Farooq','omar.farooq@example.com',4,'Sales Executive','2024-08-19',80000),
('Zainab Ali','zainab.ali@example.com',4,'Sales Manager','2021-05-17',160000),
('Hassan Javed','hassan.javed@example.com',5,'Operations Officer','2024-04-01',70000),
('Maryam Aslam','maryam.aslam@example.com',5,'Lab Instructor','2025-01-06',85000);

INSERT INTO attendance (employee_id, work_date, status) VALUES
(1,'2025-06-02','Present'),(2,'2025-06-02','Present'),(3,'2025-06-02','Late'),
(4,'2025-06-02','Present'),(5,'2025-06-02','Absent'),(6,'2025-06-02','Present'),
(7,'2025-06-02','Present'),(8,'2025-06-02','Present'),(9,'2025-06-02','Leave'),
(10,'2025-06-02','Present'),
(1,'2025-06-03','Present'),(2,'2025-06-03','Absent'),(3,'2025-06-03','Present'),
(5,'2025-06-03','Present'),(9,'2025-06-03','Present'),(10,'2025-06-03','Late');

INSERT INTO payroll (employee_id,pay_month,basic_salary,allowances,deductions,paid_on) VALUES
(1,'2025-06',140000,15000,5000,'2025-06-30'),(2,'2025-06',110000,10000,3000,'2025-06-30'),
(3,'2025-06',75000,5000,2000,'2025-06-30'),(4,'2025-06',90000,8000,2500,'2025-06-30'),
(5,'2025-06',105000,9000,4000,'2025-06-30'),(6,'2025-06',65000,4000,1000,'2025-06-30'),
(7,'2025-06',80000,12000,2000,'2025-06-30'),(8,'2025-06',160000,20000,8000,'2025-06-30'),
(9,'2025-06',70000,5000,1500,'2025-06-30'),(10,'2025-06',85000,6000,2000,'2025-06-30');
