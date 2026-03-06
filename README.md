Middle East Economic Analysis (1990–2024) using SQL

Project Overview:

This project analyzes economic indicators of Middle Eastern countries from 1990 to 2024 using SQL. The dataset contains macroeconomic variables such as GDP, inflation, unemployment, life expectancy, exports, imports, and global oil prices.
The objective of this project is to demonstrate data analysis, SQL querying, and analytical insights that can be used for economic research, policy analysis, and data analytics portfolio development.

Dataset Description:

The dataset contains yearly economic data for multiple Middle Eastern countries.

Key Variables:

Column Name	Description
Country	Name of the country
Year	Observation year
GDP_current_USD	GDP in current USD
GDP_growth_annual_pct	Annual GDP growth rate (%)
Inflation_consumer_prices_annual_pct	Annual inflation rate
Unemployment_total_pct	Total unemployment rate
Life_expectancy_years	Average life expectancy
Exports_pct_GDP	Exports as % of GDP
Imports_pct_GDP	Imports as % of GDP
Brent_Oil_Price_USD_per_barrel	Global Brent oil price

Project Objectives:
The project aims to:
•	Analyze economic growth patterns across countries.
•	Examine inflation and unemployment trends.
•	Study the relationship between oil prices and economic performance.
•	Identify top-performing economies over time.
•	Apply advanced SQL techniques for economic data analysis.

Tools and Technologies:

The project uses the following tools:
•	SQL – Data querying and analysis
•	Relational Database (MySQL / PostgreSQL / SQLite compatible)
•	CSV Dataset – Source data format
•	Data Analytics Techniques – Aggregation, ranking, trend analysis, and window functions

SQL Analysis Tasks:

1 Basic Economic Analysis
Examples include:
•	Average GDP growth by country
•	Highest GDP recorded
•	Average inflation rate
•	Total GDP across years
•	Countries with highest unemployment
Example Query:
SELECT 
    Country,
    ROUND(AVG(GDP_growth_annual_pct),2) AS avg_gdp_growth
FROM middle_east_economic_data
GROUP BY Country
ORDER BY avg_gdp_growth DESC;

Advanced SQL Analysis:

Window Function Analysis
Advanced queries use window functions to perform analytical calculations.
GDP Ranking by Year
SELECT 
    Year,
    Country,
    GDP_current_USD,
    RANK() OVER(
        PARTITION BY Year
        ORDER BY GDP_current_USD DESC
    ) AS gdp_rank
FROM middle_east_economic_data;
Year-over-Year GDP Growth Change
SELECT 
    Country,
    Year,
    GDP_growth_annual_pct,
    LAG(GDP_growth_annual_pct) OVER(
        PARTITION BY Country
        ORDER BY Year
    ) AS previous_year_growth
FROM middle_east_economic_data;

Key Analytical Questions
The project answers questions such as:
1.	Which country has the highest average GDP growth?
2.	How does inflation vary across countries?
3.	Which year had the highest oil price?
4.	What are the unemployment trends?
5.	How do exports and imports affect trade balance?
6.	Which country dominates GDP each year?

Potential Insights
This dataset can reveal:
•	Economic cycles in Middle Eastern countries
•	Oil price dependency in regional economies
•	Long-term development trends
•	Trade structure differences between countries

Project Structure
Middle-East-Economic-Analysis
│
├── data
│   └── Middle_East_Economic_Data_1990_2024_with_Oil.csv
│
├── sql
│   └── analysis_queries.sql
│
├── docs
│   └── project_notes.md
│
└── README.md


Author
Projit Mondol
This project is part of a data analytics portfolio focusing on SQL-based economic data analysis.


