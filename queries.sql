#1 NAMES OF CUSTOMERS WITH LOAN MORE THAN 200000 RS

SELECT c.name, l.loan_amount
FROM customers c
JOIN loans l ON c.customer_id=l.customer_id
WHERE loan_amount>=200000;

#2 TOP 3 CUSTOMERS WITH HIGHEST ACCOUNT BALANCE

SELECT c.name, a.balance
FROM customers c
JOIN accounts a ON c.customer_id=a.customer_id
ORDER BY balance DESC
LIMIT 3;

#3 TOTAL BALANCE PER CITY

SELECT c.city,SUM(a.balance) AS total_balance
FROM customers c
JOIN accounts a ON c.customer_id=a.customer_id
GROUP BY city;

#4 CUSTOMERS WHO MADE MORE THAN 1 TRANSACTION

SELECT a.account_id, COUNT(t.transaction_id) AS tras_no
FROM accounts a
JOIN transactions t ON a.account_id=t.account_id
GROUP BY a.account_id
HAVING COUNT(t.transaction_id)>1;

#5 TOP 2 CUSTOMERS OF EACH CITY BASED ON BALANCE


SELECT *
FROM
(SELECT c.name,c.city,a.balance,
RANK() OVER (PARTITION BY c.city ORDER BY a.balance DESC)AS rnk
FROM customers c
JOIN accounts a
ON c.customer_id=a.customer_id)t
WHERE rnk <=2;

# BANKING ANALYSIS
#6 CUSTOMERS WITH BALANCE MORE THAN 90000 RS
USE bankingdb;

SELECT c.name,a.balance
FROM customers c
JOIN accounts a ON c.customer_id=a.customer_id
WHERE balance >= 90000;

#7 MONTHLY TRANSACTION TRENDS

SELECT
MONTH(transaction_date)AS month,
SUM(amount) AS total_amount
FROM transactions
GROUP BY MONTH(transaction_date);

INSERT INTO Transactions VALUES
(3001,1001,8000,'debit','2024-02-05'),
(3002,1002,15000,'credit','2024-02-10'),
(3003,1003,12000,'debit','2024-03-12'),
(3004,1004,20000,'credit','2024-03-18'),
(3005,1005,18000,'debit','2024-04-02'),
(3006,1006,22000,'credit','2024-04-15');


SELECT 
MONTH(transaction_date) AS month,
SUM(amount) AS total_amount
FROM transactions
GROUP BY MONTH(transaction_date)
ORDER BY month;

#8 SUSPICIOUS TRANSACTIONS ( FRAUD LOFIC)

# CUSTOMERS WHOSE SINGLE TRANSACTION IS 2X HIGHER THAN THEIR AVERAGE

WITH avgtransaction AS (
SELECT account_id,AVG(amount) AS avg_amount
FROM transactions
GROUP BY account_id)
SELECT c.name,a.account_id,t.amount,at.avg_amount
FROM customers c
JOIN accounts a ON c.customer_id=a.customer_id
JOIN transactions t ON a.account_id=t.account_id
JOIN avgtransaction at ON t.account_id= at.account_id
WHERE t.amount>2*at.avg_amount;


# HIGH AMOUNT TRANSACTION 

SELECT * FROM transactions
WHERE amount>=30000 AND
transaction_type='debit';

# TOO MANY TRANSACTION IN SHORT TIME

SELECT account_id, COUNT(*) AS tran_no,transaction_date
FROM transactions
GROUP BY account_id,transaction_date
HAVING COUNT(*) >5;

#9 CUSTOMERS CATEGARISATION

SELECT c.name,a.balance,
CASE
WHEN a.balance > 90000 THEN 'HIGH'
WHEN a.balance BETWEEN 50000 AND 90000 THEN 'MEDIUM'
ELSE 'LOW'
END AS User_type
FROM customers c 
JOIN accounts a ON c.customer_id=a.customer_id;


#10 MONTHLY DEBIT VS CREDIT ANALYSIS

SELECT 
MONTH(transaction_date) AS month,
SUM(CASE WHEN transaction_type = 'debit' THEN amount ELSE 0 END) AS total_debit,
SUM(CASE WHEN transaction_type = 'credit' THEN amount ELSE 0 END) AS total_credit
FROM transactions
GROUP BY MONTH(transaction_date);

#11 CUSTOMERS WITH NO TRANSACTION HISTORY

SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN accounts a ON c.customer_id = a.customer_id
LEFT JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_id IS NULL;


#12  LOAN APPROVAL RATE

SELECT loan_status,
COUNT(*) AS total
FROM loans
GROUP BY loan_status;

