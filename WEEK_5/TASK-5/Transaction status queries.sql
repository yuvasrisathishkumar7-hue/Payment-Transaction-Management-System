
-- 5. TRANSACTION STATUS QUERIES

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: DISPLAY ALL SUCCESSFUL PAYMENTS
SELECT *
FROM Payment
WHERE Payment_Status = 'Success';

-- STEP 3: DISPLAY ALL FAILED TRANSACTIONS
SELECT *
FROM Payment
WHERE Payment_Status = 'Failed';

-- STEP 4: COUNT TOTAL SUCCESSFUL AND FAILED PAYMENTS
SELECT
    SUM(Payment_Status = 'Success') AS Total_Successful_Payments,
    SUM(Payment_Status = 'Failed') AS Total_Failed_Payments
FROM Payment;

-- STEP 5: UPDATE FAILED PAYMENT AFTER RETRY
UPDATE Payment
SET Payment_Status = 'Success'
WHERE Payment_ID = 'P102'
AND Payment_Status = 'Failed';

-- STEP 6: VERIFY UPDATED PAYMENT STATUS
SELECT *
FROM Payment
WHERE Payment_ID = 'P102';

-- STEP 7: IDENTIFY PENDING TRANSACTIONS
SELECT *
FROM Payment
WHERE Payment_Status = 'Pending';
