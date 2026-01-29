# Fraud Risk Detection & Analytics System (SQL + Python)

## 📌 Project Overview
This project implements an end-to-end **Fraud Risk Detection and Analytics System** using **PostgreSQL and Python**.  
It detects suspicious transactions using rule-based logic, generates fraud alerts, maintains audit logs, and visualizes fraud insights through Python dashboards.

The system is designed to closely resemble **real-world banking / fintech fraud monitoring workflows**.

---

## 🛠️ Tech Stack
- **Database**: PostgreSQL  
- **Query Language**: SQL (CTEs, Window Functions, Views)  
- **Programming**: Python  
- **Libraries**: pandas, SQLAlchemy, psycopg2, matplotlib  
- **Tools**: pgAdmin, VS Code, GitHub  

---

## 🗂️ Project Structure
```
Fraud_Risk_System/
│
├── Diagrams/
│ ├── ER_Diagram.PNG
│ └── Flowchart.PNG
│
├── SQL/
│ ├── Schema.sql
│ ├── fraud_rules.sql
│ ├── risk_scoring.sql
│ ├── fraud_alerts.sql
│ └── analytics_query.sql
│
├── Python/
│ ├── test_connection.py
│ ├── load_data.py
│ └── dashboard_analytics.py
│
├── Data/
│ └── creditcard.csv (not included in repo due to size limits)
│
├── requirements.txt
├── README.md
└── .gitignore
```
---


---

## 🧩 System Design

### 🔹 ER Diagram
Shows a normalized database design including users, accounts, transactions, fraud alerts, and audit logs.

### 🔹 Flowchart
Illustrates the complete fraud detection pipeline:  
**Data ingestion → Fraud rules → Risk scoring → Alerts → Review → Audit logging → Analytics & Dashboard**

---

## 🚨 Fraud Detection Logic
Multiple risk indicators are evaluated using SQL:

- **Velocity Risk**: Too many transactions in a short time window  
- **High Amount Anomaly**: Transaction deviates from user’s normal behavior  
- **Risky Merchant**: Transactions involving high-risk merchants  
- **Geo-location Change**: Sudden country change for the same account  

Each rule contributes weighted points to a **composite risk score**.

---

## ⚠️ Fraud Alert Generation
- Transactions with risk score ≥ threshold are flagged  
- Alerts are classified by severity (**LOW / MEDIUM / HIGH**)  
- Alert lifecycle:  
  `OPEN → UNDER_REVIEW → CONFIRMED_FRAUD / FALSE_POSITIVE → CLOSED`  
- All actions are recorded in **audit_logs** for compliance and traceability  

---

## 📊 Analytics & Dashboard (Python)
SQL analytics are visualized using Python to provide insights such as:

- Total fraud alerts  
- Alert status & severity distribution  
- Fraud alerts over time  
- Top high-risk users  
- Top high-risk merchants  

Visualizations are generated using **matplotlib**.

---

## 📂 Dataset Information
The dataset used for this project (`creditcard.csv`) is **not included in the repository** due to GitHub file size limitations.

You can download the dataset from publicly available sources (for example, the **Credit Card Fraud Dataset on Kaggle**) and place it inside the `Data/` directory before running the project.

This approach follows **industry best practices** for handling large datasets in version-controlled projects.

---

## ▶️ How to Run the Project

### 1️⃣ Database Setup
- Run `Schema.sql` to create schema and tables  
- Execute SQL files in order:
  - `fraud_rules.sql`
  - `risk_scoring.sql`
  - `fraud_alerts.sql`

### 2️⃣ Python Setup
Install dependencies:
```bash
pip install -r requirements.txt

