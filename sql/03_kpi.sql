-- Main project KPIs

SELECT
    COUNT(*) AS total_students,
    ROUND(AVG(G3), 2) AS average_final_grade,
    MAX(G3) AS highest_grade,
    MIN(G3) AS lowest_grade,
    SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) AS successful_students,
    SUM(CASE WHEN G3 < 10 THEN 1 ELSE 0 END) AS failed_students,
    ROUND(
        100.0 * SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS success_rate
FROM students;
-- =========================================
-- STUDENT PERFORMANCE - MAIN KPIs
-- =========================================

SELECT
    COUNT(*) AS total_students,

    ROUND(AVG(G3), 2) AS average_final_grade,

    ROUND(
        100.0 * SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS success_rate,

    MAX(G3) AS highest_grade,

    ROUND(
        AVG(G3) FILTER (WHERE studytime >= 3),
        2
    ) AS avg_grade_high_studytime

FROM students;