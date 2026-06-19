create database Local_delivery_system;
use Local_delivery_system;
--1. user table
create table u_user (
    u_id int primary key,
    u_firstname varchar(30) not null,
    u_lastname varchar(100),
    u_email varchar(100) unique not null, 
    u_phonenumber varchar(15) unique,
   u_active bit default 1,
    u_lub int not null,
    u_lud datetime default getdate(),      
 u_createdAt datetime default getdate()
);

insert into u_user 
(u_id, u_firstname, u_lastname, u_email, u_phonenumber, u_lub)
values
(1,'Ali' ,'Khan','ali@gmail.com','03001234567',1),
(2,'Sara','Malik','sara@gmail.com','03011234568',1),
(3,'Ahmed',' Raza','ahmed@gmail.com','03021234569',1),
(4,'Ayesha ','Iqbal','ayesha@gmail.com','03031234560',1),
(5,'Usman',' Shah','usman@gmail.com','03041234561',1),
(6,'Hina',' Javed','hina@gmail.com','03051234562',1),
(7,'Bilal',' Hussain','bilal@gmail.com','03061234563',1),
(8,'Zara',' Ali','zara@gmail.com','03071234564',1),
(9,'Hamza',' Khalid','hamza@gmail.com','03081234565',1),
(10,'Noor',' Fatima','noor@gmail.com','03091234566',1),
(11,'Danish',' Sheikh','danish@gmail.com','03101234567',1),
(12,'Mehak',' Rauf','mehak@gmail.com','03111234568',1),
(13,'Imran',' Akram','imran@gmail.com','03121234569',1),
(14,'Kiran',' Saeed','kiran@gmail.com','03131234560',1),
(15,'Fahad',' Qureshi','fahad@gmail.com','03141234561',1);

--2. Address table
create table ad_address (
    ad_id int primary key,
    ad_userid int foreign key references u_user(u_id),
    ad_addressline varchar(300),
    ad_city varchar(30),
    ad_state varchar(30),
    ad_Zipcode varchar(10),
   ad_active bit default 1,
    ad_lub int not null,
    ad_lud datetime default getdate(),
    ad_createdAt datetime default getdate()
);

insert into ad_address
(ad_id, ad_userid, ad_addressline, ad_city, ad_state, ad_Zipcode, ad_lub)
values
(1,1,'Street 1, House 10','Lahore','Punjab','54000',1),
(2,2,'Street 2, House 20','Karachi','Sindh','75000',1),
(3,3,'Street 3, Block A','Islamabad','Capital','44000',1),
(4,4,'Street 4, Block B','Rawalpindi','Punjab','46000',1),
(5,5,'Street 5','Multan','Punjab','60000',1),
(6,6,'Street 6','Faisalabad','Punjab','38000',1),
(7,7,'Street 7','Sialkot','Punjab','51300',1),
(8,8,'Street 8','Hyderabad','Sindh','71000',1),
(9,9,'Street 9','Quetta','Balochistan','87300',1),
(10,10,'Street 10','Peshawar','KPK','25000',1),
(11,11,'Street 11','Abbottabad','KPK','22000',1),
(12,12,'Street 12','Gujranwala','Punjab','52250',1),
(13,13,'Street 13','Sargodha','Punjab','40100',1),
(14,14,'Street 14','Bahawalpur','Punjab','63100',1),
(15,15,'Street 15','Mirpur','AJK','10250',1);

--3. Vendor table
create table v_vendor (
    v_id int primary key,
    v_name varchar(100),
    v_mail varchar(100) unique,
    v_number varchar(15) not null,
    v_active bit default 1,
    v_lub int not null,
    v_lud datetime default getdate(),
    v_createdAt datetime default getdate()
);
INSERT INTO v_vendor
(v_id, v_name, v_mail, v_number, v_lub)
VALUES
(1, 'Usman''s Grocery', 'usman@usmansgrocery.pk', '03331111111', 1),
(2, 'Ahmed''s Supermarket', 'ahmed@ahmedsuper.pk', '03332222222', 1),
(3, 'Rashid''s Mart', 'rashid@rashidsmart.pk', '03333333333', 1),
(4, 'Khan''s Discount Store', 'khan@khansdiscount.pk', '03334444444', 1),
(5, 'Zain''s Supermart', 'zain@zainssupermart.pk', '03335555555', 1),
(6, 'Faisal''s Grocery Store', 'faisal@faisalsgrocery.pk', '03336666666', 1),
(7, 'Ali''s Shop', 'ali@alisshop.pk', '03337777777', 1),
(8, 'Tariq''s Supermarket', 'tariq@tariqsuper.pk', '03338888888', 1),
(9, 'Shoaib''s Food Mart', 'shoaib@shoaibsfood.pk', '03339999999', 1),
(10, 'Javed''s Grocery', 'javed@javedgrocery.pk', '03331111112', 1),
(11, 'Zubair''s Food Hub', 'zubair@zubairsfoodhub.pk', '03331111113', 1),
(12, 'Imran''s Grocery Shop', 'imran@imransgrocery.pk', '03331111114', 1),
(13, 'Aslam''s Food Mart', 'aslam@aslamfoodmart.pk', '03331111115', 1),
(14, 'Farhan''s Grocery Store', 'farhan@farhansgrocery.pk', '03331111116', 1),
(15, 'Bilal''s Supermart', 'bilal@bilalssupermart.pk', '03331111117', 1);

--4. Product Category table
create table pc_productCategory (
    pc_id int primary key,
    pc_categoryname varchar(100) not null, 
     pc_active bit default 1,
    pc_lub int not null,
    pc_lud datetime default getdate(),
    pc_createdAt datetime default getdate()
);
INSERT INTO pc_productCategory
(pc_id, pc_categoryname, pc_lub)
VALUES
(1, 'Rice & Grains', 1),
(2, 'Oils & Fats', 1),
(3, 'Flours & Sugars', 1),
(4, 'Beverages', 1),
(5, 'Spices & Seasonings', 1),
(6, 'Dairy & Eggs', 1),
(7, 'Fruits & Vegetables', 1),
(8, 'Packaged Food', 1),
(9, 'Frozen Food', 1),
(10, 'Snacks', 1),
(11, 'Canned Goods', 1),
(12, 'Personal Care', 1),
(13, 'Cleaning Supplies', 1),
(14, 'Baby Products', 1),
(15, 'Pet Supplies', 1);

--5. Product Table
CREATE TABLE p_product (
    p_id INT PRIMARY KEY,
    p_name VARCHAR(150) NOT NULL,
    pc_id INT NOT NULL,
    v_id INT NOT NULL,
    p_price DECIMAL(10,2) NOT NULL,
    p_description VARCHAR(300),
    p_active BIT DEFAULT 1,
    lub INT NOT NULL,
    lud DATETIME DEFAULT GETDATE(),
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_product_category 
        FOREIGN KEY (pc_id) REFERENCES pc_productCategory(pc_id),

    CONSTRAINT fk_product_vendor 
        FOREIGN KEY (v_id) REFERENCES v_vendor(v_id)
        
);

INSERT INTO p_product
(p_id, p_name, pc_id, v_id, p_price, p_description, lub)
VALUES
(1, 'Basmati Rice', 1, 1, 3000, 'Long grain rice, 5kg pack', 1),
(2, 'Wheat Flour', 3, 2, 400, 'High-quality wheat flour, 10kg', 2),
(3, 'Sugar', 3, 3, 1500, 'Refined sugar, 5kg', 3),
(4, 'Olive Oil', 2, 4, 1800, 'Pure olive oil, 1L', 4),
(5, 'Cooking Oil', 2, 5, 950, 'Sunflower cooking oil, 2L', 5),
(6, 'Salt', 13, 6, 200, 'Refined iodized salt, 1kg', 6),
(7, 'Tea Leaves', 7, 7, 600, 'Premium tea leaves, 500g', 7),
(8, 'Tomato Paste', 7, 8, 500, 'Organic tomato paste, 400g', 8),
(9, 'Fresh Tomatoes', 8, 9, 200, 'Fresh tomatoes, 1kg', 9),
(10, 'Eggs', 6, 10, 300, 'Organic eggs, dozen', 10);
        

--6 Inventory table
CREATE TABLE i_inventory (
    i_id int primary key,
    p_id int ,
    i_quantityAvailable INT NOT NULL,
    lub INT NOT NULL,
    lud DATETIME DEFAULT GETDATE(),
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_inventory_product 
        FOREIGN KEY (p_id) REFERENCES p_product(p_id)
);

INSERT INTO i_inventory
(i_id,p_id, i_quantityAvailable, lub)
VALUES
(001,1,150,1),
(002,2,40,2),
(003,3,30,3),
(004,4,25,4),
(005,5,35,5),
(006,6,60,6),
(007,7,15,7),
(008,8,20,8),
(009,9,10,9),
(010,10,100,10);

--7. order table
CREATE TABLE o_order (
    o_id INT PRIMARY KEY,
    u_id INT NOT NULL,
    ad_id INT NOT NULL,
    o_orderDate DATETIME DEFAULT GETDATE(),
    o_active BIT DEFAULT 1,
    lub INT NOT NULL,
    l DATETIME DEFAULT GETDATE(),
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_order_user 
        FOREIGN KEY (u_id) REFERENCES u_user(u_id),

    CONSTRAINT fk_order_address 
        FOREIGN KEY (ad_id) REFERENCES ad_address(ad_id)
);

INSERT INTO o_order
(o_id, u_id, ad_id, lub)
VALUES
(1,1,1,1),
(2,2,2,2),
(3,3,3,3),
(4,4,4,4),
(5,5,5,5);

--8. order item 
CREATE TABLE oi_orderItem (
    oi_id INT PRIMARY KEY,
    o_id INT NOT NULL,
    p_id INT NOT NULL,
    oi_quantity INT NOT NULL,
    lub INT NOT NULL,
    lud DATETIME DEFAULT GETDATE(),
    created_at DATETIME DEFAULT GETDATE(),

    CONSTRAINT fk_orderitem_order 
        FOREIGN KEY (o_id) REFERENCES o_order(o_id),

    CONSTRAINT fk_orderitem_product 
        FOREIGN KEY (p_id) REFERENCES p_product(p_id)
);
INSERT INTO oi_orderItem
(oi_id, o_id, p_id, oi_quantity, lub)
VALUES
(1,1,1,1,1),
(2,1,6,2,1),
(3,2,2,1,2),
(4,3,4,1,3),
(5,3,5,1,3),
(6,4,7,1,4),
(7,5,10,3,5);

-- 9. DeliveryPartner Table
CREATE TABLE dp_DeliveryPartner (
    dp_ID INT IDENTITY(1,1) PRIMARY KEY,
    dp_FullName VARCHAR(100) NOT NULL,
    dp_Contact VARCHAR(15) NOT NULL,
    dp_VehicleType NVARCHAR(20),
    dp_Status bit DEFAULT 1,
    dp_Availability VARCHAR(20) DEFAULT 'Available',
    dp_createdAt DATETIME DEFAULT GETDATE(),
);

INSERT INTO dp_DeliveryPartner (dp_FullName, dp_Contact, dp_VehicleType, dp_Status, dp_Availability)
VALUES
('Ahmed Raza', '03014567821', 'Bike', 1, 'Available'),
('Hassan Ali', '03127654398', 'Bike', 1, 'Busy'),
('Ayesha Khan', '03219874562', 'Car', 1, 'Available'),
('Bilal Ahmed', '03331245678', 'Bike', 0, 'Unavailable'),
('Usman Shah', '03098765432', 'Bike', 1, 'Available');


-- 10. Order Status Table
CREATE TABLE os_OrderStatus(
    os_id INT IDENTITY(1,1) PRIMARY KEY,
    o_id INT NOT NULL, 
    os_StatusName NVARCHAR(50) NOT NULL,
    os_Description NVARCHAR(500),
    os_active BIT DEFAULT 1,
    os_lub INT NOT NULL,
    os_lud DATETIME DEFAULT GETDATE(),
    os_createdAt DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT fk_orderstatus_order 
        FOREIGN KEY (o_id) REFERENCES o_order(o_id)
);

-- Insert status records 
INSERT INTO os_OrderStatus (o_id, os_StatusName, os_Description, os_lub)
VALUES
(1, 'Order Placed', 'Customer placed order at 2:30 PM', 1),
(1, 'Order Confirmed', 'Order confirmed and payment verified', 1),
(1, 'Processing', 'Items being prepared/packaged', 1),
(1, 'Ready for Delivery', 'Order packaged and ready for pickup', 1),
(1, 'Out for Delivery', 'Order handed to delivery partner', 1),
(1, 'Delivered', 'Order delivered successfully', 1),
(2, 'Order Placed', 'Customer placed order', 2),
(2, 'Cancelled', 'Order cancelled by customer', 2);



-- 11. DeliveryDetail Table 
CREATE TABLE dd_DeliveryDetail(
    dd_ID INT IDENTITY(1,1) PRIMARY KEY,
    dd_OrderID INT NOT NULL,
    dp_ID INT NOT NULL foreign key references dp_DeliveryPartner (dp_id),
    os_ID INT NOT NULL foreign key references os_orderstatus (os_id),
    dd_UpdatedAt DATETIME DEFAULT GETDATE(),
    dd_Notes NVARCHAR(1000)
    );


INSERT INTO dd_DeliveryDetail (dd_OrderID, dp_ID, os_ID, dd_Notes)
VALUES
(1, 1, 1, 'Order placed through mobile app'),
(1, 1, 2, 'Restaurant accepted the order'),
(1, 1, 3, 'Rider Ahmed Raza assigned'),
(1, 1, 4, 'Rider left the restaurant'),
(1, 1, 5, 'Order delivered within 30 minutes'),

(2, 2, 1, 'Late night order'),
(2, 2, 6, 'Customer cancelled due to delay'),

(3, 3, 1, 'Large family order'),
(3, 3, 3, 'Assigned to Ayesha Khan'),
(3, 3, 4, 'On the way to delivery location');

SELECT * FROM dp_DeliveryPartner;
SELECT * FROM os_OrderStatus;
SELECT * FROM dd_Deliverydetail;

-- Query-1
--The "Live Tracking" Query
/*This is the most important query for a delivery system.
It joins the user, their order,
and the latest status of their delivery.*/

SELECT 
u.u_firstname + ' ' + u.u_lastname AS Customer,
o.o_id AS OrderID,
os.os_StatusName AS CurrentStatus,
os.os_Description AS StatusUpdate,
dp.dp_FullName AS RiderName,
dp.dp_Contact AS RiderPhone
FROM o_order o
JOIN u_user u 
ON o.u_id = u.u_id
JOIN dd_DeliveryDetail dd 
ON o.o_id = dd.dd_OrderID
JOIN os_OrderStatus os
ON dd.os_ID = os.os_id
JOIN dp_DeliveryPartner dp 
ON dd.dp_ID = dp.dp_ID
WHERE o.o_active = 1;

-- Query-2
--Inventory "Low Stock" Alert
/*This query finds products with fewer than 25 units remaining.*/
SELECT 
p.p_name AS ProductName, 
v.v_name AS Vendor, 
i.i_quantityAvailable AS StockLeft
FROM i_inventory i
JOIN p_product p 
ON i.p_id = p.p_id
JOIN v_vendor v 
ON p.v_id = v.v_id
WHERE i.i_quantityAvailable < 25;

-- Query-3
--Order Total Value (Bill Calculation)
/*calculate it by joining the order items with the product prices.*/

SELECT 
oi.o_id OrderID,
SUM(oi.oi_quantity * p.p_price) AS TotalBill
FROM oi_orderItem oi
JOIN p_product p 
ON oi.p_id = p.p_id
GROUP BY oi.o_id;

-- Query-4
--Delivery Partner Performance
/*This helps the business see which riders are working
the most and who is currently available for a new task.*/

SELECT 
dp.dp_FullName, 
dp.dp_VehicleType, 
dp.dp_Availability,
COUNT(dd.dd_ID) AS TotalDeliveriesHandled
FROM dp_DeliveryPartner dp
LEFT JOIN dd_DeliveryDetail dd
ON dp.dp_ID = dd.dp_ID
GROUP BY dp.dp_FullName, dp.dp_VehicleType, dp.dp_Availability;

-- Query-5
-- Revenue by Product Category

/* This query tells you which category  is bringing in the most money.
This is vital for deciding where to focus marketing.*/

SELECT 
pc.pc_categoryname AS Category,
COUNT(oi.oi_id) AS Total_Items_Sold
FROM pc_productCategory pc
JOIN p_product p 
ON pc.pc_id = p.pc_id
JOIN oi_orderItem oi 
ON p.p_id = oi.p_id
GROUP BY pc.pc_categoryname
ORDER BY Total_Items_Sold DESC;

-- Query-6
-- Top Performing Vendors

/*This query ranks vendors by the total value of products sold through your platform.*/

SELECT 
    v.v_name AS VendorName,
    v.v_number AS Contact,
    SUM(oi.oi_quantity) AS ItemsSold
FROM v_vendor v
JOIN p_product p
    ON v.v_id = p.v_id
JOIN oi_orderItem oi
    ON p.p_id = oi.p_id
GROUP BY v.v_name, v.v_number
ORDER BY ItemsSold DESC;

-- Query-7
-- Canceled Orders Audit

/*This query pulls all orders that were marked
as 'Cancelled'.*/

SELECT 
o.o_id AS OrderID,
u.u_firstname + ' ' + u.u_lastname AS Customer,
os.os_lud AS CancellationTime
FROM o_order o
JOIN u_user u 
ON o.u_id = u.u_id
JOIN os_OrderStatus os 
ON o.o_id = os.o_id
WHERE os.os_StatusName = 'Cancelled';


-- Query-8
--Active Riders vs. Idle Riders

/*This query groups delivery partners by their current
availability status.*/

SELECT 
dp_Availability,
COUNT(dp_ID) AS TotalRiders,
STRING_AGG(dp_FullName, ', ') AS RiderNames -- Lists names in one row
FROM dp_DeliveryPartner
GROUP BY dp_Availability;

-- Query-9:
--The Latest Order Status per Order
SELECT 
    o.o_id AS OrderID,
    u.u_firstname + ' ' + u.u_lastname AS Customer, 
    os.os_StatusName AS CurrentStatus,
    os.os_createdAt AS RecentUpdate
FROM o_order o
JOIN u_user u ON o.u_id = u.u_id
JOIN os_OrderStatus os ON o.o_id = os.o_id
WHERE os.os_id = (
    SELECT MAX(os_id) 
    FROM os_OrderStatus 
    WHERE o_id = o.o_id
);

GO
-- Order Summary View
CREATE VIEW vw_OrderSummary AS
SELECT 
    o.o_id AS 'OrderID', 
    u.u_firstname + ' ' + u.u_lastname AS 'Customer Name', -- Combined first and last
    v.v_name AS 'Vendor Name',
    o.o_orderDate AS 'OrderDate', 
    -- Note: This will still fail until you add o_totalAmount to the o_order table!
    os.os_StatusName AS 'StatusName'
FROM o_order o 
JOIN u_user u ON o.u_id = u.u_id
JOIN p_product p ON p.p_id = (SELECT TOP 1 p_id FROM oi_orderItem WHERE o_id = o.o_id)
JOIN v_vendor v ON p.v_id = v.v_id
JOIN os_OrderStatus os ON o.o_id = os.o_id;

Go
SELECT * FROM vw_OrderSummary;


-- Order Detail View

CREATE VIEW vw_OrderDetailsView AS
SELECT 
    u.u_id AS UserID,
    u.u_firstname + ' ' + u.u_lastname AS UserName,
    o.o_id AS OrderID,
    p.p_name AS ProductName,
    oi.oi_quantity AS Quantity,
    p.p_price AS EachProductPrice,
    (oi.oi_quantity * p.p_price) AS LineTotal,
    -- Window function to show the total price of the whole order in every row
    SUM(oi.oi_quantity * p.p_price) OVER(PARTITION BY o.o_id) AS OrderTotalBill
FROM u_user u
JOIN o_order o ON u.u_id = o.u_id
JOIN oi_orderItem oi ON o.o_id = oi.o_id
JOIN p_product p ON oi.p_id = p.p_id;

SELECT * FROM vw_OrderDetailsView;

-- Product Sales Summary
CREATE VIEW vw_ProductSalesSummary AS
SELECT 
    p.p_name AS 'Product Name', 
    SUM(oi.oi_quantity) AS 'Total Product Sold'
FROM oi_orderItem oi 
JOIN p_product p ON oi.p_id = p.p_id
GROUP BY p.p_name;
GO
SELECT * FROM vw_ProductSalesSummary;

-- Create Indices
CREATE NONCLUSTERED INDEX idx_ProductName ON p_product(p_name);

-- Test select 
SELECT * FROM p_product WHERE p_name LIKE '%2%';

CREATE NONCLUSTERED INDEX idx_OrderItems_Order_Product
ON oi_orderItem(o_id, p_id);
GO


-- Trigger to automate the inventory stock automatically
create TRIGGER trg_UpdateInventoryOnOrder
ON oi_orderItem
AFTER INSERT
AS
BEGIN
    UPDATE i 
    SET i.i_quantityAvailable = i.i_quantityAvailable - ins.oi_quantity
    FROM i_inventory i 
    INNER JOIN inserted ins ON i.p_id = ins.p_id;
END;
GO

-- Stored procedure - Place new order
CREATE TYPE dbo.OrderItemType AS TABLE (
    ProductID INT,
    Quantity INT,
    Price DECIMAL(10,2) 
);
GO

drop procedure sp_PlaceOrder;
CREATE OR ALTER PROCEDURE sp_PlaceOrder
    @UserID INT, 
    @AddressID INT, 
    @LUB INT,
    @OrderItemsList AS dbo.OrderItemType READONLY 
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @NewOrderID INT;
    
    SELECT @NewOrderID = ISNULL(MAX(o_id), 0) + 1 FROM o_order;

    -- 1. Insert into o_order Table
    INSERT INTO o_order(o_id, u_id, ad_id, o_orderDate, lub)
    VALUES (@NewOrderID, @UserID, @AddressID, GETDATE(), @LUB);

    -- 2. Insert into oi_orderItem table
    DECLARE @StartOI_ID INT;
    SELECT @StartOI_ID = ISNULL(MAX(oi_id), 0) FROM oi_orderItem;

    INSERT INTO oi_orderItem(oi_id, o_id, p_id, oi_quantity, lub)
    SELECT 
        @StartOI_ID + ROW_NUMBER() OVER (ORDER BY ProductID), 
        @NewOrderID, 
        ProductID, 
        Quantity, 
        @LUB 
    FROM @OrderItemsList;

    -- Return the summary
    SELECT 
        @NewOrderID AS GeneratedOrderID,
        SUM(L.Quantity * P.p_price) AS CalculatedTotalBill
    FROM @OrderItemsList L
    JOIN p_product P ON L.ProductID = P.p_id;
END;
GO


-- 2. TEST THE PROCEDURE 
-- Check stock before
SELECT p_id, i_quantityAvailable AS StockBefore FROM i_inventory WHERE p_id = 1;

-- Declare and fill the variable
DECLARE @MyTestItems dbo.OrderItemType;
INSERT INTO @MyTestItems (ProductID, Quantity, Price)
VALUES (1, 4, 70.00); 

-- Execute the procedure 
EXEC sp_PlaceOrder 
    @UserID = 1, 
    @AddressID = 1, 
    @LUB = 1, 
    @OrderItemsList = @MyTestItems;

-- Check stock after
SELECT p_id, i_quantityAvailable AS StockAfter FROM i_inventory WHERE p_id = 1;
GO
