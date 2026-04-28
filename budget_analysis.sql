
-- Australian Government Budget SQL Analysis
-- 2024-25 Portfolio Budget Statements

-- 1. Total budget by portfolio
SELECT portfolio, SUM(yr_2024_25)/1000000 AS budget_billions
FROM budget_2425
GROUP BY portfolio
ORDER BY budget_billions DESC;

-- 2. Top 5 departments by spending
SELECT department, SUM(yr_2024_25)/1000000 AS budget_billions
FROM budget_2425
GROUP BY department
ORDER BY budget_billions DESC
LIMIT 5;

-- 3. Budget by expense type
SELECT expense_type, SUM(yr_2024_25)/1000000 AS budget_billions
FROM budget_2425
GROUP BY expense_type
ORDER BY budget_billions DESC;

-- 4. Year on year budget growth
SELECT 
    SUM(yr_2023_24)/1000000 AS actual_2023_24,
    SUM(yr_2024_25)/1000000 AS budget_2024_25,
    SUM(yr_2025_26)/1000000 AS forecast_2025_26,
    SUM(yr_2026_27)/1000000 AS forecast_2026_27,
    SUM(yr_2027_28)/1000000 AS forecast_2027_28
FROM budget_2425;

-- 5. Portfolios with budget cuts (2024-25 vs 2025-26)
SELECT portfolio,
    SUM(yr_2024_25)/1000000 AS budget_2024_25,
    SUM(yr_2025_26)/1000000 AS forecast_2025_26,
    (SUM(yr_2025_26) - SUM(yr_2024_25))/1000000 AS change_billions
FROM budget_2425
GROUP BY portfolio
ORDER BY change_billions ASC;

-- 6. Defence budget breakdown by program
SELECT program, SUM(yr_2024_25)/1000000 AS budget_billions
FROM budget_2425
WHERE portfolio = 'Defence'
GROUP BY program
ORDER BY budget_billions DESC
LIMIT 10;

-- 7. Social Services breakdown
SELECT program, SUM(yr_2024_25)/1000000 AS budget_billions
FROM budget_2425
WHERE portfolio = 'Social Services'
GROUP BY program
ORDER BY budget_billions DESC
LIMIT 10;

-- 8. Administered vs Departmental expenses comparison
SELECT expense_type,
    SUM(yr_2024_25)/1000000 AS yr_2024_25,
    SUM(yr_2025_26)/1000000 AS yr_2025_26,
    (SUM(yr_2025_26)-SUM(yr_2024_25))/1000000 AS change
FROM budget_2425
GROUP BY expense_type
ORDER BY yr_2024_25 DESC;
