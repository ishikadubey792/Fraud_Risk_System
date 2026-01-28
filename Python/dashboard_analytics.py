import pandas as pd
from sqlalchemy import create_engine
import matplotlib.pyplot as plt

# Database connection
engine = create_engine(
    "postgresql://<username>:<password>@localhost:5432/fraud_risk_db"
)

# Test connection
df = pd.read_sql("SELECT 1;", engine)
print("Database connection successful!")

# ---------------- KPI: Total Alerts ----------------
query_total_alerts = """
SELECT COUNT(*) AS total_alerts
FROM fraud_core.fraud_alerts;
"""
df_total = pd.read_sql(query_total_alerts, engine)
print("Total Alerts:", df_total.iloc[0]["total_alerts"])

# ---------------- Alert Status Distribution ----------------
query_status = """
SELECT alert_status, COUNT(*) AS count
FROM fraud_core.fraud_alerts
GROUP BY alert_status;
"""
df_status = pd.read_sql(query_status, engine)
print("\nAlert Status Distribution:")
print(df_status)

plt.figure()
plt.bar(df_status["alert_status"], df_status["count"])
plt.title("Fraud Alerts by Status")
plt.xlabel("Alert Status")
plt.ylabel("Count")
plt.show()

# ---------------- Severity Distribution ----------------
query_severity = """
SELECT severity, COUNT(*) AS count
FROM fraud_core.fraud_alerts
GROUP BY severity;
"""
df_severity = pd.read_sql(query_severity, engine)

plt.figure()
plt.bar(df_severity["severity"], df_severity["count"])
plt.title("Fraud Alerts by Severity")
plt.xlabel("Severity")
plt.ylabel("Count")
plt.show()

# ---------------- Fraud Trend Over Time ----------------
query_trend = """
SELECT DATE(detected_at) AS alert_date, COUNT(*) AS fraud_count
FROM fraud_core.fraud_alerts
GROUP BY alert_date
ORDER BY alert_date;
"""
df_trend = pd.read_sql(query_trend, engine)

plt.figure()
plt.bar(df_trend["alert_date"].astype(str), df_trend["fraud_count"])
plt.title("Fraud Alerts Over Time")
plt.xlabel("Date")
plt.ylabel("Fraud Count")
plt.show()

# STEP 9.3: High-Risk Users & High-Risk Merchants

# ============================================================
# STEP 9.3.1: TOP 10 HIGH-RISK USERS
# ============================================================
# Business Question:
# Which users are generating the maximum number of fraud alerts?

query_high_risk_users = """
SELECT
    u.user_id,
    COUNT(f.alert_id) AS fraud_alerts
FROM fraud_core.fraud_alerts f
JOIN fraud_core.transactions t
    ON f.transaction_id = t.transaction_id
JOIN fraud_core.accounts a
    ON t.account_id = a.account_id
JOIN fraud_core.users u
    ON a.user_id = u.user_id
GROUP BY u.user_id
ORDER BY fraud_alerts DESC
LIMIT 10;
"""

# Execute SQL query and store result in DataFrame
df_users = pd.read_sql(query_high_risk_users, engine)

# Print output in terminal
print("\nTop 10 High-Risk Users:")
print(df_users)

# ---------------- Visualization: Bar Chart ----------------
plt.figure()
plt.bar(
    df_users["user_id"].astype(str),   # X-axis: User IDs
    df_users["fraud_alerts"]            # Y-axis: Alert count
)

plt.title("Top 10 High-Risk Users")
plt.xlabel("User ID")
plt.ylabel("Number of Fraud Alerts")
plt.tight_layout()
plt.show()


# ============================================================
# STEP 9.3.2: TOP 10 HIGH-RISK MERCHANTS
# ============================================================
# Business Question:
# Which merchants are most frequently associated with fraud alerts?

query_high_risk_merchants = """
SELECT
    m.merchant_name,
    COUNT(f.alert_id) AS fraud_alerts
FROM fraud_core.fraud_alerts f
JOIN fraud_core.transactions t
    ON f.transaction_id = t.transaction_id
JOIN fraud_core.merchants m
    ON t.merchant_id = m.merchant_id
GROUP BY m.merchant_name
ORDER BY fraud_alerts DESC
LIMIT 10;
"""

# Execute SQL query
df_merchants = pd.read_sql(query_high_risk_merchants, engine)

# Print output in terminal
print("\nTop 10 High-Risk Merchants:")
print(df_merchants)

# ---------------- Visualization: Horizontal Bar Chart ----------------
plt.figure()
plt.barh(
    df_merchants["merchant_name"],      # Y-axis: Merchant names
    df_merchants["fraud_alerts"]         # X-axis: Alert count
)

plt.title("Top 10 High-Risk Merchants")
plt.xlabel("Number of Fraud Alerts")
plt.ylabel("Merchant")
plt.gca().invert_yaxis()  # Highest fraud merchant on top
plt.tight_layout()
plt.show()


