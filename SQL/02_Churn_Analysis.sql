
-- Customer Churn & Retention Analysis
-- SQL Script 02: Business Churn Analysis

-- 1. Overall Churn and Retention KPIs
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    COUNT(*) FILTER (WHERE churn = 'No') AS retained_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS churn_rate,
    ROUND(AVG(monthly_charges), 2) AS avg_monthly_charges,
    ROUND(AVG(tenure), 2) AS avg_tenure_months
FROM telco_churn_raw;


-- 2. Churn by Contract Type
SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM telco_churn_raw
GROUP BY contract
ORDER BY churn_rate DESC;


-- 3. Churn by Tenure Group
SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 36 THEN '25-36 Months'
        WHEN tenure <= 48 THEN '37-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM telco_churn_raw
GROUP BY 1
ORDER BY MIN(tenure);


-- 4. Churn by Monthly Charges
SELECT
    CASE
        WHEN monthly_charges < 35 THEN 'Below $35'
        WHEN monthly_charges < 70 THEN '$35-$69.99'
        WHEN monthly_charges < 100 THEN '$70-$99.99'
        ELSE '$100 and above'
    END AS monthly_charge_group,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM telco_churn_raw
GROUP BY 1
ORDER BY MIN(monthly_charges);


-- 5. Churn by Internet Service
SELECT
    internet_service,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*), 2
    ) AS churn_rate
FROM telco_churn_raw
GROUP BY internet_service
ORDER BY churn_rate DESC;
