-- ============================================
-- Employee Attrition Analysis - SQL Queries
-- Dataset: IBM HR Analytics Employee Attrition
-- ============================================

-- 1. Overall attrition rate
SELECT 
    Attrition,
    COUNT(*) AS total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct
FROM employees
GROUP BY Attrition;

-- 2. Attrition by department
SELECT 
    Department,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY Department;

-- 3. Attrition by job role
SELECT 
    JobRole,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM employees
GROUP BY JobRole
ORDER BY churned DESC;

-- 4. Average tenure by attrition
SELECT 
    Attrition,
    ROUND(AVG(YearsAtCompany), 2) AS avg_tenure
FROM employees
GROUP BY Attrition;

-- 5. Overtime impact on attrition
SELECT 
    OverTime,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY OverTime;

-- 6. Attrition by salary band
SELECT 
    CASE 
        WHEN MonthlyIncome < 3000 THEN 'Low'
        WHEN MonthlyIncome BETWEEN 3000 AND 7000 THEN 'Mid'
        ELSE 'High'
    END AS salary_band,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY salary_band;

-- 7. Attrition by age group
SELECT 
    CASE 
        WHEN Age < 30 THEN 'Under 30'
        WHEN Age BETWEEN 30 AND 40 THEN '30-40'
        ELSE 'Over 40'
    END AS age_group,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM employees
GROUP BY age_group;

-- 8. Top churned job roles with avg income
SELECT 
    JobRole,
    ROUND(AVG(MonthlyIncome), 2) AS avg_income,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM employees
GROUP BY JobRole
ORDER BY churned DESC
LIMIT 5;

-- 9. Attrition by years at company bucket
SELECT 
    CASE 
        WHEN YearsAtCompany <= 2 THEN '0-2 yrs'
        WHEN YearsAtCompany BETWEEN 3 AND 5 THEN '3-5 yrs'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 yrs'
        ELSE '10+ yrs'
    END AS tenure_bucket,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned
FROM employees
GROUP BY tenure_bucket;

-- 10. Work-life balance vs attrition
SELECT 
    WorkLifeBalance,
    COUNT(*) AS total,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS churned,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS attrition_rate
FROM employees
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;
