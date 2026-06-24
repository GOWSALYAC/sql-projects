DROP DATABASE IF EXISTS library;
CREATE DATABASE library;
USE library;

CREATE TABLE books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(50) NOT NULL,
    category VARCHAR(30),
    price DECIMAL(8,2),
    quantity INT,
    published_year INT
);

ALTER TABLE books ADD publisher VARCHAR(50);
ALTER TABLE books RENAME COLUMN published_year TO year;

INSERT INTO books (title, author, category, price, quantity, year, publisher)
VALUES
('The Alchemist', 'Paulo Coelho', 'Fiction', 399.00, 25, 1988, 'HarperOne'),
('Atomic Habits', 'James Clear', 'Self-Help', 499.00, 30, 2018, 'Avery'),
('Clean Code', 'Robert C. Martin', 'Programming', 650.00, 5, 2008, 'Prentice Hall'),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 350.00, 8, 1997, 'Plata Publishing'),
('Sapiens', 'Yuval Noah Harari', 'History', 550.00, 15, 2011, 'Harvill Secker');

SELECT * FROM books;

DELETE FROM books WHERE book_id = 1;
DELETE FROM books WHERE book_id = 3;

SELECT * FROM books;

TRUNCATE TABLE books;

SELECT * FROM books;