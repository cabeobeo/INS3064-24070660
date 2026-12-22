-- =====================================================
-- Name       : Nguyễn Thị Thanh Hà
-- Student ID : 24070660
-- Assignment : Week 06 - Online Bookstore Database
-- Date       : 22 December 2026
-- =====================================================

/*
 * NORMALIZATION (3NF)
 * 1NF: every column holds one value. Addresses are split into street, city and
 *      country. Authors and categories are rows in junction tables, not lists.
 * 2NF: in tables with composite keys (book_authors, book_categories,
 *      order_items), non-key columns depend on the whole key.
 * 3NF: publisher details are stored once in publishers, not in books.
 *      Customer details are stored in customers, not in orders or reviews.
 * Notes on history and calculated values:
 *  - order_items.unit_price is the price at the time of purchase, so it is
 *    not the same fact as books.price.
 *  - orders.shipping_* is where that order was sent, which may differ from
 *    the customer's current address.
 *  - order_items.subtotal is required by the assignment. It is a generated
 *    column, so it always equals quantity * unit_price.
 *  - orders.total_amount is also required. It is controlled redundancy (not
 *    pure normalization) and must be recalculated when order items change.
 */

SET NAMES utf8mb4;
DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bookstore_db;

CREATE TABLE authors (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    full_name   VARCHAR(100) NOT NULL,
    biography   TEXT,
    nationality VARCHAR(60)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE publishers (
    id      INT AUTO_INCREMENT PRIMARY KEY,
    name    VARCHAR(100) NOT NULL UNIQUE,
    address VARCHAR(200) NOT NULL,
    website VARCHAR(200)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- A category may have a parent category (sub-genre)
CREATE TABLE categories (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    parent_id   INT NULL,
    name        VARCHAR(80) NOT NULL UNIQUE,
    description TEXT,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_id)
        REFERENCES categories(id) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE books (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    publisher_id     INT NOT NULL,
    title            VARCHAR(200) NOT NULL,
    isbn             VARCHAR(13) NOT NULL UNIQUE,
    price            DECIMAL(10,2) NOT NULL,
    stock            INT NOT NULL DEFAULT 0,
    publication_date DATE NOT NULL,
    CONSTRAINT chk_book_price CHECK (price > 0),
    CONSTRAINT chk_book_stock CHECK (stock >= 0),
    CONSTRAINT fk_book_publisher FOREIGN KEY (publisher_id)
        REFERENCES publishers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Junction table: books M:N authors
CREATE TABLE book_authors (
    book_id   INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    CONSTRAINT fk_ba_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ba_author FOREIGN KEY (author_id)
        REFERENCES authors(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Junction table: books M:N categories
CREATE TABLE book_categories (
    book_id     INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    CONSTRAINT fk_bc_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_bc_category FOREIGN KEY (category_id)
        REFERENCES categories(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE customers (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,  -- never store plain passwords
    street        VARCHAR(150) NOT NULL,
    city          VARCHAR(80)  NOT NULL,
    country       VARCHAR(60)  NOT NULL DEFAULT 'Vietnam',
    created_at    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE orders (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    customer_id      INT NOT NULL,
    order_date       DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status           ENUM('pending','paid','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
    total_amount     DECIMAL(10,2) NOT NULL DEFAULT 0,
    shipping_street  VARCHAR(150) NOT NULL,
    shipping_city    VARCHAR(80)  NOT NULL,
    shipping_country VARCHAR(60)  NOT NULL DEFAULT 'Vietnam',
    CONSTRAINT chk_order_total CHECK (total_amount >= 0),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id)
        REFERENCES customers(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE order_items (
    order_id   INT NOT NULL,
    book_id    INT NOT NULL,
    quantity   INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10,2) NOT NULL,
    subtotal   DECIMAL(10,2) AS (quantity * unit_price) STORED,
    PRIMARY KEY (order_id, book_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price > 0),
    CONSTRAINT fk_item_order FOREIGN KEY (order_id)
        REFERENCES orders(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_item_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE reviews (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    book_id     INT NOT NULL,
    rating      INT NOT NULL,
    comment     TEXT,
    review_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_review (customer_id, book_id), -- one review per book
    CONSTRAINT chk_review_rating CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT fk_review_customer FOREIGN KEY (customer_id)
        REFERENCES customers(id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_review_book FOREIGN KEY (book_id)
        REFERENCES books(id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ================= Sample data (fictional) =================
INSERT INTO authors (id, full_name, biography, nationality) VALUES
(1,'Nguyễn Minh Anh','Writes fiction about city life.','Vietnamese'),
(2,'Trần Quang Huy','Software developer and teacher.','Vietnamese'),
(3,'Lê Thảo Vy','Children''s book writer.','Vietnamese'),
(4,'Emma Carter','Business consultant.','British'),
(5,'Kenji Mori','History researcher.','Japanese'),
(6,'David Miller','Data engineer.','American');

INSERT INTO publishers (id, name, address, website) VALUES
(1,'Lotus Press','12 Tràng Tiền, Hà Nội','https://lotuspress.example.com'),
(2,'Saigon Books','45 Lê Lợi, TP. Hồ Chí Minh','https://saigonbooks.example.com'),
(3,'Northwind Publishing','8 King Street, London','https://northwind.example.com'),
(4,'Sakura House','3 Ginza, Tokyo','https://sakura.example.com');

INSERT INTO categories (id, parent_id, name, description) VALUES
(1,NULL,'Fiction','Novels and stories'),
(2,NULL,'Technology','Computing books'),
(3,2,'Programming','Writing software'),
(4,2,'Databases','Data storage and SQL'),
(5,NULL,'Business','Management and marketing'),
(6,NULL,'History','Past events'),
(7,1,'Children','Books for young readers');

INSERT INTO books (id, publisher_id, title, isbn, price, stock, publication_date) VALUES
(1,1,'Rain over Hanoi','9780000000011',9.50,40,'2023-05-10'),
(2,2,'PHP for Beginners','9780000000028',18.00,25,'2024-02-15'),
(3,2,'Practical MySQL','9780000000035',22.50,15,'2024-08-01'),
(4,3,'Small Business Marketing','9780000000042',16.00,30,'2022-11-20'),
(5,4,'Stories of Old Asia','9780000000059',20.00,12,'2021-07-07'),
(6,1,'The Little Lantern','9780000000066',7.00,60,'2025-01-12'),
(7,3,'Data Design Basics','9780000000073',25.00,10,'2025-06-30'),
(8,2,'Clean Web Code','9780000000080',19.50,0,'2026-03-18');

INSERT INTO book_authors (book_id, author_id) VALUES
(1,1),(2,2),(3,2),(3,6),(4,4),(5,5),(6,3),(7,6),(8,2);

INSERT INTO book_categories (book_id, category_id) VALUES
(1,1),(2,2),(2,3),(3,3),(3,4),(4,5),(5,6),(6,1),(6,7),(7,4),(8,3);

INSERT INTO customers (id, full_name, email, password_hash, street, city) VALUES
(1,'Phạm Gia Bảo','bao@example.com','$2y$10$J1C0PBNp0AbJ/FV2Qzl0fekh6LyJi6Et.x/KxiWMfkTeI/2fbrzNK','21 Cầu Giấy','Hà Nội'),
(2,'Đỗ Khánh Linh','linh@example.com','$2y$10$J1C0PBNp0AbJ/FV2Qzl0fekh6LyJi6Et.x/KxiWMfkTeI/2fbrzNK','7 Nguyễn Huệ','TP. Hồ Chí Minh'),
(3,'Vũ Đức Long','long@example.com','$2y$10$J1C0PBNp0AbJ/FV2Qzl0fekh6LyJi6Et.x/KxiWMfkTeI/2fbrzNK','90 Bạch Đằng','Đà Nẵng'),
(4,'Hoàng Mai Chi','chi@example.com','$2y$10$J1C0PBNp0AbJ/FV2Qzl0fekh6LyJi6Et.x/KxiWMfkTeI/2fbrzNK','15 Lạch Tray','Hải Phòng'),
(5,'Bùi Tuấn Kiệt','kiet@example.com','$2y$10$J1C0PBNp0AbJ/FV2Qzl0fekh6LyJi6Et.x/KxiWMfkTeI/2fbrzNK','33 Hai Bà Trưng','Huế');

INSERT INTO orders (id, customer_id, order_date, status, shipping_street, shipping_city) VALUES
(1,1,'2026-09-03 10:15:00','delivered','21 Cầu Giấy','Hà Nội'),
(2,2,'2026-09-18 14:40:00','delivered','7 Nguyễn Huệ','TP. Hồ Chí Minh'),
(3,3,'2026-10-05 09:05:00','shipped','90 Bạch Đằng','Đà Nẵng'),
(4,1,'2026-11-11 20:30:00','paid','144 Xuân Thủy','Hà Nội'),
(5,4,'2026-12-01 08:50:00','pending','15 Lạch Tray','Hải Phòng'),
(6,5,'2026-12-10 16:20:00','cancelled','33 Hai Bà Trưng','Huế');

INSERT INTO order_items (order_id, book_id, quantity, unit_price) VALUES
(1,1,1,9.50),(1,2,1,18.00),
(2,3,1,22.50),(2,6,2,7.00),(2,4,1,16.00),
(3,2,2,18.00),(3,7,1,25.00),
(4,3,1,22.50),(4,5,1,20.00),
(5,6,3,7.00),(5,1,1,9.50),
(6,4,1,16.00),(6,5,1,20.00);

-- Fill each order total from its items
UPDATE orders o
SET total_amount = (SELECT SUM(subtotal) FROM order_items i WHERE i.order_id = o.id);

INSERT INTO reviews (customer_id, book_id, rating, comment) VALUES
(1,1,5,'A gentle, lovely story.'),
(1,2,4,'Clear examples.'),
(2,3,5,'Very useful for SQL practice.'),
(2,6,4,'My sister enjoyed it.'),
(2,4,3,'Good ideas, a bit short.'),
(3,2,5,'Easy to follow.'),
(3,7,4,'Explains keys well.'),
(1,3,4,'Solid reference.'),
(1,5,5,'Rich in detail.'),
(4,6,2,'Smaller than expected.');
