ALTER TABLE issued_status
ADD CONSTRAINT fk_members 
FOREIGN KEY (issued_member_id)
REFERENCES members(member_id)

ALTER TABLE issued_status
ADD CONSTRAINT fk_books 
FOREIGN KEY (issued_book_isbn)
REFERENCES books(isbn);

ALTER TABLE issued_status
ADD CONSTRAINT fk_employees 
FOREIGN KEY (issued_emp_id)
REFERENCES employees(emp_id);


ALTER TABLE issued_status
ADD CONSTRAINT pk_issued_id
PRIMARY KEY (issued_id)

ALTER TABLE employees
ADD CONSTRAINT fk_branch_id
FOREIGN KEY (branch_id)
REFERENCES branch(branch_id);

ALTER TABLE return_status
ADD CONSTRAINT fk_issued_id
FOREIGN KEY (issued_id)
REFERENCES issued_status(issued_id);

SELECT * FROM return_status
WHERE issued_id = 'IS101' OR issued_id = 'IS105' OR issued_id = 'IS103' 


DELETE FROM return_status
WHERE issued_id = 'IS101' OR issued_id = 'IS105' OR issued_id = 'IS103' 


### 2. CRUD Operations

-- **Create**: Inserted sample records into the `books` table.
-- **Read**: Retrieved and displayed data from various tables.
-- **Update**: Updated records in the `employees` table.
-- **Delete**: Removed records from the `members` table as needed.

--**Task 1. Create a New Book Record**
-- "978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')"

```sql

INSERT INTO books (isbn, book_title, category, rental_price, status, author, publisher)
VALUES ('978-1-60129-456-2', 'To Kill a Mockingbird', 'Classic', 6.00, 'yes', 'Harper Lee', 'J.B. Lippincott & Co.')

UPDATE books
SET status = 
    CASE status
        WHEN '1' THEN 'yes'
        WHEN '0' THEN 'no'
        ELSE status
    END;

SELECT *
FROM books





--**Task 2: Update an Existing Member's Address**

--```sql

UPDATE  members
SET member_address = '125 Bharat Colony'
WHERE member_id = 'C101'

SELECT *
FROM members

--**Task 3: Delete a Record from the Issued Status Table**
-- Objective: Delete the record with issued_id = 'IS121' from the issued_status table.

--```sql

DELETE issued_status 
WHERE issued_id = 'IS121'

SELECT *
FROM issued_status

--**Task 4: Retrieve All Books Issued by a Specific Employee**
-- Objective: Select all books issued by the employee with emp_id = 'E101'.
--```sql
SELECT issued_book_name 
FROM issued_status
WHERE issued_emp_id = 'E101'

--**Task 5: List Members Who Have Issued More Than One Book**
-- Objective: Use GROUP BY to find members who have issued more than one book.

--```sql
SELECT issued_member_id,
COUNT(issued_member_id) AS bookissued
FROM issued_status
GROUP BY issued_member_id
HAVING COUNT(issued_member_id) > 1


-- 3. CTAS (Create Table As Select)

-- **Task 6: Create Summary Tables**: Used CTAS to generate new tables based on query results - each book and total book_issued_cnt**

--```sql

SELECT b.isbn, 
COUNT(ist.issued_id) AS no_issued_book,
b.book_title AS bookName
INTO book_issued_cnt

FROM books AS b
JOIN issued_status AS ist
ON b.isbn = ist.issued_book_isbn
GROUP BY b.isbn, b.book_title

SELECT book_title, COUNT(book_title) FROM books
GROUP BY book_title

SELECT * FROM book_issued_cnt
DROP TABLE book_issued_cnt

--Task 7. **Retrieve All Books in a Specific Category**:
SELECT category , book_title FROM books
GROUP BY category , book_title
HAVING category = 'Classic'

SELECT book_title FROM books
WHERE category = 'Classic'

--**Task 8: Find Total Rental Income by Category**:

--```sql

SELECT * FROM employees
SELECT * FROM members

SELECT * FROM issued_status
SELECT * FROM books

SELECT b.category, SUM(b.rental_price) AS rentalPrice, COUNT(*) AS no_of_issued
FROM books AS b
JOIN issued_status AS ist
ON b.isbn = ist.issued_book_isbn
GROUP BY b.category


-- 9. **List Members Who Registered in the Last 180 Days**:
--```sql

SELECT * FROM issued_status AS ist
JOIN return_status AS rst
ON ist.issued_id = rst.issued_id
WHERE DATEDIFF(DAY, rst.return_date, GETDATE()) < 180;

SELECT * FROM return_status
SELECT * FROM issued_status
INSERT INTO return_status(return_id, issued_id, return_book_name,return_date, return_book_isbn)
VALUES ('RS19','IS122','Where the Wild Things Are','2025-05-01','978-0-06-025492-6'),
        ('RS20','IS123','Jane Eyre','2025-10-01','978-0-141-44171-6')

UPDATE return_status
SET return_date = '2025-12-08'
WHERE issued_id = 'IS122'

DELETE return_status
WHERE issued_id = 'IS122' 
DELETE return_status
WHERE issued_id = 'IS123' 


-- 10. **List Employees with Their Branch Manager's Name and their branch details**:

-- ```sql

SELECT * FROM employees
SELECT * FROM branch

SELECT e1.emp_name,
e2.emp_name AS Manager,
b.branch_id,
b.branch_address,
b.contact_no
FROM employees AS e1
JOIN branch AS b
ON b.branch_id = e1.branch_id
JOIN employees AS e2
ON e2.emp_id = b.manager_id

-- Task 11. **Create a Table of Books with Rental Price Above a Certain Threshold**:
-- ```sql
SELECT *
INTO Books_rent
FROM books
WHERE rental_price > 7

SELECT * FROM Books_rent
DROP TABLE Books_rent; 

-- Task 12: **Retrieve the List of Books Not Yet Returned**
-- ```sql

SELECT * FROM return_status AS rst
JOIN issued_status AS ist
ON ist.issued_id = rst.issued_id
WHERE rst.return_id IS NULL


SELECT * FROM return_status AS rst
JOIN issued_status AS ist
ON ist.issued_id = rst.issued_id
WHERE DATEDIFF(DAY,ist.issued_date,rst.return_date)>60

--**Task 13: Identify Members with Overdue Books**  
--Write a query to identify members who have overdue books (assume a 600-day return period). Display the member's_id, member's name, book title, issue date, and days overdue.

--```sql

SELECT * FROM books
SELECT * FROM members
SELECT * FROM issued_status
SELECT * FROM return_status

SELECT 
m.member_id, 
m.member_name, 
b.book_title, 
ist.issued_date,
DATEDIFF(DAY,rst.return_date,GETDATE()) AS Overdue
FROM members AS m
JOIN issued_status AS ist
ON m.member_id = ist.issued_member_id
JOIN  return_status AS rst
ON ist.issued_id = rst.issued_id
JOIN books AS b
ON ist.issued_book_isbn = b.isbn 
WHERE DATEDIFF(DAY,rst.return_date,GETDATE()) > 600

--**Task 14: Update Book Status on Return**  
--Write a query to update the status of books in the books table to "Yes" when they are returned (based on entries in the return_status table).

--```sql


SELECT * FROM books
SELECT * FROM return_status
