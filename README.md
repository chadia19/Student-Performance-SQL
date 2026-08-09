# 📊 Student Performance Analysis with SQL

## 📌 Project Overview

This project analyzes student academic performance using PostgreSQL and SQL.

The objective is to explore student data, assess data quality, calculate key performance indicators (KPIs), and identify patterns related to academic performance.

The project demonstrates practical SQL skills used in Data Analyst workflows.

---

## 🎯 Objectives

The main objectives of this project are:

- Explore and understand the dataset
- Verify data quality
- Analyze student grades
- Analyze study time and absences
- Calculate key performance indicators
- Identify factors associated with academic success
- Practice intermediate and advanced SQL techniques

---

## 🗂️ Dataset

The dataset contains information about **395 students** and includes:

- Student demographics
- Study time
- Absences
- Previous grades
- Final grade
- Family and school information

### Main grade variables

| Variable | Description |
|---|---|
| G1 | First period grade |
| G2 | Second period grade |
| G3 | Final grade |

The final grade `G3` is used as the main performance indicator.

---

## 🛠️ Technologies Used

- PostgreSQL 18
- SQL
- Visual Studio Code
- Git & GitHub

---

## 🔍 Data Quality

The dataset was checked for:

- Missing values
- Duplicate records
- Invalid grades
- Invalid ages
- Negative absences
- Invalid study-time values
- Unexpected categorical values

### Results

| Quality Check | Result |
|---|---|
| Total records | 395 |
| Missing values | 0 |
| Duplicate records | 0 |
| Invalid grades | 0 |
| Invalid ages | 0 |
| Negative absences | 0 |
| Invalid study time | 0 |

No major data quality issues were identified.

---

## 📊 Key Performance Indicators

| KPI | Result |
|---|---:|
| Total students | 395 |
| Average final grade | 10.42 / 20 |
| Highest grade | 20 / 20 |
| Successful students | 265 |
| Failed students | 130 |
| Success rate | 67.09% |

A student is considered successful when:

```text
G3 >= 10
---

## 📈 Analysis Performed

### 1. Study Time Analysis

Students were grouped according to their study time.

| Study Time | Students | Average G3 |
|---:|---:|---:|
| 1 | 105 | 10.05 |
| 2 | 198 | 10.17 |
| 3 | 65 | 11.40 |
| 4 | 27 | 11.26 |

Students with higher study-time categories generally had higher average final grades.

---

### 2. Absence Analysis

Students were grouped according to the number of absences.

| Absence Group | Students | Average G3 |
|---|---:|---:|
| 0 absences | 115 | 8.44 |
| 1–5 absences | 134 | 11.65 |
| 6–10 absences | 80 | 11.40 |
| More than 10 | 66 | 10.15 |

The results show an unexpected pattern: students with zero absences had a lower average final grade than several groups with absences.

This observation should not be interpreted as causation. It indicates an association that could be investigated further using additional variables.

---

## 🧠 Advanced SQL Techniques

The project uses several SQL techniques:

- `SELECT`
- `WHERE`
- `GROUP BY`
- `ORDER BY`
- `COUNT()`
- `AVG()`
- `MIN()`
- `MAX()`
- `SUM()`
- `CASE WHEN`
- Subqueries
- Common Table Expressions (CTEs)
- `JOIN`
- Conditional aggregation
- Percentage calculations

---

## 📁 Project Structure

```text
Student-Performance-SQL/
│
├── data/
│   └── student-mat.csv
│
├── sql/
│   ├── 01_exploration.sql
│   ├── 02_data_quality.sql
│   ├── 03_kpi.sql
│   └── 04_final_analysis.sql
│
├── README.md
└── .gitignore