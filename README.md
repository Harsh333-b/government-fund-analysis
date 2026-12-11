# Government Fund Allocation, Utilization & Performance Analysis

## Project Overview

This project focuses on analyzing government fund allocation, fund releases, utilization, and implementation performance across different states, districts, departments, and government schemes.

The objective is to understand how allocated funds are released and utilized, evaluate scheme implementation progress, identify delayed activities, and derive meaningful insights from financial and operational data.

The project uses **MySQL for data cleaning and SQL-based analysis** and **Microsoft Excel for data visualization and dashboard development**.

## Project Objectives

- Analyze government fund allocation and release patterns.
- Evaluate fund utilization across states, districts, departments, and schemes.
- Identify schemes with low fund utilization and implementation delays.
- Compare physical achievements against planned targets.
- Analyze beneficiary targets and actual beneficiary coverage.
- Develop an interactive-style Excel dashboard to present key performance indicators and findings.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data cleaning, transformation and analysis |
| SQL | Business queries and advanced analysis |
| Microsoft Excel | Data analysis and dashboard creation |
| Excel Charts | Data visualization and reporting |

## Dataset Description

The dataset contains **1,000 records and 24 columns** covering government fund allocation and scheme implementation information.

Important attributes include:

- Record ID
- Financial Year
- Date of Fund Release
- State and District
- Department
- Scheme Name and Scheme Code
- Fund Source
- Implementing Agency
- Sanctioned Amount
- Fund Released
- Fund Utilized
- Physical Targets and Achievements
- Beneficiary Targets and Coverage
- Implementation Status
- Audit Remarks

## Project Workflow

### 1. Data Understanding
- Explored the dataset structure and dimensions.
- Examined column names, data types and distributions.
- Identified missing values, duplicate information and inconsistencies.

### 2. Data Cleaning Using MySQL
Performed SQL-based data preparation, including:

- Handling missing and NULL values.
- Identifying duplicate and redundant information.
- Standardizing inconsistent text values.
- Examining financial data inconsistencies.
- Checking physical achievement and beneficiary records.
- Preparing the dataset for further analysis.

### 3. SQL Business Analysis

Developed **30 business analysis queries** to examine:

- Fund allocation and release patterns.
- State-wise and district-wise fund distribution.
- Scheme-wise fund utilization.
- Department-wise financial performance.
- Remaining fund balances.
- Implementation status distribution.
- Physical achievement and beneficiary coverage.
- Delayed schemes and implementation performance.

### 4. Advanced SQL Analysis

Applied advanced SQL concepts to perform deeper analysis, including:

- Common Table Expressions (CTEs)
- Window Functions
- Ranking and analytical functions
- Subqueries
- Aggregate functions
- Conditional logic using CASE
- Data grouping and filtering

### 5. Excel Dashboard Development

Created a dashboard to present financial and implementation performance through KPIs and visualizations.

The dashboard covers:

**Financial Overview**
- Total Funds Released
- Total Funds Utilized
- Fund Utilization Rate
- Unutilized Funds
- Total Funds Released by Financial Year

**State, District & Scheme Analysis**
- Fund Released by State
- Remaining Funds by District
- Fund Utilization Percentage by State
- Beneficiary Target vs. Coverage
- Delayed Records by State

**Scheme Outcomes & Implementation Performance**
- Utilized and Released Funds by Department
- Scheme-wise Performance Comparison
- Physical Target vs. Achievement Analysis

## Dashboard Preview

![Government Fund Allocation and Utilization Dashboard](Dashboard_Overview.png)

## Dataset Observations

The dataset contains the following implementation status distribution:

| Implementation Status | Number of Records |
|---|---:|
| Completed | 349 |
| Ongoing | 330 |
| Delayed | 213 |
| Not Started | 108 |
| **Total** | **1,000** |

These figures represent dataset records, not independently verified unique projects.

## Key Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries for real-world analytical problems.
- Performing data cleaning and handling missing values.
- Using aggregate functions, joins, subqueries and CTEs.
- Applying window functions for ranking and comparisons.
- Analyzing financial and operational performance.
- Creating Excel dashboards and visual reports.
- Converting raw data into meaningful business insights.

## Conclusion

This project demonstrates an end-to-end data analysis workflow using MySQL and Microsoft Excel.

By combining SQL-based data preparation, business analysis and dashboard development, the project explores government fund utilization and scheme implementation performance from multiple perspectives.

It strengthened my practical skills in SQL, data analysis, data cleaning, analytical thinking and data visualization.

---

**Author:** Harsh Bangar

**GitHub:** [Harsh333-b](https://github.com/Harsh333-b)
