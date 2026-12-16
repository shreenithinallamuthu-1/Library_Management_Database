-- ============================================================
-- Basic queries: SELECT, WHERE, ORDER BY, LIKE, UPDATE, DELETE
-- ============================================================
USE library_db;

-- Q1. Show all books
SELECT * FROM Book;

-- Q2. Titles and copies available, sorted by title
SELECT title, available_copies FROM Book ORDER BY title;

-- Q3. Books published after 2015
SELECT title, publish_year FROM Book WHERE publish_year > 2015;

-- Q4. Search books whose title contains the word 'C'
SELECT title FROM Book WHERE title LIKE '%C%';

-- Q5. All faculty members
SELECT name, email FROM Member WHERE member_type = 'Faculty';

-- Q6. Total number of books and members
SELECT COUNT(*) AS total_book_titles FROM Book;
SELECT COUNT(*) AS total_members FROM Member;

-- Q7. Books that have no copies available right now
SELECT title FROM Book WHERE available_copies = 0;

-- Q8. Add a new member
INSERT INTO Member (name, email, phone, member_type, join_date)
VALUES ('Nisha Rao', 'nisha@college.edu', '9876500009', 'Student', '2026-12-06');

-- Q9. Update a member's phone number
UPDATE Member SET phone = '9999900009' WHERE name = 'Nisha Rao';

-- Q10. Delete that member
DELETE FROM Member WHERE name = 'Nisha Rao';

-- ------------------------------------------------------------
-- Issuing a book (manual version, no triggers needed)
-- Step 1: record the issue.  Step 2: reduce available copies.
-- ------------------------------------------------------------
INSERT INTO Issue (book_id, member_id, staff_id, issue_date, due_date)
VALUES (2, 8, 1, CURRENT_DATE, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY));

UPDATE Book SET available_copies = available_copies - 1 WHERE book_id = 2;

-- ------------------------------------------------------------
-- Returning that book
-- Step 1: set the return date.  Step 2: increase available copies.
-- ------------------------------------------------------------
UPDATE Issue SET return_date = CURRENT_DATE
WHERE book_id = 2 AND member_id = 8 AND return_date IS NULL;

UPDATE Book SET available_copies = available_copies + 1 WHERE book_id = 2;
