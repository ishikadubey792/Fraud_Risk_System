-- ============================================
-- Fraud Detection Rules
-- ============================================

-- Velocity Risk (Too many transactions in short time)
CREATE OR REPLACE VIEW vw_velocity_risk AS
SELECT
    transaction_id,
    account_id,
    transaction_time,
    COUNT(*) OVER (
        PARTITION BY account_id
        ORDER BY transaction_time
        RANGE BETWEEN INTERVAL '10 minutes' PRECEDING AND CURRENT ROW
    ) AS txn_count_10min
FROM fraud_core.transactions;

-- High Amount Anomaly
CREATE OR REPLACE VIEW vw_amount_risk AS
SELECT
    transaction_id,
    account_id,
    amount,
    AVG(amount) OVER (PARTITION BY account_id) AS avg_amount,
    CASE
        WHEN amount > 3 * AVG(amount) OVER (PARTITION BY account_id)
        THEN 1 ELSE 0
    END AS high_amount_flag
FROM fraud_core.transactions;

-- Risky Merchant Rule
CREATE OR REPLACE VIEW vw_merchant_risk AS
SELECT
    t.transaction_id,
    CASE
        WHEN m.risk_level = 'HIGH' THEN 1 ELSE 0
    END AS risky_merchant_flag
FROM fraud_core.transactions t
JOIN fraud_core.merchants m
ON t.merchant_id = m.merchant_id;

-- Geo-location Change Rule
CREATE OR REPLACE VIEW vw_geo_risk AS
SELECT
    t.transaction_id,
    t.account_id,
    l.country,
    LAG(l.country) OVER (
        PARTITION BY t.account_id
        ORDER BY t.transaction_time
    ) AS prev_country,
    CASE
        WHEN l.country <> LAG(l.country) OVER (
            PARTITION BY t.account_id
            ORDER BY t.transaction_time
        )
        THEN 1 ELSE 0
    END AS geo_change_flag
FROM fraud_core.transactions t
JOIN fraud_core.locations l
ON t.location_id = l.location_id;
