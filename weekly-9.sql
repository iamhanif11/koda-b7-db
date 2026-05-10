CREATE DATABASE "weekly-9";

--BUAT TABLE
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(100) NOT NULL UNIQUE,
    fullname VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    pin VARCHAR(6) NOT NULL,
    picture VARCHAR(255),
    phone VARCHAR(25) NOT NULL UNIQUE,
    is_verified BOOLEAN,
    created_at TIMESTAMP DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMP
);

CREATE TABLE wallet (
    id SERIAL PRIMARY KEY,
    user_id INT,
    balance INT,
    created_at TIMESTAMP DEFAULT NOW() NOT NULL,
    updated_at TIMESTAMP
)

ALTER TABLE wallet 
ALTER COLUMN user_id SET NOT NULL;

ALTER TABLE wallet
ADD CONSTRAINT fk_wallet_user
FOREIGN KEY (user_id) REFERENCES users(id);

CREATE TABLE payment_method (
    id SERIAL PRIMARY KEY,
    name_method VARCHAR(100) NOT NULL
)

CREATE TABLE transaction (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    receiver_id INT NOT NULL,
    wallet_id INT NOT NULL,
    payment_method_id INT NOT NULL,
    order_amount INT NOT NULL,
    notes VARCHAR(255),
    transaction_type VARCHAR(100),
    status VARCHAR(255),
    service_fee INT DEFAULT 2500,
    tax_amount INT,
    sub_total INT,
    balance_entry INT
);

ALTER TABLE users 
ALTER COLUMN phone DROP NOT NULL


--GENERATE DUMMY DATA
INSERT INTO users 
    (email, fullname, password, pin, picture, phone, is_verified)
VALUES
    ('budi.santoso@gmail.com',   'Budi Santoso',   'hashed_password_1', '123456', 'https://i.pravatar.cc/150?img=1',  '081234567890', true),
    ('ani.rahayu@gmail.com',     'Ani Rahayu',     'hashed_password_2', '234567', 'https://i.pravatar.cc/150?img=2',  '081234567891', true),
    ('deni.firmansyah@gmail.com','Deni Firmansyah', 'hashed_password_3', '345678', 'https://i.pravatar.cc/150?img=3',  '081234567892', false),
    ('siti.nurhaliza@gmail.com', 'Siti Nurhaliza', 'hashed_password_4', '456789', 'https://i.pravatar.cc/150?img=4',  '081234567893', true),
    ('rizky.pratama@gmail.com',  'Rizky Pratama',  'hashed_password_5', '567890', 'https://i.pravatar.cc/150?img=5',  '081234567894', false),
    ('dewi.lestari@gmail.com',   'Dewi Lestari',   'hashed_password_6', '678901', 'https://i.pravatar.cc/150?img=6',  '081234567895', true),
    ('agus.setiawan@gmail.com',  'Agus Setiawan',  'hashed_password_7', '789012', 'https://i.pravatar.cc/150?img=7',  '081234567896', true),
    ('maya.indah@gmail.com',     'Maya Indah',     'hashed_password_8', '890123', 'https://i.pravatar.cc/150?img=8',  '081234567897', false),
    ('hendra.gunawan@gmail.com', 'Hendra Gunawan', 'hashed_password_9', '901234', 'https://i.pravatar.cc/150?img=9',  '081234567898', true),
    ('rina.marlina@gmail.com',   'Rina Marlina',   'hashed_password_10','012345', 'https://i.pravatar.cc/150?img=10', '081234567899', false);

SELECT * FROM transaction;

INSERT INTO wallet
    (user_id, balance)
VALUES
    (1,  150000),
    (2,  500000),
    (3,       0),
    (4, 2750000),
    (5,   75000),
    (6, 1000000),
    (7,  320000),
    (8,       0),
    (9,  890000),
    (10, 125000);

INSERT INTO payment_method
    (name_method)
VALUES
    ('Bank Rakyat Indonesia'),
    ('Dana'),
    ('Bank Central Asia'),
    ('Gopay'),
    ('Ovo');

INSERT INTO transaction
    (user_id, receiver_id, wallet_id, payment_method_id, order_amount, service_fee, tax_amount, sub_total, balance_entry, transaction_type, status, notes)
VALUES
    (1,  NULL, 1, 1, 150000, 2500, 16500, 169000, 150000, 'top_up',   'success', NULL),
    (2,  NULL, 2, 3, 500000, 2500, 55000, 557500, 500000, 'top_up',   'success', NULL),
    (4,  NULL, 4, 4, 250000, 2500, 27500, 280000, 250000, 'top_up',   'success', NULL),
    (6,  NULL, 6, 2, 100000, 2500, 11000, 113500, 100000, 'top_up',   'pending', NULL),
    (9,  NULL, 9, 5, 200000, 2500, 22000, 224500, 200000, 'top_up',   'success', NULL),
    (1,  2,    1, NULL, 50000, 0, 0, 50000, 50000, 'send money', 'success', 'Buat bayar utang makan siang'),
    (2,  4,    2, NULL, 75000, 0, 0, 75000, 75000, 'send money', 'success', 'Patungan kado ulang tahun'),
    (4,  1,    4, NULL, 30000, 0, 0, 30000, 30000, 'send money', 'failed',  NULL),
    (1,  NULL, 1, 1, 200000, 0, 22000, 224500, 200000, 'receive money',  'success', NULL),
    (9,  NULL, 9, 3, 100000, 0, 11000, 113500, 100000, 'receive money',  'success', NULL);

TRUNCATE TABLE transaction;
SELECT * FROM transaction;

--Query task

SELECT * FROM transaction
-- Login
SELECT id, email, fullname, password, is_verified
FROM users
WHERE email = 'budi.santoso@gmail.com' AND password = 'hashed_password_1';

--Register
INSERT INTO users (email, password, fullname, pin) VALUES
('test.regist@gmail.com', 'new_password', 'Test User', '123456');

SELECT * FROM transaction
INSERT INTO wallet (user_id, balance) VALUES
(13, 0);

--Get user login information
SELECT fullname, email, picture FROM users
WHERE id= 3;

--get/check user PIN
SELECT fullname, pin FROM users
WHERE id=4;

--get transaction history
SELECT id, user_id, receiver_id, order_amount, transaction_type
FROM transaction
WHERE status = 'success';

--get user history with option
SELECT t.user_id,t.receiver_id, t.transaction_type, t.order_amount, w.balance, (w.balance - t.order_amount) AS new_balance
FROM transaction t
JOIN wallet w ON w.id = t.wallet_id
WHERE t.transaction_type = 'send money' AND w.created_at BETWEEN '2026-05-01' AND '2026-05-10';

--get user account information(balance, income, expense)
SELECT user_id, balance, (
    SELECT SUM(order_amount)
    FROM transaction
    WHERE wallet_id = w.id AND transaction_type IN('top_up','receive money')
    AND status = 'success'
    ) AS income, 
    (
    SELECT SUM(order_amount)
    FROM transaction
    WHERE wallet_id = w.id AND transaction_type = 'send money'
    AND status = 'success'
    ) AS expense
FROM wallet w;

-- find receiver with pagination

SELECT t.receiver_id, u.fullname, u.phone, u.picture
FROM users u
JOIN transaction t ON u.id = t.user_id
WHERE receiver_id is NOT NULL
LIMIT 10
OFFSET 0

--create transaction/top up
SELECT * FROM transaction

INSERT INTO transaction(user_id, wallet_id, receiver_id, transaction_type, order_amount, status ) VALUES
(1, (SELECT id FROM wallet WHERE user_id= 1), 2, 'send money', 50000, 'success');

UPDATE wallet
SET balance = balance - 50000
WHERE user_id = 1 AND balance >50000;

INSERT INTO transaction(user_id, wallet_id, receiver_id, transaction_type, order_amount, status ) VALUES
(2, (SELECT id FROM wallet WHERE user_id= 2), 1, 'receive money', 50000, 'success');

UPDATE wallet
SET balance = balance + 50000
WHERE user_id = 2;

--get user profile(photo, fullname, phone, email)
SELECT * FROM users

SELECT (picture) AS photo, fullname, phone, email
FROM users
WHERE id = 1;

--change PIN
UPDATE users
SET pin = 123456
WHERE id = 1;

--change password
UPDATE users 
SET password = 'ganti_password'
WHERE id = 1;

--change user profile
UPDATE users
SET picture = 'Photo_baru', fullname = 'Ganti_nama_tes', phone = '082211334455'
WHERE id=1;

UPDATE users
SET updated_at = now()
WHERE id=1