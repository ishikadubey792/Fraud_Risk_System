-- ============================================
-- Schema & Table Definitions
-- Fraud Risk Detection System
-- ============================================

CREATE DATABASE fraud_risk_db;

CREATE SCHEMA IF NOT EXISTS fraud_core;
SET search_path TO fraud_core;

-- USERS
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ACCOUNTS
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    account_type VARCHAR(30),
    balance NUMERIC(15,2),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- MERCHANTS
CREATE TABLE merchants (
    merchant_id SERIAL PRIMARY KEY,
    merchant_name VARCHAR(100),
    merchant_category VARCHAR(50),
    risk_level VARCHAR(10) CHECK (risk_level IN ('LOW','MEDIUM','HIGH'))
);

-- LOCATIONS
CREATE TABLE locations (
    location_id SERIAL PRIMARY KEY,
    country VARCHAR(50),
    city VARCHAR(50),
    ip_address VARCHAR(45)
);

-- TRANSACTIONS
CREATE TABLE transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    account_id INT NOT NULL,
    merchant_id INT NOT NULL,
    location_id INT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    transaction_type VARCHAR(30),
    transaction_time TIMESTAMP NOT NULL,
    transaction_status VARCHAR(20) DEFAULT 'SUCCESS',
    CONSTRAINT fk_account FOREIGN KEY (account_id) REFERENCES accounts(account_id),
    CONSTRAINT fk_merchant FOREIGN KEY (merchant_id) REFERENCES merchants(merchant_id),
    CONSTRAINT fk_location FOREIGN KEY (location_id) REFERENCES locations(location_id)
);

-- FRAUD ALERTS
CREATE TABLE fraud_alerts (
    alert_id SERIAL PRIMARY KEY,
    transaction_id BIGINT UNIQUE NOT NULL,
    risk_score INT NOT NULL,
    fraud_type VARCHAR(50),
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    alert_status VARCHAR(20) DEFAULT 'OPEN',
    severity VARCHAR(10),
    CONSTRAINT fk_transaction FOREIGN KEY (transaction_id)
        REFERENCES transactions(transaction_id)
);

-- AUDIT LOGS
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    alert_id INT NOT NULL,
    action_taken VARCHAR(100),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reviewed_by VARCHAR(50),
    CONSTRAINT fk_alert FOREIGN KEY (alert_id)
        REFERENCES fraud_alerts(alert_id)
);

-- RAW TRANSACTIONS (STAGING)
CREATE TABLE transactions_raw (
    raw_id BIGSERIAL PRIMARY KEY,
    time_seconds BIGINT,
    amount NUMERIC(12,2),
    class INT
);

-- INDEXES
CREATE INDEX idx_txn_time ON transactions(transaction_time);
CREATE INDEX idx_txn_account ON transactions(account_id);
CREATE INDEX idx_txn_amount ON transactions(amount);
