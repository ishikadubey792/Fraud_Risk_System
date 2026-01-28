-- ============================================
-- Risk Scoring Logic
-- ============================================

CREATE OR REPLACE VIEW vw_risk_score AS
SELECT
    t.transaction_id,

    CASE WHEN v.txn_count_10min > 5 THEN 30 ELSE 0 END AS velocity_score,
    CASE WHEN a.high_amount_flag = 1 THEN 25 ELSE 0 END AS amount_score,
    CASE WHEN m.risky_merchant_flag = 1 THEN 20 ELSE 0 END AS merchant_score,
    CASE WHEN g.geo_change_flag = 1 THEN 15 ELSE 0 END AS geo_score,

    (
        CASE WHEN v.txn_count_10min > 5 THEN 30 ELSE 0 END +
        CASE WHEN a.high_amount_flag = 1 THEN 25 ELSE 0 END +
        CASE WHEN m.risky_merchant_flag = 1 THEN 20 ELSE 0 END +
        CASE WHEN g.geo_change_flag = 1 THEN 15 ELSE 0 END
    ) AS total_risk_score

FROM fraud_core.transactions t
LEFT JOIN vw_velocity_risk v ON t.transaction_id = v.transaction_id
LEFT JOIN vw_amount_risk a ON t.transaction_id = a.transaction_id
LEFT JOIN vw_merchant_risk m ON t.transaction_id = m.transaction_id
LEFT JOIN vw_geo_risk g ON t.transaction_id = g.transaction_id;
