# Customer Churn & Retention Analysis

## Project Overview

This project analyzes customer churn patterns for a telecommunications company using the IBM Telco Customer Churn dataset. The objective is to identify customer segments with higher churn rates, understand factors associated with customer attrition, and develop data-driven recommendations to improve customer retention.

The project demonstrates an end-to-end Business Analyst workflow, including business requirement analysis, data quality checks, SQL analysis, Python exploration, and Power BI dashboard development.

## Business Objectives

- Measure overall customer churn and retention.
- Identify customer segments with higher churn rates.
- Analyze the relationship between churn and contract type, tenure, monthly charges, and services.
- Identify opportunities to improve customer retention.
- Present findings through an interactive Power BI dashboard.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Power BI | Interactive dashboard and data visualization |
| PostgreSQL | Data quality checks and business analysis |
| Python (Pandas) | Data cleaning and exploratory data analysis |
| Jupyter Notebook | Python analysis and documentation |
| Microsoft Excel | Data dictionary and stakeholder analysis |

## Dashboard Preview

![Customer Churn Retention Dashboard](Screenshots/Customer%20Churn%20Retention%20Dashbaord1.png)

The Power BI dashboard includes:

**Key Performance Indicators**
- Total Customers
- Churned Customers
- Retained Customers
- Overall Churn Rate

**Churn Analysis**
- Customer Churn Distribution
- Churn Rate by Contract
- Churn Rate by Customer Tenure
- Churn Rate by Monthly Charges
- Churn Rate by Internet Service
- Churn Rate by Payment Method
- Churn Rate by Gender
- Churn Rate by Tech Support

**Interactive Filters**
- Contract Type
- Internet Service
- Senior Citizen

## Key Business Insights

The analysis identified several patterns:

- Customers with shorter tenure (0–12 months) have a high churn rate of **47.44% (1,037 out of 2,186 customers)**, highlighting the importance of early customer engagement and onboarding strategies.
- Customers with monthly charges between **$70 and $99.99** have a churn rate of **37.91%**, the highest among the monthly charge segments analyzed.
- Customers with monthly charges below **$35** have a comparatively lower churn rate of **10.86%**.

These findings suggest opportunities to strengthen onboarding, review pricing and service value, and introduce targeted retention initiatives.

For further details, see the business insights and recommendations document in the `Documentation` folder.

## Repository Structure

```text
Customer-Churn-Retention-Analysis/
│
├── Dataset/
│   └── Telco-Customer-Churn-Final.csv
│
├── Documentation/
│   ├── Customer-Churn-Business-Insights-and-Recommendations.docx
│   ├── Customer-Churn-Business-Questions-Analysis-Plan.docx
│   ├── Customer-Churn-Business-Requirements-Document.docx
│   ├── Customer-Churn-Data-Dictionary.xlsx
│   └── Customer-Churn-Stakeholder-Analysis.xlsx
│
├── PowerBI/
│   └── Customer_Churn_Retention_Analysis.pbix
│
├── Python/
│   ├── Customer_Churn_Analysis.ipynb
│   └── check_csv.py
│
├── SQL/
│   ├── 01_Data_Quality_Checks.sql
│   ├── 02_Churn_Analysis.sql
│   └── 03_Cleaned_Analysis_Table.sql
│
├── Screenshots/
│   └── Customer Churn Retention Dashbaord.png
│
└── README.md
```

## Project Workflow

1. **Business Understanding:** Defined business objectives, stakeholder requirements, and key analytical questions.
2. **Data Preparation:** Reviewed and cleaned the customer churn dataset.
3. **Data Quality Assessment:** Used SQL to check record counts, duplicates, missing values, and churn distribution.
4. **Exploratory Data Analysis:** Used Python and Pandas to explore customer characteristics and churn patterns.
5. **SQL Analysis:** Analyzed churn across customer segments and created a cleaned analysis table.
6. **Dashboard Development:** Built an interactive Power BI dashboard with KPI cards, charts, and slicers.
7. **Business Recommendations:** Translated analytical findings into actionable customer retention recommendations.

## How to Explore the Project

1. Review the business requirements and analysis plan in `Documentation`.
2. Open the Jupyter Notebook in `Python` to explore the Python analysis.
3. Review the SQL scripts in `SQL`. They use PostgreSQL syntax.
4. Open the `.pbix` file in Microsoft Power BI Desktop to explore the interactive dashboard.
5. Review the business insights and recommendations document.

## Dataset

The project uses the IBM Telco Customer Churn sample dataset, containing customer information, subscribed services, account details, and churn status.

The cleaned dataset used in this analysis is available in the `Dataset` folder.

## Author

**Bhavik Dave**

Business Analyst Aspirant | Data Analytics | Power BI | SQL | Python

- GitHub: https://github.com/davebhavik93
- Portfolio: https://github.com/davebhavik93/bhavikdave.github.io
