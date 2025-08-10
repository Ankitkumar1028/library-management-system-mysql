-- ==========================
-- 1. Create and Select Database
-- ==========================
CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- ==========================
-- 2. Drop Tables If They Exist (in reverse dependency order!)
-- ==========================
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS BookCategories;
DROP TABLE IF EXISTS Authors;

-- ==========================
-- 3. Create Tables
-- ==========================

CREATE TABLE Authors (
    author_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE BookCategories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);

CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    published_year INT,
    isbn VARCHAR(20),
    available_copies INT DEFAULT 1,
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES Authors(author_id),
    CONSTRAINT fk_category FOREIGN KEY (category_id) REFERENCES BookCategories(category_id)
);

CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    CONSTRAINT fk_book FOREIGN KEY (book_id) REFERENCES Books(book_id),
    CONSTRAINT fk_member FOREIGN KEY (member_id) REFERENCES Members(member_id)
);

-- ==========================
-- 4. Insert Sample Data
-- ==========================

INSERT INTO Authors (name) VALUES
('J.K. Rowling'),
('George Orwell'),
('Jane Austen'),
('Isaac Asimov'),
('Agatha Christie');

INSERT INTO BookCategories (name) VALUES
('Fiction'),
('Science'),
('History'),
('Mystery'),
('Children');

INSERT INTO Books (title, author_id, category_id, published_year, isbn, available_copies) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, 5, 1997, '9780439708180', 5),
('Harry Potter and the Chamber of Secrets', 1, 5, 1998, '9780439064873', 3),
('1984', 2, 1, 1949, '9780451524935', 4),
('Animal Farm', 2, 1, 1945, '9780451526342', 2),
('Pride and Prejudice', 3, 1, 1813, '9780141439518', 6),
('Foundation', 4, 2, 1951, '9780553293357', 3),
('Murder on the Orient Express', 5, 4, 1934, '9780062693662', 2);

INSERT INTO Members (full_name, email) VALUES
('Alice Johnson', 'alice.johnson@example.com'),
('Bob Smith', 'bob.smith@example.com'),
('Carol Lee', 'carol.lee@example.com'),
('David Kim', 'david.kim@example.com');

INSERT INTO Loans (book_id, member_id, loan_date, due_date, return_date) VALUES
(1, 1, '2025-08-01', '2025-08-10', NULL),
(3, 2, '2025-07-20', '2025-07-27', '2025-07-25'),
(5, 3, '2025-08-06', '2025-08-13', NULL),
(7, 4, '2025-07-31', '2025-08-07', '2025-08-06');

-- ==========================
-- 5. Quick Verification (optional)
-- ==========================
-- SELECT * FROM Authors;
-- SELECT * FROM BookCategories;
-- SELECT * FROM Books;
-- SELECT * FROM Members;
-- SELECT * FROM Loans;
