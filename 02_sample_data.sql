-- ============================================================
-- Sample data (DML - INSERT)
-- Run after 01_schema.sql
-- ============================================================
USE library_db;

INSERT INTO Category (category_name) VALUES
('Computer Science'), ('Mathematics'), ('Physics'), ('Fiction'), ('History');

INSERT INTO Publisher (publisher_name, city) VALUES
('McGraw Hill', 'New York'),
('Pearson', 'London'),
('Oxford University Press', 'Oxford'),
('PHI Learning', 'New Delhi'),
('Penguin Books', 'London');

INSERT INTO Author (author_name) VALUES
('Abraham Silberschatz'),   -- 1
('Henry Korth'),            -- 2
('S. Sudarshan'),           -- 3
('Dennis Ritchie'),         -- 4
('Brian Kernighan'),        -- 5
('Stuart Russell'),         -- 6
('Peter Norvig'),           -- 7
('Erwin Kreyszig'),         -- 8
('H.C. Verma'),             -- 9
('George Orwell'),          -- 10
('Yuval Noah Harari'),      -- 11
('A.P.J. Abdul Kalam'),     -- 12
('Yashavant Kanetkar');     -- 13

-- available_copies already accounts for books currently issued (see Issue table)
INSERT INTO Book (isbn, title, category_id, publisher_id, publish_year, total_copies, available_copies) VALUES
('978-0-07-802215-9', 'Database System Concepts',              1, 1, 2019, 5, 3),
('978-0-13-110362-7', 'The C Programming Language',            1, 4, 1988, 4, 4),
('978-0-13-461099-3', 'Artificial Intelligence: A Modern Approach', 1, 2, 2020, 3, 2),
('978-0-47-045836-5', 'Advanced Engineering Mathematics',      2, 2, 2011, 4, 4),
('978-8-12-390187-6', 'Concepts of Physics',                   3, 4, 2018, 3, 2),
('978-0-14-103614-4', '1984',                                  4, 5, 1949, 2, 2),
('978-0-06-231609-7', 'Sapiens',                               5, 5, 2014, 3, 2),
('978-8-17-371146-6', 'Wings of Fire',                         5, 4, 1999, 2, 2),
('978-8-18-333163-3', 'Let Us C',                              1, 4, 2016, 5, 4),
('978-0-14-118776-1', 'Animal Farm',                           4, 5, 1945, 3, 3);

INSERT INTO Book_Author (book_id, author_id) VALUES
(1,1), (1,2), (1,3),
(2,4), (2,5),
(3,6), (3,7),
(4,8),
(5,9),
(6,10),
(7,11),
(8,12),
(9,13),
(10,10);

INSERT INTO Member (name, email, phone, member_type, join_date) VALUES
('Aarav Kumar',        'aarav@college.edu',  '9876500001', 'Student', '2025-07-15'),
('Priya Sharma',       'priya@college.edu',  '9876500002', 'Student', '2025-07-15'),
('Rahul Verma',        'rahul@college.edu',  '9876500003', 'Student', '2025-08-01'),
('Sneha Iyer',         'sneha@college.edu',  '9876500004', 'Student', '2025-08-01'),
('Karthik Raj',        'karthik@college.edu','9876500005', 'Student', '2026-01-10'),
('Dr. Meena Krishnan', 'meena@college.edu',  '9876500006', 'Faculty', '2024-06-01'),
('Divya Lakshmi',      'divya@college.edu',  '9876500007', 'Student', '2026-01-10'),
('Arjun Nair',         'arjun@college.edu',  '9876500008', 'Student', '2026-02-05');

INSERT INTO Staff (name, role) VALUES
('Ramesh Babu',  'Head Librarian'),
('Lakshmi Devi', 'Assistant Librarian');

-- Issues 1-6 are returned; 7-12 are still with the members.
INSERT INTO Issue (book_id, member_id, staff_id, issue_date, due_date, return_date) VALUES
(1, 1, 1, '2026-10-01', '2026-10-15', '2026-10-14'),
(2, 2, 1, '2026-10-05', '2026-10-19', '2026-10-25'),   -- 6 days late
(3, 3, 2, '2026-10-10', '2026-10-24', '2026-10-24'),
(1, 4, 2, '2026-10-20', '2026-11-03', '2026-11-10'),   -- 7 days late
(6, 1, 1, '2026-11-01', '2026-11-15', '2026-11-12'),
(9, 5, 1, '2026-11-05', '2026-11-19', '2026-11-18'),
(1, 2, 2, '2026-11-10', '2026-11-24', NULL),
(3, 6, 1, '2026-11-20', '2026-12-04', NULL),
(5, 7, 2, '2026-11-25', '2026-12-09', NULL),
(9, 3, 1, '2026-11-28', '2026-12-12', NULL),
(7, 4, 2, '2026-12-01', '2026-12-15', NULL),
(1, 1, 1, '2026-12-03', '2026-12-17', NULL);

-- Fine = Rs. 2 per late day
INSERT INTO Fine (issue_id, amount, paid) VALUES
(2, 12.00, TRUE),
(4, 14.00, FALSE);
