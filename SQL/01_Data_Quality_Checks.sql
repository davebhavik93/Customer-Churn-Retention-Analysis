
-- Customer Churn & Retention Analysis
-- SQL Script 01: Data Quality Checks

-- 1. Check total number of records
SELECT COUNT(*) AS total_records
FROM telco_churn_raw;

-- 2. Check duplicate customer IDs
SELECT customer_id, COUNT(*) AS record_count
FROM telco_churn_raw
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 3. Check missing values
SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE gender IS NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE tenure IS NULL) AS missing_tenure,
    COUNT(*) FILTER (WHERE monthly_charges IS NULL) AS missing_monthly_charges,
    COUNT(*) FILTER (
        WHERE total_charges IS NULL OR TRIM(total_charges) = ''
    ) AS missing_total_charges,
    COUNT(*) FILTER (WHERE churn IS NULL) AS missing_churn
FROM telco_churn_raw;

-- 4. Check churn distribution
SELECT
    churn,
    COUNT(*) AS total_customers
FROM telco_churn_raw
GROUP BY churn;
