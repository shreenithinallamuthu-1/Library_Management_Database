-- ============================================================
-- JOIN queries: combining data from more than one table
-- ============================================================
USE library_db;

-- Q1. Each book with its category and publisher
SELECT b.title, c.category_name, p.publisher_name
FROM Book b
JOIN Category  c ON b.category_id  = c.category_id
JOIN Publisher p ON b.publisher_id = p.publisher_id;

-- Q2. Each book with its author(s)
SELECT b.title, a.author_name
FROM Book b
JOIN Book_Author ba ON b.book_id   = ba.book_id
JOIN Author a       ON ba.author_id = a.author_id
ORDER BY b.title;

-- Q3. All books written by George Orwell
SELECT b.title
FROM Book b
JOIN Book_Author ba ON b.book_id = ba.book_id
JOIN Author a       ON ba.author_id = a.author_id
WHERE a.author_name = 'George Orwell';

-- Q4. Books currently issued (not yet returned) and who has them
SELECT m.name AS member, b.title, i.issue_date, i.due_date
FROM Issue i
JOIN Member m ON i.member_id = m.member_id
JOIN Book b   ON i.book_id   = b.book_id
WHERE i.return_date IS NULL;

-- Q5. Overdue books (not returned and due date has passed)
SELECT m.name AS member, b.title, i.due_date,
       DATEDIFF(CURRENT_DATE, i.due_date) AS days_overdue
FROM Issue i
JOIN Member m ON i.member_id = m.member_id
JOIN Book b   ON i.book_id   = b.book_id
WHERE i.return_date IS NULL AND i.due_date < CURRENT_DATE;

-- Q6. Borrowing history of one member (Aarav Kumar)
SELECT b.title, i.issue_date, i.return_date
FROM Issue i
JOIN Member m ON i.member_id = m.member_id
JOIN Book b   ON i.book_id   = b.book_id
WHERE m.name = 'Aarav Kumar'
ORDER BY i.issue_date;

-- Q7. Which librarian issued which book
SELECT s.name AS staff, b.title, i.issue_date
FROM Issue i
JOIN Staff s ON i.staff_id = s.staff_id
JOIN Book b  ON i.book_id  = b.book_id;

-- Q8. Members with fines and the amount
SELECT m.name, f.amount, f.paid
FROM Fine f
JOIN Issue i  ON f.issue_id  = i.issue_id
JOIN Member m ON i.member_id = m.member_id;
