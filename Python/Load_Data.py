import pandas as pd
from sqlalchemy import create_engine

# 🔹 Database connection (same as test_connection.py)
engine = create_engine(
   "postgresql://<username>:<password>@localhost:5432/fraud_risk_db"
)

# 🔹 Load Kaggle CSV
df = pd.read_csv("data/creditcard.csv")

# 🔹 Keep only required columns
df = df[['Time', 'Amount', 'Class']]

# 🔹 Rename columns to match staging table
df.rename(columns={
    'Time': 'time_seconds',
    'Amount': 'amount',
    'Class': 'class'
}, inplace=True)

# 🔹 Load into PostgreSQL staging table
df.to_sql(
    name='transactions_raw',
    con=engine,
    schema='fraud_core',
    if_exists='append',
    index=False,
    method='multi'
)

print("✅ Dataset loaded into fraud_core.transactions_raw successfully")
print("Rows inserted:", len(df))

