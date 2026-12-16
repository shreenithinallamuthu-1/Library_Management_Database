-- ============================================================
-- OPTIONAL (advanced): triggers that automate book counts and fines
-- Only add this once the rest of the project works.
-- If you use these triggers, do NOT also run the manual
-- "UPDATE Book SET available_copies ..." lines from 03_basic_queries.sql.
-- ============================================================
USE library_db;

DELIMITER //

-- When a row is added to Issue, reduce available copies by 1
CREATE TRIGGER after_issue_insert
AFTER INSERT ON Issue
FOR EACH ROW
BEGIN
    UPDATE Book
    SET available_copies = available_copies - 1
    WHERE book_id = NEW.book_id;
END //

-- When a book is returned, increase copies and add a fine if late (Rs. 2/day)
CREATE TRIGGER after_issue_return
AFTER UPDATE ON Issue
FOR EACH ROW
BEGIN
    IF OLD.return_date IS NULL AND NEW.return_date IS NOT NULL THEN
        UPDATE Book
        SET available_copies = available_copies + 1
        WHERE book_id = NEW.book_id;

        IF NEW.return_date > NEW.due_date THEN
            INSERT INTO Fine (issue_id, amount)
            VALUES (NEW.issue_id, DATEDIFF(NEW.return_date, NEW.due_date) * 2);
        END IF;
    END IF;
END //

DELIMITER ;
