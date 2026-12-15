CREATE DATABASE hr_analytics;
use hr_analytics;
select count(*) from hr;
select * from hr limit 5;
SELECT
    COUNT(*)                          AS total_employees,
    SUM(AttritionFlag)                AS employees_left,
    ROUND(AVG(AttritionFlag) * 100, 2) AS attrition_pct,
    ROUND(AVG(MonthlyIncome), 0)      AS avg_income
FROM hr;

SELECT
    Department,
    COUNT(*)                           AS employees,
    SUM(AttritionFlag)                 AS employees_left,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY Department
ORDER BY attrition_pct DESC;

SELECT
    Overtime,
    COUNT(*)                           AS employees,
    SUM(AttritionFlag)                 AS employees_left,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY overtime
ORDER BY attrition_pct DESC;
SELECT
    agegroup,
    COUNT(*)                           AS employees,
    SUM(AttritionFlag)                 AS employees_left,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY Agegroup
ORDER BY attrition_pct DESC;

SELECT
    incomeband,
    COUNT(*)                           AS employees,
    SUM(AttritionFlag)                 AS employees_left,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY incomeband
ORDER BY attrition_pct DESC;

SELECT
    Attrition,
    COUNT(*)                         AS employees,
    ROUND(AVG(MonthlyIncome), 0)     AS avg_income,
    ROUND(AVG(YearsAtCompany), 1)    AS avg_tenure_years,
    ROUND(AVG(Age), 1)               AS avg_age
FROM hr
GROUP BY Attrition;

SELECT
    CASE
        WHEN OverTime = 'Yes' AND MonthlyIncome < 3000 THEN 'High Risk'
        WHEN OverTime = 'Yes' OR MonthlyIncome < 3000  THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_group,
    COUNT(*)                           AS employees,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY risk_group
ORDER BY attrition_pct DESC;

SELECT
    Department,
    OverTime,
    COUNT(*)                           AS employees,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct
FROM hr
GROUP BY Department, OverTime
ORDER BY Department, attrition_pct DESC;

SELECT
    JobRole,
    COUNT(*)                           AS employees,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct,
    RANK() OVER (ORDER BY AVG(AttritionFlag) DESC) AS risk_rank
FROM hr
GROUP BY JobRole;

SELECT
    Department,
    JobRole,
    ROUND(AVG(AttritionFlag) * 100, 1) AS attrition_pct,
    RANK() OVER (PARTITION BY Department ORDER BY AVG(AttritionFlag) DESC) AS rank_in_dept
FROM hr
GROUP BY Department, JobRole;

WITH role_stats AS (
    SELECT
        JobRole,
        COUNT(*)                     AS employees,
        AVG(AttritionFlag) * 100     AS attrition_pct
    FROM hr
    GROUP BY JobRole
)
SELECT
    JobRole,
    employees,
    ROUND(attrition_pct, 1) AS attrition_pct
FROM role_stats
WHERE attrition_pct > (SELECT AVG(AttritionFlag) * 100 FROM hr)
ORDER BY attrition_pct DESC;