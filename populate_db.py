import random
from faker import Faker
import psycopg2 # or mysql.connector

# Connect to your DB (Change details as needed)
conn = psycopg2.connect(database="retail_db", user="postgres", password="12345", host="localhost")
cur = conn.cursor()
fake = Faker()

print("Generating data...")

# 1. Create 50 Suppliers
for _ in range(50):
    cur.execute("INSERT INTO Suppliers (Name, Contact_Email, Country) VALUES (%s, %s, %s)",
                (fake.company(), fake.email(), fake.country()))

# 2. Create 100 Products
categories = ['Electronics', 'Clothing', 'Home', 'Toys']
for _ in range(100):
    cur.execute("INSERT INTO Products (Name, Category, Price, Stock_Quantity, Supplier_ID) VALUES (%s, %s, %s, %s, %s)",
                (fake.word().title(), random.choice(categories), round(random.uniform(10, 500), 2), random.randint(0, 100), random.randint(1, 50)))

# 3. Create 1,000 Customers
regions = ['North', 'South', 'East', 'West']
for _ in range(1000):
    cur.execute("INSERT INTO Customers (Name, Region, Join_Date) VALUES (%s, %s, %s)",
                (fake.name(), random.choice(regions), fake.date_between(start_date='-2y', end_date='today')))

# 4. Create 5,000 Orders (Simulating transactions)
for _ in range(5000):
    cust_id = random.randint(1, 1000)
    date = fake.date_between(start_date='-1y', end_date='today')
    cur.execute("INSERT INTO Orders (Customer_ID, Order_Date, Total_Amount) VALUES (%s, %s, %s)", (cust_id, date, 0))

conn.commit()
print("Data Generated! Now run SQL updates to fix totals.")