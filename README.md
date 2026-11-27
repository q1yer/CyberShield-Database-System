# CyberShield – Cybersecurity Firm Management System

A database system for managing the operations of a cybersecurity consultancy firm.

## Project Overview

CyberShield organizes information about departments, employees, clients, projects, security tools, vulnerabilities, devices, contracts, assignments, and security reports.

## Database Tables

The database contains 10 tables:

1. `Departments`
2. `Employees`
3. `Clients`
4. `Projects`
5. `Tools`
6. `Vulnerabilities`
7. `Assignments`
8. `Devices`
9. `Contracts`
10. `Security_Reports`

## Normalization

- **1NF:** Atomic column values and unique records.
- **2NF:** Non-key attributes depend on the full primary key.
- **3NF:** No transitive dependencies; non-key attributes depend on the primary key.

## SQL Queries

The project includes queries using:

- Joins
- Subqueries
- Aggregation
- Filtering and sorting
- `UNION ALL`

## Requirements

- MySQL 8.0 or later
- MySQL Workbench (recommended)

## How to Run

1. Open MySQL Workbench.
2. Open `sql/cybershield.sql`.
3. Execute the script.
4. Select the `cybershield` database and inspect the tables and query results.

## Screenshots

### Tables
![Tables and sample data](screenshots/tables-and-sample-data.png)

### Query Execution
![Query execution 1](screenshots/query-execution-1.png)

![Query execution 2](screenshots/query-execution-2.png)

![Query execution 3](screenshots/query-execution-3.png)

![Query execution 4](screenshots/query-execution-4.png)

### Relational Schema
![Relational schema](screenshots/relational-schema.png)

### EER Diagram
![EER diagram](screenshots/eer-diagram.png)

## Repository Structure

```text
CyberShield-Database-System/
├── README.md
├── report/
│   └── CyberShield-Original-Project-Report.pdf
├── screenshots/
│   ├── tables-and-sample-data.png
│   ├── query-execution-1.png
│   ├── query-execution-2.png
│   ├── query-execution-3.png
│   ├── query-execution-4.png
│   ├── relational-schema.png
│   └── eer-diagram.png
└── sql/
    └── cybershield.sql
```

## My Role
- Designed and implemented the database structure.
- Created tables and relationships.
- Developed and tested SQL queries using MySQL Workbench.

## SQL Implementation Note
The SQL script is a reconstructed implementation based on the original project report, as the original SQL source file was lost. The reconstructed script was tested using MySQL Workbench.

## Author

**Khaled Abdulwkil Alsulmi**
