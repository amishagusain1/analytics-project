# Credit Card Fraud & Dispute Resolution Analytics

## 📌 Project Overview
This project provides an end-to-end data analytics solution for banking operations, specifically handling credit card disputes. By querying a data layer (`staging_credit_card_disputes`), a specialized view named `v_fraud_dispute_analytics` was created using custom conditional logic to classify dispute resolution times based on geographical and fraud risk factors. This structural view was then utilized to power an interactive operations dashboard.

## 🛠️ Tech Stack & Database Architecture
* **Database Language:** SQL (PostgreSQL / SQL Server)
* **Business Intelligence Tool:** Power BI Desktop
* **Data Transformation Concept:** View Creation, Conditional Logic (`CASE` statement), Data Type Management (`numeric`, `character varying`).

---

## 💻 Data Transformation & SQL Logic
The core business logic of this project relies on classifying case resolution deadlines. A custom `CASE WHEN` statement tracks the severity and complexity of each case file:

```sql
-- Logic implemented to define case resolution deadlines
CASE 
    WHEN is_fraud = 1 AND state IN ('CA', 'NY') THEN 14
    WHEN is_fraud = 1 THEN 7
    ELSE 2
END AS resolution_time_days
FROM staging_credit_card_disputes;
