# FinTech Indexing Strategy (SQL Server)

## Overview

This project demonstrates how to design and implement optimized indexing strategies for a FinTech (Banking) platform.
It focuses on improving performance for high-frequency transactions, fraud detection, and real-time reporting systems.

---

## Problem Statement

The system suffers from:

* Slow transaction lookups
* Delayed fraud detection
* High latency in reporting dashboards

The objective is to improve performance using appropriate indexing techniques based on query patterns.

---

## Database Schema

### Tables

**Transactions**

* TxnID (Primary Key)
* AccountID (Foreign Key)
* Amount
* TxnDate
* Status
* MerchantName

**Accounts**

* AccountID (Primary Key)
* CustomerID (Foreign Key)
* AccountType
* Balance

**Customers**

* CustomerID (Primary Key)
* Name
* City
* RiskScore

**FraudLogs**

* LogID (Primary Key)
* TxnID (Foreign Key)
* RiskFlag
* CreatedDate

---

## Indexing Strategies

| Use Case               | Query Pattern                  | Index Type    | Columns                 |
| ---------------------- | ------------------------------ | ------------- | ----------------------- |
| Transaction lookup     | WHERE AccountID = ?            | Non-Clustered | AccountID               |
| Latest transactions    | ORDER BY TxnDate DESC          | Clustered     | TxnDate                 |
| Unique transactions    | PRIMARY KEY                    | Unique (PK)   | TxnID                   |
| Multi-condition filter | WHERE AccountID AND Status     | Composite     | (AccountID, Status)     |
| Failed transactions    | WHERE Status = 'FAILED'        | Filtered      | Status                  |
| Merchant search        | LIKE '%text%'                  | Full-Text     | MerchantName            |
| Aggregation            | SUM, AVG                       | Columnstore   | Amount, TxnDate         |
| Fraud risk check       | WHERE CustomerID AND RiskScore | Composite     | (CustomerID, RiskScore) |
| Join optimization      | JOIN on TxnID                  | Non-Clustered | TxnID                   |
| Recent fraud logs      | WHERE CreatedDate > ?          | Clustered     | CreatedDate             |

---

## Key Concepts

* Clustered index defines physical data order (only one per table)
* Non-clustered indexes improve lookup and filtering performance
* Composite indexes optimize multi-column queries
* Filtered indexes reduce index size for specific conditions
* Columnstore indexes improve analytical query performance
* Full-text indexes optimize text-based search queries

---

## Sample Queries

```sql
-- Fetch transactions by AccountID
SELECT * FROM Transactions WHERE AccountID = 101;

-- Latest transactions
SELECT * FROM Transactions ORDER BY TxnDate DESC;

-- Failed transactions
SELECT * FROM Transactions WHERE Status = 'FAILED';

-- Aggregation
SELECT SUM(Amount), AVG(Amount) FROM Transactions;

-- Fraud join
SELECT T.*, F.RiskFlag
FROM Transactions T
JOIN FraudLogs F ON T.TxnID = F.TxnID;
```

---

## Setup Instructions

1. Create the database
2. Create tables with proper constraints
3. Insert sample data
4. Apply indexing strategies
5. Execute queries to observe performance improvements

---

## Notes

* Only one clustered index is allowed per table
* Primary key is clustered by default unless specified otherwise
* Indexing improves performance but adds storage and write overhead
* Full-text indexing may require additional SQL Server configuration

---

## Conclusion

This project demonstrates how selecting the right indexing strategy based on query patterns significantly improves database performance in real-world FinTech systems.
