-- ============================================================
-- Name:       Shimwa Elois Arnaud
-- Student ID: 20251IMA112
-- Group:      D
-- Project:    SafeRoad Kigali
-- Section:    Window Function Analytics
-- ============================================================

-- QUERY 1: Rank road types by crash frequency
-- Business question: Which road types record the most crashes?

SELECT
    ROAD_TYPE_ID,
    COUNT(*) AS TOTAL_CRASHES,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS CRASH_RANK
FROM "CRASH"
GROUP BY ROAD_TYPE_ID
ORDER BY CRASH_RANK;


-- QUERY 2: Rank time bands by crash frequency
-- Business question: Which time bands record the most crashes?

SELECT
    TIME_BAND_ID,
    COUNT(*) AS TOTAL_CRASHES,
    DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS TIME_RANK
FROM "CRASH"
GROUP BY TIME_BAND_ID
ORDER BY TIME_RANK;


-- QUERY 3: Compare crash counts with the previous time band
-- Business question: How does each time band's count compare
-- with the previous time band in ID order?

SELECT
    TIME_BAND_ID,
    TOTAL_CRASHES,
    LAG(TOTAL_CRASHES) OVER (ORDER BY TIME_BAND_ID)
        AS PREVIOUS_BAND_CRASHES
FROM (
    SELECT TIME_BAND_ID, COUNT(*) AS TOTAL_CRASHES
    FROM "CRASH"
    GROUP BY TIME_BAND_ID
)
ORDER BY TIME_BAND_ID;


-- QUERY 4: Running total of crashes by time band
-- Business question: How many crashes have accumulated
-- up to each time band in ID order?

SELECT
    TIME_BAND_ID,
    TOTAL_CRASHES,
    SUM(TOTAL_CRASHES) OVER (
        ORDER BY TIME_BAND_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM (
    SELECT TIME_BAND_ID, COUNT(*) AS TOTAL_CRASHES
    FROM "CRASH"
    GROUP BY TIME_BAND_ID
)
ORDER BY TIME_BAND_ID;