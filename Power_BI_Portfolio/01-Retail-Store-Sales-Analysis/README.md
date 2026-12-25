# 📊 Retail Sales & Profitability Analytics Dashboard (Power BI)

## 📌 Project Overview
This end-to-end Power BI project analyzes retail sales performance, profitability, promotional discount impact, and customer ordering trends across India from **January 2020 to January 2024**. Built using a clean **Star Schema** data model, the multi-page interactive report transforms raw transactional records into actionable business intelligence.

---

## 🎯 Business Objectives & Dashboard Pages
The report addresses 8 core analytical requirements across dedicated dashboard views:

### 1. Executive Overview & Trend Analysis
* **Total Orders KPI:** Tracks overall order volume (**3,510 orders**) across the selected timeframe.
* **Geographic Sales Distribution (`Sales by City`):** Interactive map highlighting revenue across major Indian cities (Mumbai, Pune, Bhopal, Kanpur, Indore, Lucknow, Chennai, Bangalore, Hyderabad, Jaipur, Patna, Kolkata, Nagpur, Delhi).
* **Discount Effectiveness (`Average Discount by Promotion Categories`):** Compares average discount values across campaigns (*Weekend Flash Sale: 23K, Clearance Sale: 18K, Summer Sale: 7K, New Year Special: 3K, Festive Diwali: 0K*).
* **Profit vs. Net Sales Correlation:** Scatter plot visualizing the linear margin relationship (10% profit margin on Net Sales) across transactions.
* **Sales Trend by Period:** Time-series chart supporting dynamic drill-down across **Daily, Monthly, Quarterly, and Annual** hierarchies.

### 2. Top & Bottom 5 Product Performance
* Side-by-side horizontal bar charts identifying the **Top 5** and **Bottom 5** products across three key metrics:
  * **Net Sales:** Led by *Apple iPhone 14 (21M)* and *Apple MacBook Air (20M)*; lowest by *Colgate Toothpaste (0.02M)*.
  * **Quantity Sold:** Led by *Apple iPhone 14 (281 units)* and *Raymond Suit (274 units)*; lowest by *Borosil Glass Set (203 units)*.
  * **Total Profit:** Led by *Apple iPhone 14 (2.1M)*; lowest by *Colgate Toothpaste (2K)*.

### 3. Dynamic Period-over-Period Comparison & Edit Interactions
* Built using **disconnected/inactive date tables (`Date Table 1` & `Date Table 2`)**, `USERELATIONSHIP` DAX logic, and custom **Edit Interactions** settings so users can independently select any two custom date ranges (`Date Filter 1` vs. `Date Filter 2`) without cross-filtering conflicts.
* Directly compares **Total Sales**, **Total Profit**, and **Total Quantity Sold** side-by-side via clustered column charts and comparative bar cards.

### 4. Granular Order-Level Explorer
* Detailed transactional table displaying `CustomerID`, `Order ID`, `Product ID`, `PromotionID`, `Date`, `Discount`, `Discount Percentage`, `Net Sales`, `Price per unit (INR)`, `Profit`, `Total Sales`, and `Units Sold`.
* Equipped with interactive slicers for **Date Range**, **Customer Name**, **Product Name**, and **Promotion Name**.

---

## 🗂️ Data Model & Star Schema
The semantic model consists of **7 tables** (1 Fact table, 5 Dimension tables, and a dedicated Measures table):

* **`Fact Table`:** 3,510 transactional rows containing `Order ID`, `Date (dd/mm/yyyy)`, `CustomerID`, `Product ID`, `PromotionID`, `Units Sold`, `Price per unit (INR)`, `Total Sales`, `Discount`, `Discount Percentage`, `Net Sales`, and `Profit` (calculated at 10% of Net Sales).
* **`Dim Product`:** 30 SKUs (`P001`–`P030`) across 8 product lines with unit pricing in INR.
* **`Dim Customers`:** 50 customer profiles with `City`, `State`, `Pincode`, `EmailID`, and `Phone Number`.
* **`Dim Promotion`:** Promotional campaign details (`Promotion Name`, `Ad Type`, `Coupon Code`, `Percentage`, `Price Reduction Type`).
* **`Date Table 1` & `Date Table 2`:** Dedicated calendar tables enabling independent dual-period filtering.
* **`Measures Table`:** Centralized folder housing explicit DAX measures.

---

## 🧮 Key DAX Measures

```dax
-- Period 2 Quantity Sold (using inactive relationship)
Quantity Sold = 
CALCULATE(
    SUM('Fact Table'[Units Sold]),
    ALL('Date Table 1'),
    USERELATIONSHIP('Date Table 2'[Date], 'Fact Table'[Date (dd/mm/yyyy)])
)

-- Period 2 Net Sales (using inactive relationship)
Sum of Net sales = 
CALCULATE(
    SUM('Fact Table'[Net Sales   ]),
    ALL('Date Table 1'),
    USERELATIONSHIP('Date Table 2'[Date], 'Fact Table'[Date (dd/mm/yyyy)])
)

-- Period 2 Total Profit (using inactive relationship)
Total Profit = 
CALCULATE(
    SUM('Fact Table'[Profit ]),
    ALL('Date Table 1'),
    USERELATIONSHIP('Date Table 2'[Date], 'Fact Table'[Date (dd/mm/yyyy)])
)
```

---

## 🛠️ Tools & Skills Demonstrated
* **Power BI Desktop:** Star schema data modeling, inactive relationship management (`USERELATIONSHIP`), custom **Edit Interactions**, and multi-page UX design.
* **Power Query (M):** ETL transformations, whitespace trimming, and calculated columns (`Total Sales`, `Discount`, `Net Sales`, `Profit`, `Order ID`).
* **DAX:** Context transition with `CALCULATE` and `ALL` for custom period-over-period benchmarking.

---

## 📁 Project Structure
```text
├── images/
│   ├── overview_dashboard.png
│   ├── top_bottom_products.png
│   ├── period_comparison.png
│   ├── edit_interactions_comparison.png
│   └── order_details_table.png
├── README.md
├── project-1.pbix
└── Store-Data.xlsx
```

---

## 📸 Dashboard Screenshots

### 1. Executive Overview & Sales Trends
![Executive Overview & Sales Trends](images/overview_dashboard.png)

### 2. Top & Bottom 5 Products Analysis
![Top & Bottom 5 Products Analysis](images/top_bottom_products.png)

### 3. Dual-Date Period Comparison
![Dual-Date Period Comparison](images/period_comparison.png)

### 4. Edit Interactions Dual-Period Bar Comparison
![Edit Interactions Dual-Period Bar Comparison](images/edit_interactions_comparison.png)

### 5. Interactive Order Explorer
![Interactive Order Explorer](images/order_details_table.png)

---

## 💡 Key Takeaways
* **Electronics drive revenue:** the top 5 products by Net Sales are phones, laptops and a TV, led by Apple iPhone 14.
* **Volume and value differ:** clothing and accessories such as Raymond Suit sell many units but do not appear in the top 5 by Net Sales.
* **Personal care adds little revenue:** Colgate Toothpaste and Dove Soap Pack are at the bottom for Net Sales and Profit.
* **Discount size varies widely:** Weekend Flash Sale and Clearance Sale give the highest average discount value, so their return should be reviewed.
* **Profit follows Net Sales exactly** because it is defined as 10% of Net Sales; it does not reflect real product costs.
