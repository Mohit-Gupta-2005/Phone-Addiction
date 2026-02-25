CREATE DATABASE DIGITAL_BEHAVIOR;
USE DIGITAL_BEHAVIOR ; 


-- 1.Overall KPIs

SELECT 
    COUNT(*) AS total_users,
    ROUND(AVG(Daily_Phone_Hours),2) AS avg_phone_hours,
    ROUND(AVG(Sleep_Hours),2) AS avg_sleep_hours,
    ROUND(AVG(Stress_Level),2) AS avg_stress,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR;

-- 2. Productivity by Gender

SELECT 
    Gender,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY Gender
ORDER BY avg_productivity DESC;

-- 3. Productivity by Device Type

SELECT 
    Device_Type,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY Device_Type
ORDER BY avg_productivity DESC;

-- 4. Phone Usage Category Analysis

SELECT 
    CASE 
        WHEN Daily_Phone_Hours < 3 THEN 'Low Usage'
        WHEN Daily_Phone_Hours BETWEEN 3 AND 6 THEN 'Moderate Usage'
        ELSE 'High Usage'
    END AS usage_category,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY usage_category
ORDER BY avg_productivity DESC;

-- 5. Sleep Category vs Productivity

SELECT 
    CASE 
        WHEN Sleep_Hours < 6 THEN 'Low Sleep'
        WHEN Sleep_Hours BETWEEN 6 AND 8 THEN 'Normal Sleep'
        ELSE 'High Sleep'
    END AS sleep_category,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY sleep_category;

-- 6. Stress Category vs Productivity

SELECT 
    CASE 
        WHEN Stress_Level <= 4 THEN 'Low Stress'
        WHEN Stress_Level BETWEEN 5 AND 7 THEN 'Medium Stress'
        ELSE 'High Stress'
    END AS stress_category,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY stress_category;

-- 7. Rank Occupations by Productivity

SELECT 
    Occupation,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity,
    DENSE_RANK() OVER (ORDER BY AVG(Work_Productivity_Score) DESC) AS productivity_rank
FROM DIGITAL_BEHAVIOR
GROUP BY Occupation;

-- 8. Top 10% Most Productive Users

SELECT *
FROM (
    SELECT *,
           NTILE(10) OVER (ORDER BY Work_Productivity_Score DESC) AS productivity_bucket
    FROM DIGITAL_BEHAVIOR
) t
WHERE productivity_bucket = 1;

-- 9. Bottom 10% Productivity Users

SELECT *
FROM (
    SELECT *,
           NTILE(10) OVER (ORDER BY Work_Productivity_Score ASC) AS productivity_bucket
    FROM DIGITAL_BEHAVIOR
) t
WHERE productivity_bucket = 1;

-- 10. High Risk Users Count

SELECT COUNT(*) AS high_risk_users
FROM DIGITAL_BEHAVIOR
WHERE Daily_Phone_Hours > 6
AND Sleep_Hours < 6
AND Stress_Level > 7;

-- 11. Percentage of Heavy Users

SELECT 
    ROUND(
        SUM(CASE WHEN Daily_Phone_Hours > 6 THEN 1 ELSE 0 END) 
        / COUNT(*) * 100,2
    ) AS heavy_user_percentage
FROM DIGITAL_BEHAVIOR;

-- 12. Occupations with Highest Stress & Low Productivity

SELECT 
    Occupation,
    ROUND(AVG(Stress_Level),2) AS avg_stress,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY Occupation
ORDER BY avg_stress DESC, avg_productivity ASC;

-- 13. Productivity Trend by Social Media Usage

SELECT 
    CASE 
        WHEN Social_Media_Hours < 2 THEN 'Low SM Usage'
        WHEN Social_Media_Hours BETWEEN 2 AND 5 THEN 'Moderate SM Usage'
        ELSE 'High SM Usage'
    END AS sm_category,
    ROUND(AVG(Work_Productivity_Score),2) AS avg_productivity
FROM DIGITAL_BEHAVIOR
GROUP BY sm_category;






