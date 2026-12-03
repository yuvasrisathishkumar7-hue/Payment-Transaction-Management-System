
-- 1. PAYMENT TABLE DESIGN

-- STEP 1: SELECT DATABASE
USE ecommerce_data_base;

-- STEP 2: DROP EXISTING PAYMENT TABLE
DROP TABLE IF EXISTS Payment;

-- STEP 3: CREATE PAYMENT TABLE
CREATE TABLE Payment (
    Payment_ID VARCHAR(10) PRIMARY KEY,
    Order_ID INT NOT NULL UNIQUE,
    Payment_Date DATE NOT NULL,
    Payment_Mode VARCHAR(30) NOT NULL,
    Payment_Status VARCHAR(20) NOT NULL,
    Transaction_Amount DECIMAL(10,2) NOT NULL,

    -- FOREIGN KEY CONSTRAINT
    CONSTRAINT fk_payment_order
    FOREIGN KEY (Order_ID)
    REFERENCES Orders(Order_ID)
    ON UPDATE CASCADE
    ON DELETE RESTRICT,

    -- CHECK CONSTRAINTS
    CONSTRAINT chk_payment_amount
    CHECK (Transaction_Amount > 0),

    CONSTRAINT chk_payment_mode
    CHECK (Payment_Mode IN (
        'UPI',
        'Credit Card',
        'Debit Card',
        'Net Banking',
        'Cash on Delivery'
    )),

    CONSTRAINT chk_payment_status
    CHECK (Payment_Status IN (
        'Success',
        'Failed',
        'Pending'
    ))
);

-- STEP 4: VIEW PAYMENT TABLE STRUCTURE
DESC Payment;

-- STEP 5: DISPLAY TABLE CREATION DETAILS
SHOW CREATE TABLE Payment;

-- STEP 6: VERIFY PAYMENT TABLE
SELECT * FROM Payment;
