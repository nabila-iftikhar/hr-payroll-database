# Enterprise HR & Payroll Automation System

An enterprise HR and payroll automation system in MySQL: departments,
employees, daily attendance and salary payments, with reporting queries a
manager or finance team actually asks for.

> Sample/practice data only — all names, emails and salaries are fictional.

## What it shows
- Relational design with foreign keys, UNIQUE and CHECK constraints
- Generated column for net salary (`basic + allowances − deductions`)
- Attendance tracking with one record per employee per day
- Reporting: monthly payroll summary, department salary cost, absent/late
  employees, attendance summary, top earners, above-average earners
- A reusable view (`v_department_salary`)

## Files
| File | Purpose |
|---|---|
| `schema.sql` | Creates `hr_payroll_db`, 4 tables and sample data |
| `queries.sql` | 7 reporting queries + department salary view |

## How to run
1. Start MySQL in XAMPP (or any MySQL 8 server).
2. Run `schema.sql`, then `queries.sql` in phpMyAdmin / MySQL Workbench.

## Tools
MySQL · SQL · XAMPP


## Files in this repository

- [`schema.sql`](https://github.com/nabila-iftikhar/hr-payroll-database/blob/main/schema.sql) — database schema + sample data
- [`queries.sql`](https://github.com/nabila-iftikhar/hr-payroll-database/blob/main/queries.sql) — payroll reporting queries
