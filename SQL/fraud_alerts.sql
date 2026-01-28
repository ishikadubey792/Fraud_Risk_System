-- ============================================
-- Fraud Alerts & Audit Workflow
-- ============================================

-- Generate Fraud Alerts
INSERT INTO fraud_core.fraud_alerts (
    transaction_id,
    risk_score,
    fraud_type,
    alert_status
)
SELECT
    transaction_id,
    total_risk_score,
    'RULE_BASED',
    'OPEN'
FROM vw_risk_score
WHERE total_risk_score >= 45;

-- Assign Severity
UPDATE fraud_core.fraud_alerts
SET severity = CASE
    WHEN risk_score >= 50 THEN 'HIGH'
    WHEN risk_score >= 40 THEN 'MEDIUM'
    ELSE 'LOW'
END;

-- Review Workflow
UPDATE fraud_core.fraud_alerts
SET alert_status = 'UNDER_REVIEW'
WHERE alert_id IN (
    SELECT alert_id
    FROM fraud_core.fraud_alerts
    WHERE alert_status = 'OPEN'
    ORDER BY risk_score DESC
    LIMIT 10
);

UPDATE fraud_core.fraud_alerts
SET alert_status = 'CONFIRMED_FRAUD'
WHERE alert_status = 'UNDER_REVIEW'
AND risk_score >= 50;

UPDATE fraud_core.fraud_alerts
SET alert_status = 'FALSE_POSITIVE'
WHERE alert_status = 'UNDER_REVIEW'
AND risk_score < 50;

UPDATE fraud_core.fraud_alerts
SET alert_status = 'CLOSED'
WHERE alert_status IN ('CONFIRMED_FRAUD','FALSE_POSITIVE');

-- Audit Logging
INSERT INTO fraud_core.audit_logs (
    alert_id,
    action_taken,
    action_time,
    reviewed_by
)
SELECT
    alert_id,
    alert_status,
    NOW(),
    'fraud_analyst_1'
FROM fraud_core.fraud_alerts
WHERE alert_status = 'CLOSED';
