# 📦 Inventory Management Analysis (SQL + Power BI)

## 📌 Project Overview
This project compares product **demand** with **availability** to find supply shortages and their value. Data is prepared in SQL and shown in a 2-page Power BI report.

## 🎯 Business Questions
* What are the average demand and availability per day?
* How large is the total supply shortage?
* What is the value of surplus stock and of unmet demand?

## 🔄 Workflow
1. Load the test and production inventory datasets and the product list into SQL.
2. Fix invalid Product IDs in production data (21 → 7, 22 → 11).
3. Left join inventory with products to create `Joined_Table`.
4. Build measures and KPI cards in Power BI.

`Joined-Data.sql` is the SQL Server version and `MYSQL-Joined-Data.sql` is the MySQL version.

## 📊 Dashboard
![Supply KPIs](Images/Page-1.png)
![Value KPIs](Images/Page-2.png)

## 🧮 Key DAX
```dax
Profit/Loss = 'Demand/Availability Data'[Availability] - 'Demand/Availability Data'[Demand]   -- column
Total Supply Shortage = [Total Demand] - [Total Availability]
Average Demand per Day = DIVIDE([Total Demand], [Total Number of Days])
Total Loss =
SUMX(
    FILTER('Demand/Availability Data', 'Demand/Availability Data'[Profit/Loss] < 0),
    'Demand/Availability Data'[Profit/Loss] * 'Demand/Availability Data'[Unit_Price]
) * -1
```

## 💡 Key Takeaways
* **Demand is about twice availability:** 124,348 units demanded against 63,141 available, a shortage of about 61K units.
* **Unmet demand is costly:** its sales value is about $7.6M, against about $301K for surplus stock.
* **Biggest gaps by value:** 4K Smart TV, VR Headset, Digital Camera, Tablet and Smartwatch.
* **Suggestion:** restock these high-value products first and review reorder levels.

*"Profit" and "Loss" here mean surplus or shortage units × unit price, not accounting profit. Per-day averages are over all calendar days in the date range.*

## 📁 Project Structure
```text
├── Images/
├── Joined-Data.sql
├── MYSQL-Joined-Data.sql
├── Page-1.png
├── Page-2.png
├── Prod-Env-Inventory-Dataset.csv
├── Products.csv
├── Test-Environment-Inventory-Dataset.csv
├── Project-3.pbix
└── README.md
```
