-- ============================================================
-- Report queries: GROUP BY, COUNT, SUM, HAVING, subqueries
-- ============================================================
USE library_db;

-- Q1. Number of books in each category
SELECT c.category_name, COUNT(b.book_id) AS number_of_books
FROM Category c
LEFT JOIN Book b ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;

-- Q2. Top 5 most borrowed books
SELECT b.title, COUNT(*) AS times_issued
FROM Issue i
JOIN Book b ON i.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY times_issued DESC
LIMIT 5;

-- Q3. How many books each member has borrowed so far
SELECT m.name, COUNT(i.issue_id) AS books_borrowed
FROM Member m
LEFT JOIN Issue i ON m.member_id = i.member_id
GROUP BY m.member_id, m.name
ORDER BY books_borrowed DESC;

-- Q4. Members who never borrowed a book
SELECT name FROM Member
WHERE member_id NOT IN (SELECT member_id FROM Issue);

-- Q5. Books that were never issued
SELECT title FROM Book
WHERE book_id NOT IN (SELECT book_id FROM Issue);

-- Q6. Total unpaid fine per member
SELECT m.name, SUM(f.amount) AS total_unpaid
FROM Fine f
JOIN Issue i  ON f.issue_id  = i.issue_id
JOIN Member m ON i.member_id = m.member_id
WHERE f.paid = FALSE
GROUP BY m.member_id, m.name;

-- Q7. Members currently holding 2 or more books
SELECT m.name, COUNT(*) AS books_in_hand
FROM Issue i
JOIN Member m ON i.member_id = m.member_id
WHERE i.return_date IS NULL
GROUP BY m.member_id, m.name
HAVING COUNT(*) >= 2;

-- Q8. Books with low stock (2 or fewer copies available)
SELECT title, available_copies, total_copies
FROM Book
WHERE available_copies <= 2
ORDER BY available_copies;

-- Q9. Number of books issued per month
SELECT DATE_FORMAT(issue_date, '%Y-%m') AS month, COUNT(*) AS books_issued
FROM Issue
GROUP BY DATE_FORMAT(issue_date, '%Y-%m')
ORDER BY month;

-- Q10. Most popular category (by number of issues)
SELECT c.category_name, COUNT(*) AS total_issues
FROM Issue i
JOIN Book b     ON i.book_id = b.book_id
JOIN Category c ON b.category_id = c.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_issues DESC
LIMIT 1;
