-- Total number of students
SELECT COUNT(*) AS total_students
FROM students;
-- Average final grade
SELECT
    ROUND(AVG(G3), 2) AS average_final_grade
FROM students;
-- Highest and lowest final grades
SELECT
    MAX(G3) AS highest_grade,
    MIN(G3) AS lowest_grade
FROM students;
-- Successful students
SELECT COUNT(*) AS successful_students
FROM students
WHERE G3 >= 10;
-- Failed students
SELECT COUNT(*) AS failed_students
FROM students
WHERE G3 < 10;
-- Average final grade by study time
SELECT
    studytime,
    COUNT(*) AS number_of_students,
    ROUND(AVG(G3), 2) AS average_final_grade
FROM students
GROUP BY studytime
ORDER BY studytime;
-- Average final grade by number of absences
SELECT
    CASE
        WHEN absences = 0 THEN '0 absences'
        WHEN absences BETWEEN 1 AND 5 THEN '1-5 absences'
        WHEN absences BETWEEN 6 AND 10 THEN '6-10 absences'
        ELSE 'More than 10 absences'
    END AS absence_group,
    COUNT(*) AS number_of_students,
    ROUND(AVG(G3), 2) AS average_final_grade
FROM students
GROUP BY absence_group
ORDER BY average_final_grade DESC;
-- Average grades across the school year
SELECT
    ROUND(AVG(G1), 2) AS average_G1,
    ROUND(AVG(G2), 2) AS average_G2,
    ROUND(AVG(G3), 2) AS average_G3
FROM students;
-- Students with the highest final grades
SELECT
    school,
    sex,
    age,
    studytime,
    absences,
    G1,
    G2,
    G3
FROM students
ORDER BY G3 DESC
LIMIT 10;
-- Average final grade based on G2 performance
SELECT
    CASE
        WHEN G2 < 10 THEN 'Below 10'
        WHEN G2 BETWEEN 10 AND 14 THEN '10-14'
        ELSE '15+'
    END AS G2_group,
    COUNT(*) AS number_of_students,
    ROUND(AVG(G3), 2) AS average_G3
FROM students
GROUP BY G2_group
ORDER BY average_G3 DESC;
-- Student performance classification
SELECT
    CASE
        WHEN G3 < 10 THEN 'Failed'
        WHEN G3 < 14 THEN 'Average'
        WHEN G3 < 18 THEN 'Good'
        ELSE 'Excellent'
    END AS performance_level,
    COUNT(*) AS number_of_students,
    ROUND(AVG(G3), 2) AS average_grade
FROM students
GROUP BY performance_level
ORDER BY average_grade DESC;
-- Success rate by study time
SELECT
    studytime,
    COUNT(*) AS total_students,
    SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) AS successful_students,
    ROUND(
        100.0 * SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS success_rate
FROM students
GROUP BY studytime
ORDER BY studytime;
-- Success rate by absence group
SELECT
    CASE
        WHEN absences = 0 THEN '0 absences'
        WHEN absences BETWEEN 1 AND 5 THEN '1-5 absences'
        WHEN absences BETWEEN 6 AND 10 THEN '6-10 absences'
        ELSE 'More than 10 absences'
    END AS absence_group,

    COUNT(*) AS total_students,

    SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) AS successful_students,

    ROUND(
        100.0 * SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS success_rate

FROM students

GROUP BY absence_group

ORDER BY success_rate DESC;
-- High-performing students with many absences
SELECT
    school,
    sex,
    age,
    studytime,
    absences,
    G1,
    G2,
    G3
FROM students
WHERE G3 >= 15
  AND absences > 10
ORDER BY G3 DESC;