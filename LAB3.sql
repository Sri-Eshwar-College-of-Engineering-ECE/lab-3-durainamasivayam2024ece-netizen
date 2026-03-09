-- Create tables for high-performance banking system
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type VARCHAR(20) CHECK (account_type IN ('checking', 'savings', 'business')),
    balance DECIMAL(15,2) DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    status VARCHAR(10) DEFAULT 'active',
    opened_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    from_account_id INTEGER REFERENCES accounts(account_id),
    to_account_id INTEGER REFERENCES accounts(account_id),
    amount DECIMAL(15,2) NOT NULL,
    transaction_type VARCHAR(30) CHECK (transaction_type IN ('transfer', 'deposit', 'withdrawal', 'payment')),
    status VARCHAR(20) DEFAULT 'pending',
    description TEXT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reference_number VARCHAR(50) UNIQUE
);

CREATE TABLE cards (
    card_id SERIAL PRIMARY KEY,
    account_id INTEGER REFERENCES accounts(account_id),
    card_number VARCHAR(16) UNIQUE NOT NULL,
    card_type VARCHAR(20) CHECK (card_type IN ('debit', 'credit', 'prepaid')),
    expiry_date DATE NOT NULL,
    daily_limit DECIMAL(10,2),
    status VARCHAR(10) DEFAULT 'active'
);

CREATE TABLE card_transactions (
    card_txn_id SERIAL PRIMARY KEY,
    card_id INTEGER REFERENCES cards(card_id),
    merchant_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    merchant_category VARCHAR(50),
    location VARCHAR(100),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'completed'
);

CREATE TABLE loan_applications (
    loan_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    loan_type VARCHAR(30) CHECK (loan_type IN ('personal', 'home', 'auto', 'business')),
    amount DECIMAL(15,2) NOT NULL,
    interest_rate DECIMAL(5,2),
    term_months INTEGER,
    status VARCHAR(20) DEFAULT 'pending',
    application_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert customers
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Michael', 'Brown', 'michael.brown@email.com', '555-0101'),
('Sarah', 'Wilson', 'sarah.wilson@email.com', '555-0102'),
('David', 'Lee', 'david.lee@email.com', '555-0103'),
('Emma', 'Davis', 'emma.davis@email.com', '555-0104'),
('James', 'Miller', 'james.miller@email.com', '555-0105');

-- Insert accounts
INSERT INTO accounts (customer_id, account_number, account_type, balance, currency) VALUES
(1, 'ACC001001', 'checking', 12500.00, 'USD'),
(1, 'ACC001002', 'savings', 50000.00, 'USD'),
(2, 'ACC002001', 'checking', 8750.50, 'USD'),
(2, 'ACC002002', 'business', 150000.00, 'USD'),
(3, 'ACC003001', 'checking', 3200.75, 'USD'),
(3, 'ACC003002', 'savings', 15000.00, 'USD'),
(4, 'ACC004001', 'checking', 5600.25, 'USD'),
(5, 'ACC005001', 'checking', 8900.00, 'USD'),
(5, 'ACC005002', 'business', 75000.00, 'USD');

-- Insert transactions
INSERT INTO transactions (from_account_id, to_account_id, amount, transaction_type, status, description, reference_number) VALUES
(1, 3, 500.00, 'transfer', 'completed', 'Rent payment', 'REF2024001'),
(3, 1, 150.00, 'transfer', 'completed', 'Dinner split', 'REF2024002'),
(NULL, 2, 1000.00, 'deposit', 'completed', 'Cash deposit', 'REF2024003'),
(5, NULL, 200.00, 'withdrawal', 'completed', 'ATM withdrawal', 'REF2024004'),
(2, 4, 2500.00, 'transfer', 'pending', 'Invoice payment', 'REF2024005'),
(7, 8, 75.50, 'transfer', 'completed', 'Coffee shop', 'REF2024006'),
(4, NULL, 5000.00, 'withdrawal', 'completed', 'Business expense', 'REF2024007'),
(NULL, 6, 3000.00, 'deposit', 'completed', 'Salary deposit', 'REF2024008'),
(9, 5, 1200.00, 'transfer', 'completed', 'Consulting fee', 'REF2024009');

-- Insert cards
INSERT INTO cards (account_id, card_number, card_type, expiry_date, daily_limit) VALUES
(1, '4532123456789012', 'debit', '2025-12-31', 1000.00),
(3, '4916123456789013', 'debit', '2024-10-31', 800.00),
(5, '5234123456789014', 'credit', '2025-08-31', 5000.00),
(7, '3782123456789015', 'debit', '2024-06-30', 1200.00),
(2, '6011123456789016', 'credit', '2026-03-31', 10000.00);

-- Insert card transactions
INSERT INTO card_transactions (card_id, merchant_name, amount, merchant_category, location) VALUES
(1, 'Walmart Supercenter', 245.67, 'Grocery', 'New York, NY'),
(1, 'Starbucks Coffee', 5.45, 'Restaurant', 'New York, NY'),
(2, 'Amazon.com', 89.99, 'E-commerce', 'Online'),
(3, 'Best Buy', 1299.99, 'Electronics', 'Chicago, IL'),
(3, 'Uber Rides', 35.50, 'Transportation', 'Chicago, IL'),
(4, 'Target', 78.32, 'Retail', 'Los Angeles, CA'),
(5, 'Home Depot', 450.00, 'Home Improvement', 'Miami, FL'),
(5, 'McDonalds', 12.87, 'Fast Food', 'Miami, FL');

-- Insert loan applications
INSERT INTO loan_applications (customer_id, loan_type, amount, interest_rate, term_months, status) VALUES
(1, 'home', 350000.00, 4.5, 360, 'approved'),
(2, 'business', 100000.00, 6.0, 60, 'pending'),
(3, 'auto', 25000.00, 5.2, 48, 'approved'),
(4, 'personal', 10000.00, 7.5, 24, 'rejected'),
(5, 'business', 250000.00, 5.8, 84, 'pending'),
(2, 'home', 450000.00, 4.2, 360, 'approved');

-- Display all tables
SELECT '--- CUSTOMERS TABLE ---' AS "CUSTOMERS TABLE";
SELECT customer_id, first_name, last_name, email, phone, created_at FROM customers;

SELECT '--- ACCOUNTS TABLE ---' AS "ACCOUNTS TABLE";
SELECT account_id, customer_id, account_number, account_type, balance, currency, status FROM accounts;

SELECT '--- TRANSACTIONS TABLE (High Performance) ---' AS "TRANSACTIONS TABLE";
SELECT transaction_id, from_account_id, to_account_id, amount, transaction_type, status, 
       description, reference_number, transaction_date 
FROM transactions ORDER BY transaction_date DESC;

SELECT '--- CARDS TABLE ---' AS "CARDS TABLE";
SELECT card_id, account_id, card_number, card_type, expiry_date, daily_limit, status FROM cards;

SELECT '--- CARD TRANSACTIONS TABLE ---' AS "TRANSACTIONS TABLE";
SELECT card_txn_id, card_id, merchant_name, amount, merchant_category, location, transaction_date FROM card_transactions;

SELECT '--- LOAN APPLICATIONS TABLE ---' AS "LOAN APPLICATIONS TABLE";
SELECT loan_id, customer_id, loan_type, amount, interest_rate, term_months, status, application_date FROM loan_applications;

-- Performance optimization demonstration queries
SELECT '--- HIGH VOLUME TRANSACTIONS (Last 5 transfers) ---' AS "HIGH VOLUME TRANSACTIONS";
SELECT t.transaction_id, 
       a1.account_number AS from_account,
       a2.account_number AS to_account,
       t.amount,
       t.transaction_date
FROM transactions t
LEFT JOIN accounts a1 ON t.from_account_id = a1.account_id
LEFT JOIN accounts a2 ON t.to_account_id = a2.account_id
WHERE t.transaction_type = 'transfer'
ORDER BY t.transaction_date DESC
LIMIT 5;

SELECT '--- ACCOUNT BALANCE SUMMARY ---' AS "ACCOUNT BALANCE SUMMARY";
SELECT c.customer_id, 
       c.first_name || ' ' || c.last_name AS customer_name,
       COUNT(DISTINCT a.account_id) AS total_accounts,
       SUM(a.balance) AS combined_balance,
       COUNT(DISTINCT t.transaction_id) AS total_transactions
FROM customers c
LEFT JOIN accounts a ON c.customer_id = a.customer_id
LEFT JOIN transactions t ON a.account_id IN (t.from_account_id, t.to_account_id)
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY combined_balance DESC;

SELECT '--- DAILY TRANSACTION VOLUME ---' AS "DAILY TRANSACTION VOLUME";
SELECT DATE(transaction_date) AS transaction_day,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_volume,
       COUNT(DISTINCT from_account_id) AS unique_senders,
       COUNT(DISTINCT to_account_id) AS unique_receivers
FROM transactions
GROUP BY DATE(transaction_date)
ORDER BY transaction_day DESC;

SELECT '--- HIGH RISK TRANSACTIONS (Large amounts) ---' AS "HIGH RISK TRANSACTIONS";
SELECT t.transaction_id,
       t.amount,
       t.transaction_type,
       t.description,
       a.balance AS account_balance,
       CASE 
           WHEN t.amount > a.balance * 0.5 THEN 'HIGH'
           WHEN t.amount > a.balance * 0.2 THEN 'MEDIUM'
           ELSE 'LOW'
       END AS risk_level
FROM transactions t
JOIN accounts a ON t.from_account_id = a.account_id
WHERE t.status = 'pending' AND t.amount > 1000
ORDER BY t.amount DESC;

SELECT '--- CARD USAGE PATTERNS ---' AS "CARD USAGE PATTERNS";
SELECT ct.card_id,
       c.card_type,
       COUNT(ct.card_txn_id) AS transaction_count,
       SUM(ct.amount) AS total_spent,
       AVG(ct.amount) AS avg_transaction,
       COUNT(DISTINCT ct.merchant_category) AS unique_merchant_types
FROM card_transactions ct
JOIN cards c ON ct.card_id = c.card_id
GROUP BY ct.card_id, c.card_type
ORDER BY total_spent DESC;

SELECT '--- ACCOUNT ACTIVITY METRICS ---' AS "ACCOUNT ACTIVITY METRICS";
SELECT a.account_id,
       a.account_number,
       a.balance,
       COUNT(DISTINCT t.transaction_id) AS txn_count_30days,
       COALESCE(SUM(CASE WHEN t.from_account_id = a.account_id THEN t.amount END), 0) AS total_sent,
       COALESCE(SUM(CASE WHEN t.to_account_id = a.account_id THEN t.amount END), 0) AS total_received,
       CURRENT_DATE - MAX(DATE(t.transaction_date)) AS days_since_last_txn
FROM accounts a
LEFT JOIN transactions t ON a.account_id IN (t.from_account_id, t.to_account_id)
    AND t.transaction_date > CURRENT_TIMESTAMP - INTERVAL '30 days'
GROUP BY a.account_id, a.account_number, a.balance
ORDER BY txn_count_30days DESC;