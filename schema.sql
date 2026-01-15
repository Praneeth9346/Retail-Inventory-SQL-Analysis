-- 1. Create Suppliers Table
CREATE TABLE Suppliers (
    Supplier_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Contact_Email VARCHAR(100),
    Country VARCHAR(50)
);

-- 2. Create Products Table (Links to Supplier)
CREATE TABLE Products (
    Product_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10, 2) CHECK (Price > 0),
    Stock_Quantity INT DEFAULT 0,
    Supplier_ID INT REFERENCES Suppliers(Supplier_ID)
);

-- 3. Create Customers Table
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Region VARCHAR(50), -- e.g., 'North', 'South'
    Join_Date DATE DEFAULT CURRENT_DATE
);

-- 4. Create Orders Table (Links to Customer)
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Order_Date DATE NOT NULL,
    Total_Amount DECIMAL(10, 2) -- Can be calculated, but good for caching
);

-- 5. Create Order_Details (The "Join Table" for Many-to-Many relationship)
CREATE TABLE Order_Details (
    Order_ID INT REFERENCES Orders(Order_ID),
    Product_ID INT REFERENCES Products(Product_ID),
    Quantity INT CHECK (Quantity > 0),
    Unit_Price DECIMAL(10, 2), -- Price at the moment of purchase
    PRIMARY KEY (Order_ID, Product_ID)
);