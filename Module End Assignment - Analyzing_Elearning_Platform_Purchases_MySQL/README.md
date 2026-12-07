# Analyzing E-Learning Platform Purchases Using MySQL

## Project overview

This project uses a relational MySQL database to explore course purchases on an e-learning platform. It demonstrates how to define related tables, load sample data, join learner and course records to purchases, and use aggregate queries to answer business questions about spending, course popularity, and category revenue.

## Project files

- `Module End Assignment - Analyzing_Elearning_Platform_Purchases_MySQL.sql` — creates and populates the database, then runs the join examples and five analytical queries.
- `Module End Assignment - Analyzing_Elearning_Platform_Purchases_MySQL_Analysis_Summary_Report.pdf` — summary report with key findings and recommendations.

## Data model

The database is named `elearning_platform` and contains:

| Table | Purpose | Key fields |
|---|---|---|
| `learners` | Learner names and countries | `learner_id` (primary key), `full_name`, `country` |
| `courses` | Course names, categories, and prices | `course_id` (primary key), `course_name`, `category`, `unit_price` |
| `purchases` | Course purchase transactions | `purchase_id` (primary key), `learner_id` and `course_id` (foreign keys), `quantity`, `purchase_date` |

Each purchase links one learner to one course. Purchase value is calculated as `quantity * unit_price`.

## Requirements

- MySQL 8.0 or a compatible MySQL server
- A MySQL client, such as MySQL Workbench or the `mysql` command-line client

## Run the SQL script

Run the SQL file in MySQL Workbench, or from a terminal with the MySQL client:

```sh
mysql -u <username> -p < "Module End Assignment - Analyzing_Elearning_Platform_Purchases_MySQL.sql"
```

The script creates the `elearning_platform` database, inserts sample records, and executes the example and analysis queries. **It begins with `DROP DATABASE IF EXISTS elearning_platform`; running it again deletes and recreates that database and its contents.**

## Analysis included

The script demonstrates `INNER JOIN`, `LEFT JOIN`, and `RIGHT JOIN` for presenting learner purchase details. It also answers these questions:

1. How much has each learner spent, and which country are they from?
2. Which three courses have the highest quantity sold?
3. What are the revenue and unique-learner counts for each course category?
4. Which learners purchased courses from more than one category?
5. Which courses have never been purchased?

## Notes

The database contains a small, illustrative sample dataset (five learners, five courses, and eight purchase records). Results are intended to demonstrate SQL analysis and are not representative of real platform activity.
