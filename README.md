# Library_Management_Database

##  Internship Details

| Field | Details |
|-------|---------|
| **Intern ID** | CIS434 |
| **Full Name** | Shreenithi Nallamuthu |
| **No. of Weeks** | 6 Weeks |
| **Project Name** | Library Management Database |
| **Project Scope** | The Library Management System aims to develop a MySQL-based database to manage books, authors, members, and library staff, while efficiently handling book issuing, returns, overdue tracking, fine calculations, and report generation. |

---

#  Library Management System 

A MySQL-based Library Management System designed to manage
library operations such as book management, member registration,
book issuing, returning, fine calculation, and library reports.

This project demonstrates relational database concepts and
SQL queries as part of a Database Management System (DBMS)
mini project.

##  Project Overview

The Library Management System is developed using MySQL.
It provides an organized way to store and manage library
information through a relational database.

The database maintains information about books, authors,
publishers, categories, library members, staff, book issues,
returns, and fines.

The main objective is to reduce manual record keeping and
make library data management more efficient.

##  Objectives

- Maintain book and author information.
- Organize books based on categories and publishers.
- Manage student and faculty membership details.
- Record book issuing and returning transactions.
- Track overdue books.
- Calculate fines for late returns.
- Generate useful library reports.
- Maintain data consistency using database constraints.

##  Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.x | Database management |
| SQL | Database queries |
| MySQL Workbench | Database development and execution |
| Git & GitHub | Version control and project hosting |
| Mermaid | ER diagram visualization |

##  Features

- Book management with ISBN and publication details.
- Multiple authors for a single book.
- Category-wise book organization.
- Publisher information management.
- Student and faculty member management.
- Librarian/staff management.
- Book issue and return tracking.
- Overdue book identification.
- Fine calculation at ₹2 per overdue day.
- Most borrowed books report.
- Unpaid fine reports.
- Current issue and overdue book views.
- Optional database triggers for automation.

##  Database Structure

The project consists of 9 relational tables.

| Table Name | Description |
|---|---|
| Category | Stores book categories |
| Publisher | Stores publisher details |
| Author | Stores author information |
| Book | Stores book details and copy counts |
| Book_Author | Connects books and authors |
| Member | Stores student and faculty details |
| Staff | Stores librarian information |
| Issue | Maintains book borrowing records |
| Fine | Stores fine amount and payment status |

##  Project Structure

```text
library-management-system/
│
├── README.md
│
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   ├── 03_basic_queries.sql
│   ├── 04_join_queries.sql
│   ├── 05_reports.sql
│   ├── 06_views.sql
│   └── 07_optional_triggers.sql
│
├── docs/
│   ├── ER_diagram.md
│   └── normalization.md
│
└── screenshots/
```

##  Database Relationships

The database uses the following relationships:

- Category → Book: One-to-Many
- Publisher → Book: One-to-Many
- Book → Author: Many-to-Many
- Member → Issue: One-to-Many
- Book → Issue: One-to-Many
- Staff → Issue: One-to-Many
- Issue → Fine: Optional One-to-One

The ER diagram is available in:

`docs/ER_diagram.md`

##  Installation and Setup

### Prerequisites

- MySQL Server 8.x
- MySQL Workbench (recommended)

### Step 1: Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/library-management-system.git
```

### Step 2: Navigate to the project directory

```bash
cd library-management-system
```

### Step 3: Create the database and tables

Execute:

```bash
mysql -u root -p < sql/01_schema.sql
```

### Step 4: Insert sample records

```bash
mysql -u root -p < sql/02_sample_data.sql
```

### Step 5: Execute SQL queries

Execute the following SQL files in MySQL Workbench:

1. `03_basic_queries.sql`
2. `04_join_queries.sql`
3. `05_reports.sql`
4. `06_views.sql`

Run the queries individually where necessary.

### Step 6: Optional triggers

Execute:

`07_optional_triggers.sql`

This file contains optional triggers for automatic book
availability updates and overdue fine generation.

**Note:** When using triggers, do not execute the manual
book availability UPDATE statements in
`03_basic_queries.sql` for the same transactions.

##  SQL Concepts Implemented

This project demonstrates the following SQL concepts:

### DDL (Data Definition Language)
- CREATE DATABASE
- CREATE TABLE
- DROP DATABASE

### DML (Data Manipulation Language)
- INSERT
- UPDATE
- DELETE

### DQL (Data Query Language)
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- LIKE

### Database Constraints
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- CHECK

### Advanced SQL
- INNER JOIN
- LEFT JOIN
- Aggregate Functions
- Subqueries
- Views
- Triggers
- Date Functions

##  Sample Reports

The database supports reports such as:

1. Total number of books.
2. Total registered members.
3. Books available for borrowing.
4. Currently issued books.
5. Overdue books and overdue days.
6. Top 5 most borrowed books.
7. Members who never borrowed books.
8. Total unpaid fines per member.
9. Most popular book category.
10. Monthly book issuing statistics.

##  Normalization

The database design follows normalization principles:

- First Normal Form (1NF)
- Second Normal Form (2NF)
- Third Normal Form (3NF)

Normalization helps reduce data redundancy and maintain
data consistency.

Detailed explanation:

`docs/normalization.md`

##  Future Enhancements

- Add a book reservation system.
- Add member login and authentication.
- Develop a web-based library management application.
- Generate automated library reports.
- Add book recommendations based on borrowing history.
