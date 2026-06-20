SELECT country, indicator, COUNT(*) AS records
FROM economic_indicators_long
GROUP BY country, indicator
ORDER BY country, indicator;
SELECT country, indicator, 
       ROUND(AVG(value), 2) AS avg_value,
       MIN(value) AS min_value,
       MAX(value) AS max_value
FROM economic_indicators_long
GROUP BY country, indicator
ORDER BY country, indicator;
SELECT 
    country,
    indicator,
    year,
    value,
    LAG(value) OVER (PARTITION BY country, indicator ORDER BY year) AS prev_year_value,
    ROUND(value - LAG(value) OVER (PARTITION BY country, indicator ORDER BY year), 2) AS year_on_year_change
FROM economic_indicators_long
WHERE country = 'Kenya' AND indicator = 'GDP_Growth'
ORDER BY year;
SELECT 
    country,
    ROUND(AVG(value), 2) AS avg_gdp_growth,
    RANK() OVER (ORDER BY AVG(value) DESC) AS rank
FROM economic_indicators_long
WHERE indicator = 'GDP_Growth'
GROUP BY country
ORDER BY rank;
SELECT 
    country,
    ROUND(AVG(value), 2) AS avg_inflation,
    ROUND(STDEV(value), 2) AS inflation_volatility
FROM economic_indicators_long
WHERE indicator = 'Inflation'
GROUP BY country
ORDER BY inflation_volatility DESC;
SELECT 
    country,
    MAX(CASE WHEN indicator = 'GDP_Growth' THEN value END) AS gdp_growth,
    MAX(CASE WHEN indicator = 'Inflation' THEN value END) AS inflation,
    MAX(CASE WHEN indicator = 'Unemployment' THEN value END) AS unemployment
FROM economic_indicators_long
WHERE year = 2020
GROUP BY country
ORDER BY gdp_growth ASC;