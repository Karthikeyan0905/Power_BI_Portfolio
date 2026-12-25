# 🏦 Loan Default Risk Analysis (Power BI)

## 📌 Project Overview
A 3-page Power BI report on **255,347 loan records** (2013–2018) with a total loan amount of about **32.58 billion**. It studies who borrows, how much, and which groups default more often. The overall default rate is **11.61%**.

## 🎯 Business Questions
* How is the loan amount spread across loan purpose, age, credit score and income?
* Which applicant groups carry higher default risk?
* How do loan amounts and defaults change year on year?

## 📊 Dashboard Pages

### 1. Loan Default & Overview
![Loan Default Overview](Images/Loan-Default-OverView.png)

### 2. Applicant Demographics & Financial Profile
![Applicant Demographics](Images/Applicant-Demographics-%26-Financial-Profile.png)

### 3. Financial Risk Metrics
![Financial Risk Metrics](Images/Financial-Risk-Metrics.png)

## 🧹 Data Preparation
Calculated columns group the raw values:

| Column | Groups |
|---|---|
| Age Groups | Teen (≤19), Adults (20–39), Middle Age Adults (40–58), Senior Citizens (59+) |
| Credit Score bins | Very Low (≤400), Low (401–450), Medium (451–650), High (651+) |
| Income Bracket | Low (<30K), Medium (30K–60K), High (60K+) |

## 🧮 Key DAX Measure
```dax
Default Rate by Year =
VAR totalloans =
    CALCULATE(COUNTROWS('Loan_default'), ALLEXCEPT('Loan_default', 'Loan_default'[Year]))
VAR default =
    CALCULATE(COUNTROWS(FILTER('Loan_default', 'Loan_default'[Default] = TRUE())),
        ALLEXCEPT('Loan_default', 'Loan_default'[Year]))
RETURN DIVIDE(default, totalloans) * 100
```

## 💡 Key Takeaways
*Default rates below are calculated within each group from `Loan_default.csv`.*
* **Age is a strong signal:** default rate is 22.14% for Teens, 16.69% for Adults, 8.86% for Middle Age Adults and 5.19% for Senior Citizens.
* **Low income means higher risk:** 21.96% for Low Income against 9.50% for High Income.
* **Employment matters:** Unemployed applicants default at 13.55%, Full-time at 9.46%.
* **Credit score helps, but less:** 13.31% for Very Low against 10.44% for High.
* **Stable over time:** the yearly default rate stays between about 11.5% and 11.75%.
* **Suggestion:** apply closer checks to young, low-income and unemployed applicants.

## 🛠️ Tools & Skills
Power BI Desktop, DAX (CALCULATE, ALLEXCEPT, SUMX, AVERAGEX, MEDIANX, DATESYTD), calculated columns, decomposition tree.

## 📁 Project Structure
```text
├── Images/
├── Loan-Project-2.pbix
├── Loan_default.csv
└── README.md
```
