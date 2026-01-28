from sqlalchemy import create_engine

engine = create_engine(
   "postgresql://<username>:<password>@localhost:5432/fraud_risk_db"
)

with engine.connect() as conn:
    print("Connected to PostgreSQL successfully")
