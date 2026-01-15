# 📊 Retail Sales & Inventory Data Analysis

![PostgreSQL](https://img.shields.io/badge/Database-PostgreSQL-blue)
![Python](https://img.shields.io/badge/Scripting-Python-yellow)
![Status](https://img.shields.io/badge/Status-Completed-green)

A comprehensive data engineering and analytics project that simulates a large-scale retail environment. This project involves designing a **Normalized (3NF) Relational Database**, generating **50,000+ synthetic records** using Python, and performing advanced business analysis using complex SQL queries.

## 🚀 Project Overview

The goal of this project was to build a robust backend system capable of managing inventory, tracking customer orders, and generating actionable sales insights. It demonstrates full-stack data skills: from schema design to ETL (Extract, Transform, Load) scripting and reporting.

### Key Features
* **Normalized Schema:** Designed a 3NF database structure to minimize redundancy and ensure data integrity.
* **Big Data Simulation:** Automated the generation of **50,000+ records** (Customers, Orders, Products) using Python's `Faker` library.
* **Advanced SQL:** Utilized **Window Functions**, **CTEs (Common Table Expressions)**, and **Aggregations** to solve real-world business problems.
* **Performance Optimization:** Structured tables with proper Primary and Foreign keys to ensure efficient join performance.

## 🛠️ Tech Stack

* **Database:** PostgreSQL
* **Scripting:** Python 3.10+ (Libraries: `pandas`, `psycopg2`, `Faker`)
* **Tools:** pgAdmin / DBeaver / VS Code

## 📂 Database Schema

The database consists of 5 interconnected tables handling specific business logic:

1.  **`Suppliers`**: Manages vendor details and locations.
2.  **`Products`**: Inventory catalog linked to suppliers with stock levels.
3.  **`Customers`**: Client profiles with regional segmentation.
4.  **`Orders`**: Transaction headers (Dates, Customer links).
5.  **`Order_Details`**: The "Join Table" managing many-to-many relationships between Orders and Products (Quantity, Unit Price).

## 💻 Setup & Installation

Follow these steps to run the project locally.

### 1. Prerequisites
Ensure you have **PostgreSQL** and **Python** installed.

### 2. Clone the Repository
```bash
git clone https://github.com/Praneeth9346/Retail-Inventory-SQL-Analysis.git
cd Retail-Inventory-SQL-Analysis
```
3. Install Python Dependencies
Bash
```
pip install faker psycopg2-binary pandas
```
4. Create the Database
   
Open your SQL Client (pgAdmin/DBeaver).

Create a new database named retail_db.

Open the Query Tool and run the script inside schema.sql to create the tables.

5. Generate Data
Run the Python script to populate your empty tables with 50,000+ realistic dummy records:
```
Bash

python populate_db.py
(Note: Update the database password in the script if necessary)
```
📈 Sample Analysis
Here are examples of the advanced SQL analysis performed in this project.

1. Top 3 VIP Customers Per Region (Window Functions)
Identifies the highest-spending customers in each geographic zone.

SQL
```
WITH RankedCustomers AS (
    SELECT 
        c.Name, 
        c.Region, 
        SUM(o.Total_Amount) as Total_Spent,
        DENSE_RANK() OVER (PARTITION BY c.Region ORDER BY SUM(o.Total_Amount) DESC) as Rank
    FROM Customers c
    JOIN Orders o ON c.Customer_ID = o.Customer_ID
    GROUP BY c.Name, c.Region
)
SELECT * FROM RankedCustomers WHERE Rank <= 3;
```
2. Monthly Sales Growth Calculation (CTEs & LAG)
Calculates month-over-month percentage growth to track business momentum.

SQL
```
WITH MonthlySales AS (
    SELECT 
        DATE_TRUNC('month', Order_Date) as Sales_Month, 
        SUM(Total_Amount) as Current_Sales
    FROM Orders
    GROUP BY 1
)
SELECT 
    Sales_Month, 
    Current_Sales,
    LAG(Current_Sales) OVER (ORDER BY Sales_Month) as Previous_Month_Sales,
    ROUND((Current_Sales - LAG(Current_Sales) OVER (ORDER BY Sales_Month)) / LAG(Current_Sales) OVER (ORDER BY Sales_Month) * 100, 2) as Growth_Percent
FROM MonthlySales;
```
🔮 Future Improvements
Visualization: Connect the database to Power BI or Tableau for interactive dashboards.

Automation: Create a stored procedure to automatically restock low-inventory items.

Cloud Migration: Deploy the PostgreSQL instance to AWS RDS.

🤝 Contributing
Contributions are welcome! Please feel free to fork the repository and submit a Pull Request.

📝 License
This project is open-source and available under the MIT License.

