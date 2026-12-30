-- HR & Payroll reporting queries (Level 4)
USE hr_payroll_db;

-- 1. Monthly payroll summary
SELECT pay_month, COUNT(*) AS employees_paid,
       SUM(basic_salary) AS total_basic, SUM(allowances) AS total_allowances,
       SUM(deductions) AS total_deductions, SUM(net_salary) AS total_net_payroll
FROM payroll GROUP BY pay_month ORDER BY pay_month;

-- 2. Salary cost by department (June 2025)
SELECT d.department_name, COUNT(e.employee_id) AS headcount,
       SUM(p.net_salary) AS department_payroll,
       ROUND(AVG(p.net_salary),0) AS avg_net_salary
FROM payroll p
JOIN employees e ON e.employee_id = p.employee_id
JOIN departments d ON d.department_id = e.department_id
WHERE p.pay_month = '2025-06'
GROUP BY d.department_name ORDER BY department_payroll DESC;

-- 3. Absent / late employees on a day
SELECT a.work_date, e.full_name, d.department_name, a.status
FROM attendance a
JOIN employees e ON e.employee_id = a.employee_id
JOIN departments d ON d.department_id = e.department_id
WHERE a.status IN ('Absent','Late') ORDER BY a.work_date, e.full_name;

-- 4. Attendance summary per employee
SELECT e.full_name,
       SUM(a.status='Present') AS present_days,
       SUM(a.status='Absent')  AS absent_days,
       SUM(a.status='Late')    AS late_days,
       SUM(a.status='Leave')   AS leave_days
FROM employees e LEFT JOIN attendance a ON a.employee_id = e.employee_id
GROUP BY e.employee_id, e.full_name ORDER BY absent_days DESC, e.full_name;

-- 5. Top 5 earners
SELECT e.full_name, e.job_title, d.department_name, p.net_salary
FROM payroll p
JOIN employees e ON e.employee_id = p.employee_id
JOIN departments d ON d.department_id = e.department_id
WHERE p.pay_month = '2025-06'
ORDER BY p.net_salary DESC LIMIT 5;

-- 6. Employees earning above company average
SELECT full_name, job_title, basic_salary
FROM employees
WHERE basic_salary > (SELECT AVG(basic_salary) FROM employees)
ORDER BY basic_salary DESC;

-- 7. Reusable view: salary by department
CREATE OR REPLACE VIEW v_department_salary AS
SELECT d.department_name, COUNT(e.employee_id) AS headcount,
       SUM(e.basic_salary) AS total_basic_salary,
       ROUND(AVG(e.basic_salary),0) AS avg_basic_salary,
       MIN(e.basic_salary) AS min_salary, MAX(e.basic_salary) AS max_salary
FROM departments d LEFT JOIN employees e ON e.department_id = d.department_id
GROUP BY d.department_name;

SELECT * FROM v_department_salary ORDER BY total_basic_salary DESC;
