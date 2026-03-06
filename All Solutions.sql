
create database oil_price_middle_east;
drop database oil_price_middle_east;
use oil_price_middle_east;

select * from middle_east_economic_data_oil;

-- 1. What is the average GDP growth rate for each country?
SELECT 
    Country,
    ROUND(AVG(GDP_growth_annual_pct), 2) AS avg_gdp_growth
FROM middle_east_economic_data_oil
GROUP BY Country
ORDER BY avg_gdp_growth DESC;

-- 2. Which country had the highest GDP (current USD) in a single year?

SELECT 
    Country,
    Year,
    GDP_current_USD
FROM middle_east_economic_data_oil
ORDER BY GDP_current_USD DESC
LIMIT 1;

-- 3. What is the average inflation rate by country?

SELECT 
    Country,
    ROUND(AVG(Inflation_consumer_prices_annual_pct), 2) AS avg_inflation
FROM middle_east_economic_data_oil
GROUP BY Country
ORDER BY avg_inflation DESC;

-- 4. Find the top 5 years with the highest Brent oil price.

SELECT 
    Year,
    Brent_Oil_Price_USD_per_barrel
FROM middle_east_economic_data_oil
GROUP BY Year, Brent_Oil_Price_USD_per_barrel
ORDER BY Brent_Oil_Price_USD_per_barrel DESC
LIMIT 5;

-- 5. What is the total GDP of each country across all years?

SELECT 
    Country,
    SUM(GDP_current_USD) AS total_gdp
FROM middle_east_economic_data_oil
GROUP BY Country
ORDER BY total_gdp DESC;

-- 6. Which country had the highest unemployment rate recorded?

SELECT 
    Country,
    Year,
    Unemployment_total_pct
FROM middle_east_economic_data_oil
WHERE Unemployment_total_pct IS NOT NULL
ORDER BY Unemployment_total_pct DESC
LIMIT 1;

-- 7. What is the average life expectancy by country?

SELECT 
    Country,
    ROUND(AVG(Life_expectancy_years), 2) AS avg_life_expectancy
FROM middle_east_economic_data_oil
GROUP BY Country
ORDER BY avg_life_expectancy DESC;

-- 8. Find the correlation-style comparison: GDP growth when oil price was above $80.

SELECT 
    Country,
    Year,
    GDP_growth_annual_pct,
    Brent_Oil_Price_USD_per_barrel
FROM middle_east_economic_data_oil
WHERE Brent_Oil_Price_USD_per_barrel > 80
ORDER BY Year;

-- 9. Which country had the highest average exports (% of GDP)?

SELECT 
    Country,
    ROUND(AVG(Exports_pct_GDP), 2) AS avg_exports_pct_gdp
FROM middle_east_economic_data_oil
GROUP BY Country
ORDER BY avg_exports_pct_gdp DESC
LIMIT 1;

-- 10. Calculate trade balance (% of GDP) for each country and year.

SELECT 
    Country,
    Year,
    round((Exports_pct_GDP - Imports_pct_GDP),2) AS trade_balance_pct_gdp
FROM middle_east_economic_data_oil
ORDER BY Country, Year;

-- 11. Rank Countries by GDP Within Each Year

SELECT 
    Year,
    Country,
    GDP_current_USD,
    RANK() OVER (
        PARTITION BY Year 
        ORDER BY GDP_current_USD DESC
    ) AS gdp_rank_within_year
FROM middle_east_economic_data_oil
ORDER BY Year, gdp_rank_within_year;

-- 12. Calculate Year-Over-Year (YoY) GDP Growth Change for Each Country

SELECT 
    Country,
    Year,
    GDP_growth_annual_pct,
    LAG(GDP_growth_annual_pct) OVER (
        PARTITION BY Country 
        ORDER BY Year
    ) AS previous_year_growth,
    
    GDP_growth_annual_pct -
    LAG(GDP_growth_annual_pct) OVER (
        PARTITION BY Country 
        ORDER BY Year
    ) AS yoy_growth_change
FROM middle_east_economic_data_oil
ORDER BY Country, Year;


