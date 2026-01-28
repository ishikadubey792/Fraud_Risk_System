-- ============================================
-- Analytics & Reporting Queries
-- ============================================

-- Total Alerts
SELECT COUNT(*) AS total_alerts
FROM fraud_core.fraud_alerts;

-- Alert Status Distribution
SELECT alert_status, COUNT(*)
FROM fraud_core.fraud_alerts
GROUP BY alert_status;

-- High-Risk Users
SELECT
    u.user_id,
    u.full_name,
    COUNT(f.alert_id) AS alert_count
FROM fraud_core.fraud_alerts f
JOIN fraud_core.transactions t ON f.transaction_id = t.transaction_id
JOIN fraud_core.accounts a ON t.account_id = a.account_id
JOIN fraud_core.users u ON a.user_id = u.user_id
GROUP BY u.user_id, u.full_name
ORDER BY alert_count DESC
LIMIT 10;

-- High-Risk Merchants
SELECT
    m.merchant_name,
    COUNT(f.alert_id) AS fraud_cases
FROM fraud_core.fraud_alerts f
JOIN fraud_core.transactions t ON f.transaction_id = t.transaction_id
JOIN fraud_core.merchants m ON t.merchant_id = m.merchant_id
GROUP BY m.merchant_name
ORDER BY fraud_cases DESC
LIMIT 10;

-- Fraud Trends Over Time
SELECT
    DATE(detected_at) AS alert_date,
    COUNT(*) AS fraud_count
FROM fraud_core.fraud_alerts
GROUP BY alert_date
ORDER BY alert_date;
