
-- Customer Churn & Retention Analysis
-- SQL Script 03: Create Cleaned Analysis Table

DROP TABLE IF EXISTS telco_churn_clean;

CREATE TABLE telco_churn_clean AS
SELECT
    customer_id,
    gender,
    senior_citizen,
    partner,
    dependents,
    tenure,
    phone_service,
    multiple_lines,
    internet_service,
    online_security,
    online_backup,
    device_protection,
    tech_support,
    streaming_tv,
    streaming_movies,
    contract,
    paperless_billing,
    payment_method,
    monthly_charges,

    NULLIF(TRIM(total_charges), '')::NUMERIC(10,2)
        AS total_charges,

    churn
FROM telco_churn_raw;

-- Verify cleaned table
SELECT COUNT(*) AS total_records
FROM telco_churn_clean;

-- Check missing Total Charges
SELECT COUNT(*) AS missing_total_charges
FROM telco_churn_clean
WHERE total_charges IS NULL;
