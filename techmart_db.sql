DROP DATABASE IF EXISTS techmart_db;

CREATE DATABASE IF NOT EXISTS techmart_db;
USE techmart_db;

CREATE TABLE Customer (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Contact_Number VARCHAR(15),
    Email VARCHAR(100),
    Address VARCHAR(200),
    Customer_Type VARCHAR(30)
);

CREATE TABLE Product (
    Product_ID INT AUTO_INCREMENT PRIMARY KEY,
    Product_Name VARCHAR(100) NOT NULL,
    Brand VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2) NOT NULL,
    Specifications VARCHAR(200),
    CHECK (Price >= 0)
);

CREATE TABLE Warehouse (
    Warehouse_ID INT AUTO_INCREMENT PRIMARY KEY,
    Warehouse_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    Contact_Number VARCHAR(15),
    Capacity INT
);

CREATE TABLE Supplier (
    Supplier_ID INT AUTO_INCREMENT PRIMARY KEY,
    Supplier_Name VARCHAR(100) NOT NULL,
    Contact_Number VARCHAR(15),
    Email VARCHAR(100),
    Address VARCHAR(200)
);

CREATE TABLE Logistics_Provider (
    Provider_ID INT AUTO_INCREMENT PRIMARY KEY,
    Provider_Name VARCHAR(100),
    Contact_Number VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Customer_Order (
    Order_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Order_Date DATE,
    Order_Status VARCHAR(30),
    Delivery_Address VARCHAR(200),
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Customer_ID) REFERENCES Customer(Customer_ID)
);

CREATE TABLE Order_Item (
    Order_Item_ID INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(10,2),
    UNIQUE (Order_ID, Product_ID),
    FOREIGN KEY (Order_ID) REFERENCES Customer_Order(Order_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    CHECK (Quantity > 0)
);

CREATE TABLE Purchase (
    Purchase_ID INT AUTO_INCREMENT PRIMARY KEY,
    Supplier_ID INT NOT NULL,
    Purchase_Date DATE,
    Purchase_Status VARCHAR(30),
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Supplier_ID) REFERENCES Supplier(Supplier_ID)
);

CREATE TABLE Purchase_Item (
    Purchase_Item_ID INT AUTO_INCREMENT PRIMARY KEY,
    Purchase_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT,
    Unit_Cost DECIMAL(10,2),
    UNIQUE (Purchase_ID, Product_ID),
    FOREIGN KEY (Purchase_ID) REFERENCES Purchase(Purchase_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID)
);

CREATE TABLE Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Product_ID INT NOT NULL,
    Warehouse_ID INT NOT NULL,
    Available_Quantity INT NOT NULL DEFAULT 0,
    Reserved_Quantity INT DEFAULT 0,
    Reorder_Level INT NOT NULL,
    Last_Updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (Product_ID, Warehouse_ID),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    FOREIGN KEY (Warehouse_ID) REFERENCES Warehouse(Warehouse_ID),
    CHECK (Available_Quantity >= 0),
    CHECK (Reserved_Quantity >= 0),
    CHECK (Reorder_Level >= 0)
);

CREATE TABLE Stock_Transfer (
    Transfer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Product_ID INT NOT NULL,
    Source_Warehouse_ID INT NOT NULL,
    Destination_Warehouse_ID INT NOT NULL,
    Quantity INT NOT NULL,
    Transfer_Date DATE,
    Transfer_Status VARCHAR(30),
    FOREIGN KEY (Product_ID) REFERENCES Product(Product_ID),
    FOREIGN KEY (Source_Warehouse_ID) REFERENCES Warehouse(Warehouse_ID),
    FOREIGN KEY (Destination_Warehouse_ID) REFERENCES Warehouse(Warehouse_ID),
    CHECK (Quantity > 0),
    CHECK (Source_Warehouse_ID <> Destination_Warehouse_ID)
);

CREATE TABLE Shipment (
    Shipment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Order_ID INT NOT NULL,
    Provider_ID INT NOT NULL,
    Tracking_Number VARCHAR(50),
    Shipment_Date DATE,
    Delivery_Date DATE,
    Shipment_Status VARCHAR(30),
    FOREIGN KEY (Order_ID) REFERENCES Customer_Order(Order_ID),
    FOREIGN KEY (Provider_ID) REFERENCES Logistics_Provider(Provider_ID)
);

-- DISPLAY ALL TABLES
-- SHOW TABLES;

INSERT INTO Customer
(Customer_Name, Contact_Number, Email, Address, Customer_Type)
VALUES
('Aman', '9876543210', 'aman@gmail.com', 'Chandigarh', 'Regular'),
('Simran', '9876543211', 'simran@gmail.com', 'Mohali', 'Premium');

INSERT INTO Product
(Product_Name, Brand, Category, Price, Specifications)
VALUES
('Smartphone', 'Samsung', 'Electronics', 55000, '128GB Storage'),
('Laptop', 'HP', 'Electronics', 65000, '16GB RAM'),
('Headphones', 'Sony', 'Accessories', 3000, 'Wireless');

INSERT INTO Warehouse
(Warehouse_Name, Location, Contact_Number, Capacity)
VALUES
('North Warehouse', 'Chandigarh', '9876543212', 500),
('South Warehouse', 'Mohali', '9876543213', 400);

INSERT INTO Supplier
(Supplier_Name, Contact_Number, Email, Address)
VALUES
('ABC Electronics', '9876543214', 'abc@gmail.com', 'Delhi'),
('XYZ Traders', '9876543215', 'xyz@gmail.com', 'Mumbai');

INSERT INTO Logistics_Provider
(Provider_Name, Contact_Number, Email)
VALUES
('BlueDart', '9876543216', 'blue@gmail.com'),
('Delhivery', '9876543217', 'del@gmail.com');

INSERT INTO Customer_Order
(Customer_ID, Order_Date, Order_Status, Delivery_Address, Total_Amount)
VALUES
(1, '2026-12-10', 'Confirmed', 'Chandigarh', 110000),
(2, '2026-12-11', 'Pending', 'Mohali', 65000);

INSERT INTO Order_Item
(Order_ID, Product_ID, Quantity, Unit_Price)
VALUES
(1, 1, 2, 55000),
(2, 2, 1, 65000),
(1, 3, 1, 3000);

INSERT INTO Purchase
(Supplier_ID, Purchase_Date, Purchase_Status, Total_Amount)
VALUES
(1, '2026-12-08', 'Completed', 110000),
(2, '2026-12-09', 'Pending', 30000);

INSERT INTO Purchase_Item
(Purchase_ID, Product_ID, Quantity, Unit_Cost)
VALUES
(1, 1, 2, 50000),
(1, 2, 1, 60000),
(2, 3, 10, 2500);

INSERT INTO Inventory
(Product_ID, Warehouse_ID, Available_Quantity,
 Reserved_Quantity, Reorder_Level)
VALUES
(1, 1, 20, 2, 5),
(2, 1, 4, 0, 6),
(3, 2, 10, 1, 5);

INSERT INTO Stock_Transfer
(Product_ID, Source_Warehouse_ID,
 Destination_Warehouse_ID, Quantity,
 Transfer_Date, Transfer_Status)
VALUES
(1, 1, 2, 5, '2026-12-12', 'Completed');

INSERT INTO Shipment
(Order_ID, Provider_ID, Tracking_Number,
 Shipment_Date, Delivery_Date, Shipment_Status)
VALUES
(1, 1, 'TRK1001', '2026-12-12', '2026-12-14', 'Delivered');

-- PHASE 3: SQL QUERIES (uncomment to execute)

-- SELECT * FROM Customer;
-- SELECT * FROM Product;
-- SELECT * FROM Warehouse;
-- SELECT * FROM Supplier;
-- SELECT * FROM Logistics_Provider;

-- SELECT * FROM Product;
-- SELECT * FROM Product WHERE Price > 10000;
-- SELECT * FROM Inventory
-- WHERE Available_Quantity <= Reorder_Level;

-- SELECT * FROM Product ORDER BY Price DESC;

-- SELECT Warehouse_ID, COUNT(*) AS Total_Products
-- FROM Inventory GROUP BY Warehouse_ID;

-- SELECT SUM(Price) AS Total_Product_Value FROM Product;

-- SELECT Customer.Customer_Name, Customer_Order.Order_ID,
--        Customer_Order.Total_Amount
-- FROM Customer
-- INNER JOIN Customer_Order
-- ON Customer.Customer_ID = Customer_Order.Customer_ID;

-- SELECT Product.Product_Name, Warehouse.Warehouse_Name,
--        Inventory.Available_Quantity
-- FROM Inventory
-- INNER JOIN Product ON Inventory.Product_ID = Product.Product_ID
-- INNER JOIN Warehouse ON Inventory.Warehouse_ID = Warehouse.Warehouse_ID;

-- SELECT st.Transfer_ID, p.Product_Name,
--        src.Warehouse_Name AS Source_Warehouse,
--        dst.Warehouse_Name AS Destination_Warehouse,
--        st.Quantity, st.Transfer_Status
-- FROM Stock_Transfer st
-- JOIN Product p ON st.Product_ID = p.Product_ID
-- JOIN Warehouse src ON st.Source_Warehouse_ID = src.Warehouse_ID
-- JOIN Warehouse dst ON st.Destination_Warehouse_ID = dst.Warehouse_ID;

-- SELECT * FROM Customer WHERE Customer_Name LIKE 'A%';

-- PHASE 4: ADVANCED SQL
-- The advanced SQL examples below are preserved as comments from the supplied code.

-- CREATE TABLE Inventory_Audit (
--     Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
--     Inventory_ID INT,
--     Old_Quantity INT,
--     New_Quantity INT,
--     Change_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- DELIMITER //
-- CREATE TRIGGER trg_inventory_before_insert
-- BEFORE INSERT ON Inventory
-- FOR EACH ROW
-- BEGIN
--     IF NEW.Available_Quantity < 0
--        OR NEW.Reserved_Quantity < 0
--        OR NEW.Reorder_Level < 0 THEN
--         SIGNAL SQLSTATE '45000'
--         SET MESSAGE_TEXT = 'Invalid inventory quantity';
--     END IF;
-- END //
-- DELIMITER ;

-- DELIMITER //
-- CREATE TRIGGER trg_inventory_after_update
-- AFTER UPDATE ON Inventory
-- FOR EACH ROW
-- BEGIN
--     IF OLD.Available_Quantity <> NEW.Available_Quantity THEN
--         INSERT INTO Inventory_Audit
--         (Inventory_ID, Old_Quantity, New_Quantity)
--         VALUES (OLD.Inventory_ID, OLD.Available_Quantity,
--                 NEW.Available_Quantity);
--     END IF;
-- END //
-- DELIMITER ;

-- UPDATE Inventory SET Available_Quantity = 15 WHERE Inventory_ID = 1;
-- SELECT * FROM Inventory_Audit;

-- DELIMITER //
-- CREATE FUNCTION fn_calculate_order_amount(
--     p_product_id INT, p_quantity INT
-- )
-- RETURNS DECIMAL(10,2)
-- DETERMINISTIC
-- BEGIN
--     DECLARE v_price DECIMAL(10,2);
--     IF p_quantity <= 0 THEN
--         SIGNAL SQLSTATE '45000'
--         SET MESSAGE_TEXT = 'Quantity must be positive';
--     END IF;
--     SELECT Price INTO v_price FROM Product
--     WHERE Product_ID = p_product_id;
--     IF v_price IS NULL THEN
--         SIGNAL SQLSTATE '45000'
--         SET MESSAGE_TEXT = 'Product not found';
--     END IF;
--     RETURN v_price * p_quantity;
-- END //
-- DELIMITER ;

-- SELECT fn_calculate_order_amount(1, 2);

-- DELIMITER //
-- CREATE FUNCTION fn_check_stock_availability(
--     p_product_id INT, p_warehouse_id INT, p_quantity INT
-- )
-- RETURNS INT
-- READS SQL DATA
-- BEGIN
--     DECLARE v_stock INT DEFAULT NULL;
--     IF p_quantity <= 0 THEN
--         SIGNAL SQLSTATE '45000'
--         SET MESSAGE_TEXT = 'Quantity must be positive';
--     END IF;
--     SELECT Available_Quantity INTO v_stock
--     FROM Inventory
--     WHERE Product_ID = p_product_id
--       AND Warehouse_ID = p_warehouse_id;
--     IF v_stock IS NULL THEN
--         RETURN 0;
--     END IF;
--     IF v_stock >= p_quantity THEN
--         RETURN 1;
--     ELSE
--         RETURN 0;
--     END IF;
-- END //
-- DELIMITER ;

-- SELECT fn_check_stock_availability(1, 1, 5);
