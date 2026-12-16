-- ============================================================
-- Views: saved queries that behave like tables
-- ============================================================
USE library_db;

CREATE OR REPLACE VIEW current_issues AS
SELECT i.issue_id, m.name AS member, b.title, i.issue_date, i.due_date
FROM Issue i
JOIN Member m ON i.member_id = m.member_id
JOIN Book b   ON i.book_id   = b.book_id
WHERE i.return_date IS NULL;

CREATE OR REPLACE VIEW overdue_books AS
SELECT member, title, due_date, DATEDIFF(CURRENT_DATE, due_date) AS days_overdue
FROM current_issues
WHERE due_date < CURRENT_DATE;

CREATE OR REPLACE VIEW book_details AS
SELECT b.book_id, b.title, c.category_name, p.publisher_name,
       b.publish_year, b.available_copies
FROM Book b
JOIN Category c  ON b.category_id  = c.category_id
JOIN Publisher p ON b.publisher_id = p.publisher_id;

-- Using the views:
SELECT * FROM current_issues;
SELECT * FROM overdue_books;
SELECT * FROM book_details;
