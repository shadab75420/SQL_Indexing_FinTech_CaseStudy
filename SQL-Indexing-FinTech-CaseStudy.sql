CREATE DATABASE FinTechDB;
USE FinTechDB;

-- Customers
CREATE TABLE Customers(
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    City VARCHAR(50),
    RiskScore INT
);

-- Accounts
CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(50),
    Balance DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Transactions (IMPORTANT DESIGN)
CREATE TABLE Transactions (
    TxnID INT PRIMARY KEY NONCLUSTERED,
    AccountID INT,
    Amount DECIMAL(12,2),
    TxnDate DATETIME,
    Status VARCHAR(20),
    MerchantName VARCHAR(100),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

-- FraudLogs
CREATE TABLE FraudLogs (
    LogID INT PRIMARY KEY,
    TxnID INT,
    RiskFlag VARCHAR(20),
    CreatedDate DATETIME,
    FOREIGN KEY (TxnID) REFERENCES Transactions(TxnID)
);

-- Customers
INSERT INTO Customers VALUES
(1, 'Rahul Sharma', 'Delhi', 80),
(2, 'Amit Verma', 'Mumbai', 40),
(3, 'Neha Singh', 'Patna', 90);

-- Accounts
INSERT INTO Accounts VALUES
(101, 1, 'Savings', 50000),
(102, 2, 'Current', 120000),
(103, 3, 'Savings', 30000);

-- Transactions
INSERT INTO Transactions VALUES
(1001, 101, 2000, '2026-05-01', 'SUCCESS', 'Amazon'),
(1002, 101, 5000, '2026-05-02', 'FAILED', 'Flipkart'),
(1003, 102, 10000, '2026-05-03', 'SUCCESS', 'Paytm'),
(1004, 103, 7000, '2026-05-04', 'FAILED', 'Amazon'),
(1005, 101, 3000, '2026-05-05', 'SUCCESS', 'Swiggy');

-- FraudLogs
INSERT INTO FraudLogs VALUES
(1, 1002, 'HIGH', '2026-05-02'),
(2, 1004, 'MEDIUM', '2026-05-04');

-- US1
CREATE NONCLUSTERED INDEX idx_txn_account
ON Transactions(AccountID);

-- US2 (Clustered index n)
CREATE CLUSTERED INDEX idx_txn_date
ON Transactions(TxnDate DESC);

-- US4
CREATE INDEX idx_txn_acc_status
ON Transactions(AccountID, Status);

-- US5
CREATE INDEX idx_failed_txn
ON Transactions(Status)
WHERE Status = 'FAILED';

-- US7
CREATE COLUMNSTORE INDEX idx_txn_columnstore
ON Transactions(Amount, TxnDate);

-- US8
CREATE INDEX idx_customer_risk
ON Customers(CustomerID, RiskScore);

-- US9
CREATE INDEX idx_fraud_txn
ON FraudLogs(TxnID);

-- US10
CREATE NONCLUSTERED INDEX idx_fraud_date
ON FraudLogs(CreatedDate);

-- US1
SELECT * FROM Transactions WHERE AccountID = 101;

-- US2
SELECT * FROM Transactions ORDER BY TxnDate DESC;

-- US4
SELECT * FROM Transactions WHERE AccountID = 101 AND Status = 'FAILED';

-- US5
SELECT * FROM Transactions WHERE Status = 'FAILED';

-- US7
SELECT SUM(Amount), AVG(Amount) FROM Transactions;

-- US8
SELECT * FROM Customers WHERE CustomerID = 1 AND RiskScore > 50;

-- US9
SELECT T.*, F.RiskFlag
FROM Transactions T
JOIN FraudLogs F ON T.TxnID = F.TxnID;

-- US10
SELECT * FROM FraudLogs WHERE CreatedDate > '2026-05-02';