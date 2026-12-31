-- ============================================================================
-- iFood Marketing Campaign Analysis - SQLite Queries
-- Table: customers (2,208 cleaned customer records)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- (a) Conversion rate per campaign (Campaigns 1-6)
-- Every customer is treated as contacted in every campaign, so conversion rate
-- is the mean of each 0/1 acceptance indicator.
-- ----------------------------------------------------------------------------
SELECT
    AVG(AcceptedCmp1) AS cmp1_conversion_rate,
    AVG(AcceptedCmp2) AS cmp2_conversion_rate,
    AVG(AcceptedCmp3) AS cmp3_conversion_rate,
    AVG(AcceptedCmp4) AS cmp4_conversion_rate,
    AVG(AcceptedCmp5) AS cmp5_conversion_rate,
    AVG(Response)     AS cmp6_conversion_rate
FROM customers;

-- ----------------------------------------------------------------------------
-- (b) Campaign 6 (Response) conversion rate and size per segment
-- Computed separately for each of the 7 segment columns.
-- ----------------------------------------------------------------------------

-- b1. Age band
SELECT
    age_band AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY age_band
ORDER BY age_band;

-- b2. Income quartile
SELECT
    income_quartile AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY income_quartile
ORDER BY income_quartile;

-- b3. Education
SELECT
    education AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY education
ORDER BY education;

-- b4. Marital status
SELECT
    marital_status AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY marital_status
ORDER BY marital_status;

-- b5. Children flag (0 = no children at home, 1 = 1+ children/teens at home)
SELECT
    children_flag AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY children_flag
ORDER BY children_flag;

-- b6. Tenure year (enrollment year from Dt_Customer)
SELECT
    tenure_year AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY tenure_year
ORDER BY tenure_year;

-- b7. Combo segment (income_quartile x children_flag)
SELECT
    combo_segment AS segment_value,
    COUNT(*) AS segment_size,
    AVG(Response) AS campaign_6_conversion_rate
FROM customers
GROUP BY combo_segment
ORDER BY combo_segment;

-- ----------------------------------------------------------------------------
-- (c) Campaign 6 profit
-- Formula: (SUM(Response) * Z_Revenue) - (COUNT(*) * Z_CostContact)
-- Uses the actual Z_Revenue and Z_CostContact column values from the table.
-- ----------------------------------------------------------------------------
SELECT
    SUM(Response) AS total_conversions,
    COUNT(*) AS customers_contacted,
    MAX(Z_Revenue) AS z_revenue,
    MAX(Z_CostContact) AS z_cost_contact,
    (SUM(Response) * MAX(Z_Revenue)) - (COUNT(*) * MAX(Z_CostContact)) AS campaign_6_profit
FROM customers;
