# 🤖 AI-Assisted Banking BI Dashboard (SQL + Power BI)

## 📌 Project Overview
A banking dashboard built with AI assistance. It covers customers, accounts and **10,000 synthetic transactions** that contain deliberate data quality problems, for practising cleaning and reporting.

## 🤖 How AI Was Used
I used [Claude] to:
- suggest KPIs and visuals (saved in the two KPI CSV files)
- draft DAX formulas
- generate the SQL script and sample data

I built the report in Power BI and checked the results myself.

## 🔄 Workflow
1. Create `Customers`, `Accounts` and `Transactions` tables in SQL Server.
2. Insert sample data with mixed date formats, inconsistent text case, nulls, outliers and unmatched IDs.
3. Standardise formats using SQL.
4. Left join the three tables into `CombinedBankingDataset`.
5. Build measures and visuals in Power BI.

## 📊 Dashboard Pages
### 1. Transactions & Accounts
![Page 1](Images/Page-1.png)
### 2. Balances & Customers
![Page 2](Images/Page-2.png)

## 🧮 Key DAX
```dax
Count of Transactions = COUNT(CombinedBankingDataset[TransactionID])

Inactive Accounts =
CALCULATE(
    DISTINCTCOUNT(CombinedBankingDataset[Account_AccountID]),
    FILTER(VALUES(CombinedBankingDataset[Account_AccountID]),
        CALCULATE(MAX(CombinedBankingDataset[TransactionDate])) < TODAY() - 90)
)

Customer Age = DATEDIFF(CombinedBankingDataset[DateOfBirth], TODAY(), YEAR)
```

## 💡 Key Takeaways
* **Credit and Debit are evenly split:** 5,000 transactions each.
* **Most transactions do not match an account:** only 5 accounts exist, so about 96% of rows have no account or customer details. This is the biggest data quality issue.
* **One account dominates balances:** one large negative Current account balance outweighs all others.
* **AI output needs checking:** balances repeat on every transaction row after the join, so summed balances are inflated, and age group bars count rows rather than unique customers.
* **Next improvement:** use separate related tables (star schema) instead of one joined table.

## 📁 Project Structure
```text
├── Images/
├── KPI-Description-Visual-DAXCalculatedColumnExample+Page+1.csv
├── KPI-Description-Visual-DAXCalculatedColumnExample+Page+2.csv
├── Project-4-AI.pbix
├── Project-4-AI.sql
└── README.md
```
