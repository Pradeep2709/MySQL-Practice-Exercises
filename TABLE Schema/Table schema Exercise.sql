
-- Database Creation

DROP DATABASE IF EXISTS Shopping_Management;
CREATE DATABASE Shopping_Management;
USE Shopping_Management;

-- Table Creation

CREATE TABLE Customers (
    Customer_id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Phone_Number VARCHAR(10) NOT NULL UNIQUE
        CHECK (Phone_Number REGEXP '^[0-9]{10}$'),
    Age INT CHECK (Age > 0),
    Gender VARCHAR(10) CHECK (Gender IN ('Male', 'Female', 'Other')),
    Country VARCHAR(50) DEFAULT 'India',
    City VARCHAR(50) NOT NULL,
    Pincode CHAR(6) DEFAULT '201301'
        CHECK (Pincode IS NULL OR Pincode REGEXP '^[0-9]{6}$'),
    Registration_Date DATE DEFAULT (CURRENT_DATE),
    Registration_Time TIME DEFAULT (CURRENT_TIME),
    Created_At DATETIME DEFAULT CURRENT_TIMESTAMP,
    Address VARCHAR(250),
    Customer_Status VARCHAR(10) NOT NULL DEFAULT 'Active'
        CHECK (Customer_Status IN ('Active', 'Inactive', 'Blocked')),
    Customer_Notes VARCHAR(1000)
);

CREATE TABLE orders (
    Order_Id INT AUTO_INCREMENT PRIMARY KEY,
    Customer_Id INT NOT NULL,
    Order_Date DATE DEFAULT (CURRENT_DATE),
    Order_Amount DECIMAL(10, 2) NOT NULL,
    Order_Status VARCHAR(15) NOT NULL DEFAULT 'Pending'
        CHECK (Order_Status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    Payment_Method VARCHAR(15)
        CHECK (Payment_Method IN ('Cash', 'Card', 'UPI', 'Net Banking')),
    Payment_Status ENUM('Pending', 'Paid', 'Failed') DEFAULT 'Pending',
    Shipping_Address VARCHAR(250) NOT NULL,
    Delivery_Pincode CHAR(6) NULL,
    Quantity INT NOT NULL,
    Discount_Amount DECIMAL(10, 2) DEFAULT 0.00,
    Delivery_Date DATE NULL,
    `Created At` DATETIME DEFAULT CURRENT_TIMESTAMP,
    Tracking_Number VARCHAR(30) NULL UNIQUE,
    Delivery_Status ENUM('Not Dispatched', 'In Transit', 'Delivered', 'Returned') DEFAULT 'Not Dispatched',
    Order_Notes VARCHAR(750) NULL,

    CONSTRAINT chk_orders_amount CHECK (Order_Amount >= 0),
    CONSTRAINT chk_orders_quantity CHECK (Quantity > 0),
    CONSTRAINT chk_orders_discount CHECK (Discount_Amount >= 0),
    CONSTRAINT chk_orders_pincode_len CHECK (Delivery_Pincode IS NULL OR CHAR_LENGTH(Delivery_Pincode) = 6),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (Customer_Id)
        REFERENCES customers(Customer_Id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;














