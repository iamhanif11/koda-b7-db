-- 1. Table Users
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    fullname VARCHAR(255),
    password VARCHAR(255) NOT NULL,
    pin CHAR(6),
    picture VARCHAR(255),
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULt NOW(),
    updated_at TIMESTAMP 
);
ALTER TABLE users
DROP COLUMN is_verified;
SELECT * FROM users
-- 2. Table Wallet
CREATE TABLE wallet (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    balance INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW (),
    update_at TIMESTAMP 
);

-- 3. Table Payment Method
CREATE TABLE payment_method (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- 4. Table Transactions
CREATE TABLE transactions (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    amount INTEGER NOT NULL,
    transaction_type VARCHAR(50),
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 5. Table Transfer Detail
CREATE TABLE transfer_detail (
    id SERIAL PRIMARY KEY,
    transaction_id INTEGER REFERENCES transactions(id),
    receiver_id INTEGER REFERENCES users(id),
    notes VARCHAR(255),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 6. Table Topup Detail
CREATE TABLE topup_detail (
    id SERIAL PRIMARY KEY,
    transaction_id INTEGER REFERENCES transactions(id),
    payment_method_id INTEGER REFERENCES payment_method(id),
    service_fee INTEGER,
    tax_amount INTEGER,
    sub_total INTEGER
);

--insert data
INSERT INTO users (email, fullname, password, pin, phone, is_verified) VALUES
('budi@email.com', 'Budi Santoso', 'pass123', 111111, '081234567890', true),
('siti@email.com', 'Siti Aminah', 'pass123', 222222, '081234567891', true),
('andi@email.com', 'Andi Wijaya', 'pass123', 333333, '081234567892', true),
('dewi@email.com', 'Dewi Lestari', 'pass123', 444444, '081234567893', true),
('eko@email.com', 'Eko Prasetyo', 'pass123', 555555, '081234567894', true),
('rina@email.com', 'Rina Melati', 'pass123', 666666, '081234567895', true),
('fajar@email.com', 'Fajar Nugraha', 'pass123', 777777, '081234567896', true),
('maya@email.com', 'Maya Indah', 'pass123', 888888, '081234567897', true),
('guntur@email.com', 'Guntur Pratama', 'pass123', 999999, '081234567898', true),
('sari@email.com', 'Sari Wangi', 'pass123', 123456, '081234567899', true);

INSERT INTO wallet (user_id, balance) VALUES
(1, 500000), (2, 750000), (3, 1000000), (4, 250000), (5, 50000),
(6, 1200000), (7, 300000), (8, 450000), (9, 900000), (10, 150000);

INSERT INTO payment_method
    (name)
VALUES
    ('Bank Rakyat Indonesia'),
    ('Dana'),
    ('Bank Central Asia'),
    ('Gopay'),
    ('Ovo');

--transaction
INSERT INTO transactions (user_id, amount, transaction_type, status) VALUES
(1, 500000, 'top up', 'completed'),
(2, 250000, 'top up', 'completed'),
(1, 100000, 'transfer out', 'completed'),
(3, 100000, 'transfer in', 'completed'),
(4, 50000, 'transfer out', 'pending'),
(2, 150000, 'transfer out', 'failed'),
(5, 150000, 'transfer in', 'completed'),
(3, 300000, 'top up', 'completed'),
(1, 20000, 'transfer out', 'completed'),
(4, 20000, 'transfer in', 'completed');

-- Detail Transfer 
INSERT INTO transfer_detail (transaction_id, receiver_id, notes) VALUES
(2, 1, 'Bayar nasi goreng'),
(4, 3, 'Hutang kemarin'),
(6, 5, 'Kado ultah'),
(8, 7, 'Patungan'),
(10, 9, 'Sedekah');

-- Detail Topup 
INSERT INTO topup_detail (transaction_id, payment_method_id, service_fee, tax_amount, sub_total) VALUES
(1, 1, 1000, 0, 51000),
(3, 3, 500, 0, 20500),
(5, 5, 0, 0, 10000),
(7, 3, 0, 0, 45000),
(9, 2, 2500, 500, 503000);

--login
SELECT email, password
FROM users
WHERE email = 'budi.santoso@gmail.com' AND password = 'hashed_password_1';

-- register
INSERT INTO users (email, password) VALUES
('test.regist@gmail.com', 'new_password');

INSERT INTO wallet (user_id, balance) VALUES
(13, 0);

--Get user login information
SELECT fullname, email, picture FROM users
WHERE id= 3;

--get/check user PIN
SELECT fullname, pin FROM users
WHERE id=4;

--get transaction history
SELECT u.fullname, 
    CASE
        WHEN t.transaction_type = 'top-up' THEN 'top-up'
        WHEN td.receiver_id = 1 THEN 'receive'
        ELSE 'expense'
    END AS type,
    t.amount
FROM transactions t
JOIN users u ON t.user_id = u.id
JOIN transfer_detail td ON u.id = td.receiver_id
WHERE u.id=1;

--get user history with option income/expense
SELECT u.fullname, t.amount, t.transaction_type,
CASE 
    WHEN transaction_type IN ('transfer out') THEN 'expense'
    WHEN transaction_type IN ('top-up', 'transfer in') THEN 'income'
END AS type
FROM transactions t 
JOIN users u ON u.id = t.user_id
WHERE u.id = 1 AND t.created_at BETWEEN '2026-05-01' AND '2026-05-15'


--get user account information(balance, income, expense)
SELECT u.fullname,
    CASE   
        WHEN t.transaction_type = 'top-up' THEN 'income'
        WHEN td.receiver_id = 1 THEN 'income'
        ELSE 'expense'
    END AS type, t.amount
FROM transactions t, 
JOIN users u ON t.user_id = u.id
JOIN transfer_detail td ON u.id = td.receiver_id
WHERE u.id
AND type IN ('top-up', 'transfer in')

-- find receiver with pagination

SELECT td.receiver_id, u.fullname, u.phone, u.picture
FROM users u
JOIN transfer_detail td ON u.id = td.receiver_id
WHERE receiver_id is NOT NULL
LIMIT 10
OFFSET 0

--create transaction/top-up
INSERT INTO transactions(user_id, amount, transaction_type, status) VALUES
(1, 100000, 'top-up', 'success')

INSERT INTO topup_detail (transaction_id, payment_method_id, service_fee, tax_amount, sub_total)
VALUES (11, 1, 1000, 0, 101000);

UPDATE wallet 
SET balance = balance + 100000, 
    update_at = CURRENT_TIMESTAMP
WHERE user_id = 1;

--get user profile(photo, fullname, phone, email)
SELECT * FROM users

SELECT (picture) AS photo, fullname, phone, email
FROM users
WHERE id = 1;

--change PIN
UPDATE users
SET pin = 123456
WHERE id = 1;

UPDATE users
SET updated_at = now()
WHERE id=1


--change password
UPDATE users 
SET password = 'ganti_password'
WHERE id = 1;

UPDATE users
SET updated_at = now()
WHERE id=1

--change user profile
UPDATE users
SET picture = 'Photo_baru', fullname = 'Ganti_nama_tes', phone = '082211334455'
WHERE id=1;

UPDATE users
SET updated_at = now()
WHERE id=1