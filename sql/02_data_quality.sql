-- Check number of rows
SELECT COUNT(*) AS total_rows
FROM students;
-- Check NULL values
SELECT
    COUNT(*) FILTER (WHERE school IS NULL) AS school_null,
    COUNT(*) FILTER (WHERE sex IS NULL) AS sex_null,
    COUNT(*) FILTER (WHERE age IS NULL) AS age_null,
    COUNT(*) FILTER (WHERE studytime IS NULL) AS studytime_null,
    COUNT(*) FILTER (WHERE failures IS NULL) AS failures_null,
    COUNT(*) FILTER (WHERE absences IS NULL) AS absences_null,
    COUNT(*) FILTER (WHERE G1 IS NULL) AS G1_null,
    COUNT(*) FILTER (WHERE G2 IS NULL) AS G2_null,
    COUNT(*) FILTER (WHERE G3 IS NULL) AS G3_null
FROM students;
-- Check duplicate rows
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (school, sex, age, address, famsize, Pstatus,
                    Medu, Fedu, Mjob, Fjob, reason, guardian,
                    traveltime, studytime, failures, schoolsup,
                    famsup, paid, activities, nursery, higher,
                    internet, romantic, famrel, freetime, goout,
                    Dalc, Walc, health, absences, G1, G2, G3))
    AS unique_rows
FROM students;
-- Check grade ranges
SELECT
    MIN(G1) AS min_G1,
    MAX(G1) AS max_G1,
    MIN(G2) AS min_G2,
    MAX(G2) AS max_G2,
    MIN(G3) AS min_G3,
    MAX(G3) AS max_G3
FROM students;
-- Find invalid grades
SELECT *
FROM students
WHERE G1 NOT BETWEEN 0 AND 20
   OR G2 NOT BETWEEN 0 AND 20
   OR G3 NOT BETWEEN 0 AND 20;
   -- Check age distribution
SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    AVG(age) AS average_age
FROM students;
-- Find unusual ages
SELECT *
FROM students
WHERE age < 15
   OR age > 22;
-- Check absences
SELECT
    MIN(absences) AS minimum_absences,
    MAX(absences) AS maximum_absences,
    ROUND(AVG(absences), 2) AS average_absences
FROM students;
-- Find invalid absences
SELECT *
FROM students
WHERE absences < 0;
-- Check study time values
SELECT
    studytime,
    COUNT(*) AS number_of_students
FROM students
GROUP BY studytime
ORDER BY studytime;
-- Find invalid study time values
SELECT *
FROM students
WHERE studytime NOT BETWEEN 1 AND 4;
-- Check school categories
SELECT
    school,
    COUNT(*) AS number_of_students
FROM students
GROUP BY school
ORDER BY number_of_students DESC;
-- Check gender categories
SELECT
    sex,
    COUNT(*) AS number_of_students
FROM students
GROUP BY sex
ORDER BY number_of_students DESC;
SELECT DISTINCT school
FROM students;
SELECT DISTINCT sex
FROM students;
SELECT DISTINCT address
FROM students;
SELECT DISTINCT Mjob
FROM students;
SELECT DISTINCT Fjob
FROM students;
SELECT
    COUNT(*) FILTER (WHERE school IS NULL) AS school_null,
    COUNT(*) FILTER (WHERE sex IS NULL) AS sex_null,
    COUNT(*) FILTER (WHERE age IS NULL) AS age_null,
    COUNT(*) FILTER (WHERE studytime IS NULL) AS studytime_null,
    COUNT(*) FILTER (WHERE absences IS NULL) AS absences_null,
    COUNT(*) FILTER (WHERE G1 IS NULL) AS G1_null,
    COUNT(*) FILTER (WHERE G2 IS NULL) AS G2_null,
    COUNT(*) FILTER (WHERE G3 IS NULL) AS G3_null
FROM students;
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT (school, sex, age, address, famsize, Pstatus,
                    Medu, Fedu, Mjob, Fjob, reason, guardian,
                    traveltime, studytime, failures, schoolsup,
                    famsup, paid, activities, nursery, higher,
                    internet, romantic, famrel, freetime, goout,
                    Dalc, Walc, health, absences, G1, G2, G3))
    AS unique_rows
FROM students;
SELECT *
FROM students
WHERE G1 NOT BETWEEN 0 AND 20
   OR G2 NOT BETWEEN 0 AND 20
   OR G3 NOT BETWEEN 0 AND 20;
   SELECT *
FROM students
WHERE age < 15 OR age > 22;
SELECT *
FROM students
WHERE absences < 0;
SELECT *
FROM students
WHERE studytime NOT BETWEEN 1 AND 4;   