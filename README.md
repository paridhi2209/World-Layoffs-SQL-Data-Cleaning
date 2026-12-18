# World Layoffs SQL Data Cleaning

## Project Overview
This project focuses on cleaning and preparing a global layoffs dataset using MySQL. The objective is to improve data quality by identifying duplicates, standardizing inconsistent values, handling missing data, and preparing the dataset for further analysis.

## Tools Used
- MySQL
- MySQL Workbench

## Data Cleaning Process

### 1. Removing Duplicates
- Used `ROW_NUMBER()` and `PARTITION BY` to identify duplicate records.
- Created staging tables to preserve the original dataset.
- Removed duplicate rows using row numbers.

### 2. Standardizing Data
- Trimmed unnecessary spaces from company names.
- Standardized cryptocurrency industry names to `Crypto`.
- Removed trailing periods from country names.
- Converted date values from text into the `DATE` data type.

### 3. Handling Missing Values
- Converted blank industry values into `NULL`.
- Used a self-join to populate missing industry values from matching company records.
- Identified records with missing layoff information.

### 4. Removing Unnecessary Records and Columns
- Deleted records where both `total_laid_off` and `percentage_laid_off` were NULL.
- Dropped the temporary `row_num` column.

## SQL Concepts Practiced
- SELECT statements
- CREATE TABLE and INSERT
- Common Table Expressions (CTEs)
- Window Functions (`ROW_NUMBER()`)
- UPDATE and DELETE
- TRIM()
- STR_TO_DATE()
- ALTER TABLE
- Self-JOINs
- NULL handling

## Project Files
- `Data_Cleaning.sql` – SQL queries used for the data-cleaning process.

## Key Learning
Practised cleaning a real-world dataset using SQL, handling duplicates and missing values, standardizing data, and preparing data for analysis.

**Project Type:** Data Analytics | SQL
