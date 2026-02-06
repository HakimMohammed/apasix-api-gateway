-- import.sql
INSERT INTO Book (id, title, description, author) VALUES (1, 'The Great Gatsby', 'A classic American novel set in the Jazz Age, exploring themes of wealth, love, and the American Dream', 'F. Scott Fitzgerald');
INSERT INTO Book (id, title, description, author) VALUES (2, 'To Kill a Mockingbird', 'A powerful story of racial injustice and childhood innocence in the American South during the 1930s', 'Harper Lee');
INSERT INTO Book (id, title, description, author) VALUES (3, '1984', 'A dystopian novel depicting a totalitarian society under constant surveillance and thought control', 'George Orwell');
INSERT INTO Book (id, title, description, author) VALUES (4, 'Pride and Prejudice', 'A romantic novel of manners that critiques the British landed gentry at the end of the 18th century', 'Jane Austen');
INSERT INTO Book (id, title, description, author) VALUES (5, 'The Catcher in the Rye', 'A controversial novel following teenage Holden Caulfield as he navigates alienation and identity in New York City', 'J.D. Salinger');
INSERT INTO Book (id, title, description, author) VALUES (6, 'The Hobbit', 'A fantasy adventure following Bilbo Baggins on a quest to reclaim a treasure guarded by a dragon', 'J.R.R. Tolkien');
INSERT INTO Book (id, title, description, author) VALUES (7, 'Harry Potter and the Philosopher''s Stone', 'The first book in the magical series about a young wizard discovering his destiny at Hogwarts School', 'J.K. Rowling');
INSERT INTO Book (id, title, description, author) VALUES (8, 'The Lord of the Rings', 'An epic high-fantasy tale of the quest to destroy the One Ring and defeat the Dark Lord Sauron', 'J.R.R. Tolkien');
INSERT INTO Book (id, title, description, author) VALUES (9, 'Animal Farm', 'An allegorical novella about farm animals who rebel against their human farmer, reflecting events in Soviet Russia', 'George Orwell');
INSERT INTO Book (id, title, description, author) VALUES (10, 'Brave New World', 'A dystopian novel set in a futuristic World State where citizens are genetically modified and socially conditioned', 'Aldous Huxley');

-- UPDATE SEQUENCE TO START FROM 11
ALTER SEQUENCE book_seq RESTART WITH 11;