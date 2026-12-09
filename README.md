# E-Learning Platform – MySQL Data Analysis Project

## Project Overview

This project focuses on designing and analysing a relational database for an **E-Learning Platform** using MySQL.

The database stores information about learners, courses, and course purchases. SQL queries are used to analyse learner purchasing behaviour, course performance, revenue contribution, and business trends.

The project demonstrates practical applications of MySQL concepts, from database creation and data manipulation to joins, subqueries, Common Table Expressions (CTEs), and analytical queries.

## Objectives

- Design and create a relational database using MySQL.
- Establish relationships between learners, courses, and purchases.
- Retrieve and analyse data using different types of SQL queries.
- Identify top-performing courses and categories.
- Calculate revenue and learner spending.
- Generate meaningful business insights from the sample dataset.

## Database Structure

The project uses a database named `ELearning_Platform`, containing three main tables.

| Table | Description |
|---|---|
| `Learners` | Stores learner details, including name and country. |
| `Courses` | Stores course information, category, and unit price. |
| `Purchases` | Records learner purchases, course quantities, and purchase dates. |

### Entity Relationship

- One learner can make multiple purchases.
- One course can appear in multiple purchase records.
- Each purchase is associated with one learner and one course.

### Database Schema

**Learners**
- Learner_ID (Primary Key)
- Full_Name
- Country

**Courses**
- Course_ID (Primary Key)
- Course_Name
- Category
- Unit_Price

**Purchases**
- Purchase_ID (Primary Key)
- Learner_ID (Foreign Key)
- Course_ID (Foreign Key)
- Quantity
- Purchase_Date

## Dataset Overview

The project uses sample data containing:

| Dataset | Records |
|---|---:|
| Learners | 25 |
| Courses | 15 |
| Purchases | 40 |
| **Total** | **80** |

The courses are distributed across five categories:
- Beginner
- Advanced
- Data Analytics
- Data Science
- Finance

## SQL Concepts and Techniques Used

The following MySQL concepts are implemented in this project:

### 1. Database and Table Creation
- CREATE DATABASE
- CREATE TABLE
- Primary Keys
- Foreign Keys
- Data Types

### 2. Data Manipulation
- INSERT INTO
- SELECT
- WHERE
- ORDER BY

### 3. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN

### 4. Aggregate and Analytical Functions
- SUM()
- COUNT()
- AVG()
- ROUND()
- GROUP BY
- HAVING
- COUNT(DISTINCT)

### 5. Subqueries
- Single-row subqueries
- Multi-row subqueries
- ANY operator
- Correlated subqueries

### 6. Advanced SQL Concepts
- Common Table Expressions (CTEs)
- CASE statements
- IFNULL() for NULL handling
- CREATE VIEW

## Key Business Analysis

The SQL analysis produces insights into course revenue, learner activity, and purchasing behaviour.

| Metric | Result |
|---|---:|
| Total Revenue | ₹2,12,900 |
| Total Learners | 25 |
| Active Learners | 20 |
| Courses Available | 15 |
| Purchase Records | 40 |

### Key Findings

1. **Top Revenue Category:** Data Science generated the highest category revenue of ₹60,400.
2. **Second Highest Category:** Data Analytics generated ₹54,500.
3. **Category Contribution:** Data Science and Data Analytics together contributed approximately 54% of total revenue.
4. **Highest Units Sold:** Beginner courses recorded 21 units sold.
5. **Top Performing Course:** Machine Learning generated the highest individual course revenue of ₹30,000.
6. **Learner Engagement:** 20 out of 25 learners made at least one purchase.

## Business Recommendations

Based on the sample dataset:

- Focus marketing efforts on Data Science and Data Analytics courses.
- Use Beginner courses as entry-level offerings to attract new learners.
- Promote advanced courses to encourage repeat purchases and progression.
- Develop targeted campaigns to re-engage learners who have not made a purchase.
- Monitor course-level revenue and purchase trends to support business decisions.

## Tools and Technologies

- **Database:** MySQL
- **Query Language:** SQL
- **Development Environment:** MySQL Workbench
- **Version Control:** Git and GitHub

## Repository Structure

```text
ELearning-Platform-MySQL/
│
├── README.md
│
└── 01_ELearning_Platform.sql
```

The SQL script contains the database creation statements, sample data, and queries developed throughout the project.

## How to Run the Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Open the `01_ELearning_Platform.sql` file.
4. Execute the SQL script in your MySQL environment.
5. Review the query outputs to explore the analysis.

**Note:** The script recreates the project tables. Running it against an existing project database may replace existing table data.

## Project Scope and Disclaimer

This project is developed for learning and demonstration purposes using sample data. The revenue figures, purchasing patterns, and business insights represent only the
