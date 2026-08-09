-- Students performing above the overall average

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
WHERE G3 > (
    SELECT AVG(G3)
    FROM students
)
ORDER BY G3 DESC;

-- Success rate by study time using a CTE

WITH studytime_analysis AS (
    SELECT
        studytime,
        COUNT(*) AS total_students,
        SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) AS successful_students
    FROM students
    GROUP BY studytime
)

SELECT
    studytime,
    total_students,
    successful_students,
    ROUND(
        100.0 * successful_students / total_students,
        2
    ) AS success_rate
FROM studytime_analysis
ORDER BY studytime;
-- Compare study time and absence patterns

WITH studytime_stats AS (
    SELECT
        studytime,
        COUNT(*) AS students_count,
        ROUND(AVG(G3), 2) AS average_grade
    FROM students
    GROUP BY studytime
),

absence_stats AS (
    SELECT
        studytime,
        ROUND(AVG(absences), 2) AS average_absences
    FROM students
    GROUP BY studytime
)

SELECT
    s.studytime,
    s.students_count,
    s.average_grade,
    a.average_absences
FROM studytime_stats s
JOIN absence_stats a
    ON s.studytime = a.studytime
ORDER BY s.studytime;
-- Profile of high-performing students

WITH high_performers AS (
    SELECT
        *
    FROM students
    WHERE G3 >= 15
)

SELECT
    COUNT(*) AS high_performing_students,
    ROUND(AVG(age), 2) AS average_age,
    ROUND(AVG(studytime), 2) AS average_studytime,
    ROUND(AVG(absences), 2) AS average_absences,
    ROUND(AVG(G1), 2) AS average_G1,
    ROUND(AVG(G2), 2) AS average_G2,
    ROUND(AVG(G3), 2) AS average_G3
FROM high_performers;
-- High study time vs overall performance

WITH high_studytime AS (
    SELECT
        AVG(G3) AS high_studytime_average
    FROM students
    WHERE studytime >= 3
)

SELECT
    high_studytime_average,
    (
        SELECT ROUND(AVG(G3), 2)
        FROM students
    ) AS overall_average,
    ROUND(
        high_studytime_average
        - (
            SELECT AVG(G3)
            FROM students
        ),
        2
    ) AS difference
FROM high_studytime;