
-- 6. PAYMENT ANALYSIS REPORTS

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;


-- REPORT 1: PAYMENT MODE ANALYSIS

-- STEP 2: COUNT PAYMENTS BY PAYMENT MODE
SELECT
    Payment_Mode,
    COUNT(*) AS Total_Transactions
FROM Payment
GROUP BY Payment_Mode;

-- STEP 3: COUNT UPI TRANSACTIONS
SELECT COUNT(*) AS Total_UPI_Transactions
FROM Payment
WHERE Payment_Mode = 'UPI';

-- STEP 4: COUNT CARD PAYMENTS
SELECT COUNT(*) AS Total_Card_Payments
FROM Payment
WHERE Payment_Mode IN ('Credit Card', 'Debit Card');

-- STEP 5: FIND MOST PREFERRED PAYMENT METHOD
SELECT
    Payment_Mode,
    COUNT(*) AS Total_Transactions
FROM Payment
GROUP BY Payment_Mode
ORDER BY Total_Transactions DESC
LIMIT 1;


-- REPORT 2: REVENUE ANALYSIS

-- STEP 6: CALCULATE TOTAL SUCCESSFUL REVENUE
SELECT
    SUM(Transaction_Amount) AS Total_Revenue
FROM Payment
WHERE Payment_Status = 'Success';

-- STEP 7: CALCULATE REVENUE BY PAYMENT METHOD
SELECT
    Payment_Mode,
    SUM(Transaction_Amount) AS Total_Revenue
FROM Payment
WHERE Payment_Status = 'Success'
GROUP BY Payment_Mode;

-- STEP 8: CALCULATE AVERAGE TRANSACTION AMOUNT
SELECT
    AVG(Transaction_Amount) AS Average_Transaction_Amount
FROM Payment;


-- REPORT 3: CUSTOMER PAYMENT HISTORY

-- STEP 9: DISPLAY CUSTOMER PAYMENT HISTORY
SELECT
    C.Customer_Name,
    O.Order_ID,
    P.Payment_Mode,
    P.Transaction_Amount,
    P.Payment_Status
FROM Customer C
JOIN Orders O
    ON C.Customer_ID = O.Customer_ID
JOIN Payment P
    ON O.Order_ID = P.Order_ID
ORDER BY O.Order_ID;
