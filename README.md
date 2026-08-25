# 📊 SQL Layoffs Data Analysis

An end-to-end **MySQL project** focused on cleaning and exploring a
global company layoffs dataset.

The project demonstrates a complete SQL workflow, from preparing raw
data for analysis to exploring trends across companies, industries,
countries, and time periods.

## 🧹 Data Cleaning

The raw dataset was cleaned in `data_cleaning.sql`.

Key steps included:

-   Creating staging tables to preserve the raw data
-   Identifying duplicate records with `ROW_NUMBER()` and `PARTITION BY`
-   Removing duplicate rows
-   Standardizing company, industry, and country values
-   Converting text dates into the `DATE` datatype
-   Handling blank and `NULL` industry values
-   Using a self join to populate missing industry information
-   Removing rows without useful layoff information
-   Removing temporary helper columns

## 🔎 Exploratory Data Analysis

After cleaning the data, `EDA.sql` explores questions such as:

-   Which companies recorded the most layoffs?
-   Which industries and countries experienced the highest layoffs?
-   What time period does the dataset cover?
-   How did layoffs change by year and month?
-   How did cumulative layoffs grow over time?
-   Which companies ranked among the top five for layoffs each year?

The analysis uses aggregations, CTEs, window functions, and ranking
functions to examine patterns and trends in the cleaned data.

## 🛠️ SQL Concepts Used

-   `GROUP BY`
-   Aggregate functions: `SUM()`, `AVG()`, `MIN()`, `MAX()`
-   CTEs
-   Window functions
-   `ROW_NUMBER()`
-   `DENSE_RANK()`
-   `PARTITION BY`
-   Self joins
-   String functions such as `TRIM()`
-   Date conversion and date functions
-   `UPDATE`, `DELETE`, and `ALTER TABLE`
-   NULL handling

## 📁 Repository Structure

``` text
SQL-Layoffs-Data-Analysis/
│
├── README.md
├── layoffs.csv
├── data_cleaning.sql
└── EDA.sql
```

-   `layoffs.csv` --- original dataset
-   `data_cleaning.sql` --- data cleaning and standardization workflow
-   `EDA.sql` --- exploratory SQL analysis
-   `README.md` --- project overview and documentation

## 🎯 Project Purpose

This project was used to strengthen practical SQL skills through an
end-to-end analytical workflow. It covers both preparing raw data for
analysis and querying the cleaned dataset to identify patterns and
trends.

## 📌 Dataset & Learning Reference

Dataset and project inspiration: Alex The Analyst's SQL portfolio
project.
