# E-COMMERCE ORDER MANAGEMENT DATABASE SYSTEM

## WEEK 5: PAYMENT MANAGEMENT AND ANALYSIS

## PROJECT OVERVIEW

The **E-Commerce Order Management Database System** is designed to organize and manage important information in an e-commerce environment. This project focuses on the **Payment Management and Analysis Module** and covers payment table design, establishing relationships between orders and payments, storing payment details, managing successful and failed transactions, and generating payment analysis reports using SQL queries.

The module helps maintain customer payment information, monitor transaction statuses, analyze payment methods, calculate revenue, and retrieve customer payment history.

## OBJECTIVES

- Design a Payment table to store customer payment transaction details.
- Establish a one-to-one relationship between the Orders and Payment tables.
- Connect payment records with their corresponding orders using Order_ID.
- Store payment details using different payment methods.
- Support UPI, Credit Card, Debit Card, Net Banking, and Cash on Delivery.
- Insert payment records into the Payment table.
- Display all payment records.
- Retrieve payment details using Payment_ID and Order_ID.
- Display successful payment transactions.
- Identify failed and pending transactions.
- Count the total number of successful and failed payments.
- Update failed payment transactions after retry.
- Analyze the number of transactions using different payment methods.
- Identify the most preferred payment method.
- Calculate total successful revenue.
- Generate revenue reports based on payment methods.
- Calculate the average transaction amount.
- Generate customer payment history reports.
- Verify database operations through SQL execution results.

## ENTITIES IDENTIFIED

The following entities are used for the Week 5 Payment Management and Analysis Module:

- **Customer**
- **Orders**
- **Payment**

These tables are connected through primary key and foreign key relationships to maintain payment information and generate meaningful reports. The existing Customer and Orders tables are reused, and the Payment table is introduced for payment transaction management.

## CUSTOMER TABLE

The Customer table stores customer information used to identify customers associated with payment transactions.

| **Field Name** | **Description** |
|---|---|
| Customer_ID | Unique identifier for each customer |
| Customer_Name | Name of the customer |

## ORDERS TABLE

The Orders table stores information about customer orders and connects payment records with their corresponding payments.

| **Field Name** | **Data Type** | **Constraint** |
|---|---|---|
| Order_ID | INT | PRIMARY KEY |
| Customer_ID | INT | FOREIGN KEY, NOT NULL |
| Order_Date | DATE | NOT NULL |
| Total_Amount | DECIMAL(10,2) | NOT NULL, CHECK |
| Order_Status | VARCHAR(20) | NOT NULL, CHECK |

## PAYMENT TABLE

The Payment table stores customer payment transaction details, including payment methods, transaction amounts, and payment statuses.

| **Field Name** | **Data Type** | **Constraint** |
|---|---|---|
| Payment_ID | VARCHAR(10) | PRIMARY KEY |
| Order_ID | INT | FOREIGN KEY, NOT NULL, UNIQUE |
| Payment_Date | DATE | NOT NULL |
| Payment_Mode | VARCHAR(30) | NOT NULL, CHECK |
| Payment_Status | VARCHAR(20) | NOT NULL, CHECK |
| Transaction_Amount | DECIMAL(10,2) | NOT NULL, CHECK |

## DATABASE CONSTRAINTS

The Payment table uses the following constraints to maintain data accuracy and consistency:

- **PRIMARY KEY** – Uniquely identifies each payment using Payment_ID.
- **FOREIGN KEY** – Connects the Payment table with the Orders table using Order_ID.
- **UNIQUE** – Ensures that each order has only one payment record.
- **NOT NULL** – Ensures that important payment attributes contain values.
- **CHECK** – Ensures that the transaction amount is greater than zero.
- **CHECK** – Restricts payment modes to UPI, Credit Card, Debit Card, Net Banking, and Cash on Delivery.
- **CHECK** – Restricts payment statuses to Success, Failed, and Pending.

## DATABASE OPERATIONS

The project implements the following SQL operations for payment management and analysis:

- **CREATE TABLE** – Creates the Payment table with appropriate attributes and constraints.
- **PRIMARY KEY** – Uniquely identifies each payment record.
- **FOREIGN KEY** – Establishes the relationship between Orders and Payment.
- **UNIQUE** – Maintains the one-to-one relationship between orders and payments.
- **INSERT** – Adds payment records into the Payment table.
- **SELECT** – Retrieves payment transaction details.
- **WHERE** – Filters payment records based on Payment_ID, Order_ID, or Payment_Status.
- **UPDATE** – Changes failed payment status after a successful retry.
- **COUNT()** – Calculates the number of payment transactions.
- **SUM()** – Calculates total successful revenue and revenue by payment method.
- **AVG()** – Calculates the average transaction amount.
- **GROUP BY** – Groups payment records based on payment methods.
- **ORDER BY** – Sorts payment records based on transaction dates.
- **JOIN** – Combines Customer, Orders, and Payment records to generate customer payment history.

## SQL SCRIPT

The SQL script is organized into the following execution tasks:

1. Payment Table Design.
2. Establish Relationships Between Orders and Payment.
3. Store Payment Details.
4. Manage Successful and Failed Transactions.
5. Analyze Payment Methods Used by Customers.
6. Generate Payment Analysis Reports.
7. Verify Payment Records.

## PAYMENT TABLE DESIGN

The Payment table is designed to store and maintain customer payment transaction information. It includes Payment_ID, Order_ID, Payment_Date, Payment_Mode, Payment_Status, and Transaction_Amount.

The Payment_ID attribute acts as the primary key, while Order_ID acts as a foreign key referencing the Orders table. A UNIQUE constraint on Order_ID ensures that each order is associated with only one payment record.

## ESTABLISH RELATIONSHIPS

The Payment table is connected to the existing Orders table through the Order_ID attribute.

The relationship is established as follows:

- **Orders – Payment:** One order is associated with one payment record, and each payment record belongs to one order.

This one-to-one relationship helps maintain data consistency and prevents multiple payment records from being associated with the same order.

## STORE PAYMENT DETAILS

The project stores customer payment information using different payment methods:

- UPI
- Credit Card
- Debit Card
- Net Banking
- Cash on Delivery

Payment records are inserted into the Payment table using INSERT statements. Payment details are retrieved using SELECT queries, WHERE conditions, and ORDER BY clauses.

## PAYMENT TRANSACTION MANAGEMENT

The project manages payment transactions based on their status.

The following operations are performed:

- Display all successful payment transactions.
- Identify failed payment transactions.
- Count successful and failed payments.
- Update failed payment transactions after retry.
- Identify pending transactions.

The UPDATE statement is used to change the payment status from Failed to Success after a successful retry. These operations help maintain updated payment transaction information.

## PAYMENT ANALYSIS REPORTS

The project generates three important payment analysis reports.

### PAYMENT MODE ANALYSIS

The Payment Mode Analysis Report identifies customer payment preferences.

The report includes:

- Number of transactions using UPI.
- Number of card payments.
- Total transactions for each payment method.
- Most preferred payment method.

The COUNT() function and GROUP BY clause are used to analyze the number of transactions for each payment mode.

### REVENUE ANALYSIS

The Revenue Analysis Report calculates the revenue generated through successful payment transactions.

The report includes:

- Total successful revenue.
- Revenue generated by each payment method.
- Average transaction amount.

The SUM() function is used to calculate total revenue, while the AVG() function calculates the average transaction amount. Failed and pending payments are excluded from successful revenue calculations.

### CUSTOMER PAYMENT HISTORY

The Customer Payment History Report displays customer payment information by combining the Customer, Orders, and Payment tables using JOIN operations.

The report displays:

- Customer name.
- Order ID.
- Payment mode.
- Transaction amount.
- Payment status.

This report helps track customer payment activities and retrieve payment information associated with each order.

## DATABASE RECORD VERIFICATION

The following SQL queries are used to display and verify the records stored in the Payment table:

```sql
SELECT * FROM Payment;

DESC Payment;
```

The first query displays all payment records, while the second query displays the structure of the Payment table.

These queries help verify the stored payment information and table structure.

## OUTPUT VERIFICATION

The SQL queries were executed, and the corresponding output screenshots are included in the project report.

The outputs help verify Payment table creation, relationship establishment, payment record insertion, transaction status management, payment mode analysis, revenue calculations, and customer payment history.

## ER DIAGRAM

The ER diagram represents the relationships between the Customer, Orders, Order_Details, Product, and Payment tables.

The Payment entity is added to the existing E-Commerce Order Management Database System.

- **Customer – Orders:** One customer can place multiple orders.
- **Orders – Order_Details:** One order can contain multiple order detail records.
- **Product – Order_Details:** One product can appear in multiple order detail records.
- **Orders – Payment:** One order is associated with one payment record.

The Payment table is connected to the Orders table through the Order_ID foreign key. These relationships help maintain data consistency and support efficient payment management.

## CONCLUSION

The project establishes a structured **Payment Management and Analysis Module** for the E-Commerce Order Management Database System. It covers Payment table design, establishing relationships, storing payment details, managing successful and failed transactions, and generating payment analysis reports.

SQL constraints, INSERT, SELECT, UPDATE, JOIN operations, aggregate functions, and grouping are used to manage and analyze payment information. The module helps track customer transactions, identify payment preferences, calculate successful revenue, and retrieve customer payment history. The execution results are verified through the corresponding screenshots included in the project report.
