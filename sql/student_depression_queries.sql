-- ============================================================================
-- Student Mental Health & Academic Stress Analysis (Tableau Data Source Queries)
-- Database: [Tableau Project] | Table: dbo.[Depression+Student+Dataset]
-- ============================================================================

-- 1. Overall Student Cohort & Depression Rate Summary
SELECT
    Age_Group,
    Gender,
    COUNT(Index_Column) AS TotalStudents,
    SUM(CASE WHEN Depression = 'Yes' THEN 1 ELSE 0 END) AS DepressedStudents,
    ROUND(
        100.0 * SUM(CASE WHEN Depression = 'Yes' THEN 1 ELSE 0 END) / NULLIF(COUNT(Index_Column), 0),
        2
    ) AS DepressionRatePct
FROM dbo.[Depression+Student+Dataset]
GROUP BY Age_Group, Gender
ORDER BY Age_Group, Gender;

-- 2. Academic Pressure & Student Count (Worksheet: AP & SC)
SELECT
    Academic_Pressure,
    COUNT(Index_Column) AS StudentCount
FROM dbo.[Depression+Student+Dataset]
GROUP BY Academic_Pressure
ORDER BY Academic_Pressure;

-- 3. Financial Stress & Student Count (Worksheet: FS & SC)
SELECT
    Financial_Stress,
    COUNT(Index_Column) AS StudentCount
FROM dbo.[Depression+Student+Dataset]
GROUP BY Financial_Stress
ORDER BY Financial_Stress;

-- 4. Sleep Duration & Student Count (Worksheet: SD & SC)
SELECT
    Sleep_Duration,
    COUNT(Index_Column) AS StudentCount,
    ROUND(100.0 * COUNT(Index_Column) / SUM(COUNT(Index_Column)) OVER (), 2) AS SharePct
FROM dbo.[Depression+Student+Dataset]
GROUP BY Sleep_Duration
ORDER BY StudentCount DESC;

-- 5. Study Hours & Student Count (Worksheet: SH & SC)
SELECT
    Study_Hours,
    COUNT(Index_Column) AS StudentCount
FROM dbo.[Depression+Student+Dataset]
GROUP BY Study_Hours
ORDER BY Study_Hours;

-- 6. Study Satisfaction & Student Count (Worksheet: SS & SC)
SELECT
    Study_Satisfaction,
    COUNT(Index_Column) AS StudentCount
FROM dbo.[Depression+Student+Dataset]
GROUP BY Study_Satisfaction
ORDER BY Study_Satisfaction;

-- 7. Multi-Factor Stress & Lifestyle Cross-Tabulation
SELECT
    Academic_Pressure,
    Financial_Stress,
    Sleep_Duration,
    Dietary_Habits,
    COUNT(Index_Column) AS StudentCount
FROM dbo.[Depression+Student+Dataset]
GROUP BY Academic_Pressure, Financial_Stress, Sleep_Duration, Dietary_Habits
ORDER BY Academic_Pressure DESC, Financial_Stress DESC;
