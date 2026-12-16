-- ============================================================
-- Library Management System - Schema (DDL)
-- Database: MySQL 8.x
-- Run this file first.
-- ============================================================

DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db;
USE library_db;

-- 1. Category of books (CS, Maths, Fiction ...)
CREATE TABLE Category (
    category_id   INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE
);

-- 2. Publisher
CREATE TABLE Publisher (
    publisher_id   INT PRIMARY KEY AUTO_INCREMENT,
    publisher_name VARCHAR(100) NOT NULL,
    city           VARCHAR(50)
);

-- 3. Author
CREATE TABLE Author (
    author_id   INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);

-- 4. Book
CREATE TABLE Book (
    book_id          INT PRIMARY KEY AUTO_INCREMENT,
    isbn             VARCHAR(20) NOT NULL UNIQUE,
    title            VARCHAR(150) NOT NULL,
    category_id      INT,
    publisher_id     INT,
    publish_year     INT,
    total_copies     INT NOT NULL CHECK (total_copies >= 0),
    available_copies INT NOT NULL CHECK (available_copies >= 0),
    FOREIGN KEY (category_id)  REFERENCES Category(category_id),
    FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id)
);

-- 5. Book_Author (a book can have many authors, an author can write many books)
CREATE TABLE Book_Author (
    book_id   INT,
    author_id INT,
    PRIMARY KEY (book_id, author_id),
    FOREIGN KEY (book_id)   REFERENCES Book(book_id)     ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES Author(author_id) ON DELETE CASCADE
);

-- 6. Member
CREATE TABLE Member (
    member_id   INT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL,
    email       VARCHAR(100) UNIQUE,
    phone       VARCHAR(15),
    member_type VARCHAR(10) NOT NULL DEFAULT 'Student'
                CHECK (member_type IN ('Student', 'Faculty')),
    join_date   DATE NOT NULL
);

-- 7. Staff (librarians)
CREATE TABLE Staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(100) NOT NULL,
    role     VARCHAR(50)
);

-- 8. Issue (one row every time a book is borrowed)
CREATE TABLE Issue (
    issue_id    INT PRIMARY KEY AUTO_INCREMENT,
    book_id     INT NOT NULL,
    member_id   INT NOT NULL,
    staff_id    INT,
    issue_date  DATE NOT NULL,
    due_date    DATE NOT NULL,
    return_date DATE,                     -- NULL means not returned yet
    FOREIGN KEY (book_id)   REFERENCES Book(book_id),
    FOREIGN KEY (member_id) REFERENCES Member(member_id),
    FOREIGN KEY (staff_id)  REFERENCES Staff(staff_id)
);

-- 9. Fine (created when a book is returned late)
CREATE TABLE Fine (
    fine_id  INT PRIMARY KEY AUTO_INCREMENT,
    issue_id INT NOT NULL,
    amount   DECIMAL(8,2) NOT NULL,
    paid     BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (issue_id) REFERENCES Issue(issue_id)
);
