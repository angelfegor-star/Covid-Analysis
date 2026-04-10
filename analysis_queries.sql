-- what does one row represent?
SELECT *
FROM covid_deaths
;

-- what countries are in the dataset?
SELECT DISTINCT location
FROM covid_deaths
ORDER BY location
LIMIT 20;

-- what continents? Note: some row have NULL continent
-- these are regional aggregates like "World" or "Asia"
SELECT DISTINCT continent
FROM covid_deaths;

-- date range of the data
SELECT
	MIN(`date`) AS earliest,
    MAX(`date`) AS latest
    FROM covid_deaths;
    
    -- How many rows per country?(each row = one day)
    SELECT location, COUNT(*) AS row_count
    FROM covid_deaths
    WHERE continent IS NOT NULL
    GROUP BY location
    ORDER BY row_count DESC
    LIMIT 10;
    
    -- Q1a: Death rate = total deaths / total cases * 100
    -- Using MAX() because each row is one day, by doing this we can see the final cummulative figure
    SELECT
		location,
        MAX(total_cases)									AS total_cases,
        MAX(total_deaths)									AS total_deaths,
        ROUND(
			(MAX(total_deaths) / MAX(total_cases)) * 100, 2    
        ) 													AS death_rate_pct
	FROM covid_deaths
    WHERE continent IS NOT NULL
    GROUP BY location
    ORDER BY death_rate_pct DESC
    LIMIT 20;
    
    -- Q1b. Same but for Nigeria and the United States
    SELECT
		location,
        `date`,
        total_cases,
        total_deaths,
        ROUND((total_deaths / total_cases) * 100, 2) AS death_rate_pct
	FROM covid_deaths
	WHERE location = 'Nigeria' OR 'United States'
		AND total_cases IS NOT NULL
	ORDER BY `date` DESC
	;
    
    SELECT
		location,
        `date`,
        total_cases,
        total_deaths,
        ROUND((total_deaths / total_cases) * 100, 2) AS death_rate_pct
	FROM covid_deaths
	WHERE location = 'United States' 
		AND total_cases IS NOT NULL
	ORDER BY `date` DESC
	;
    
-- Q2a. What percentage of each country's population was infected?
SELECT location,
	SUM(population)									AS total_population,
    MAX(total_cases)        							AS highest_case_count,
    ROUND(
		(MAX(total_cases) /SUM(population)) * 100, 2
        ) 												AS pct_population_infected
FROM covid_deaths
WHERE continent IS NOT NULL
GROUP BY location, population
ORDER BY pct_population_infected DESC
LIMIT 20;
    
-- Q2b. continent level infection rate
-- Using continent rows (where continent = '' and location = continent name)
SELECT DISTINCT location
FROM covid_deaths
WHERE continent IS NULL
ORDER BY location
;


SELECT
	COUNT(*) AS total_rows,
    SUM( CASE WHEN continent IS NULL THEN 1
ELSE 0 END) AS null_count,
	   SUM( CASE WHEN continent = '' THEN 1
ELSE 0 END) AS blank_count
FROM covid_deaths;

SELECT
	location       											AS continent, 												
    MAX(total_cases) 										AS total_cases,
    MAX(population) 										AS population, 
    ROUND(
		(MAX(total_cases) / MAX(population))* 100,2
    ) 														AS infection_rate_pct
FROM covid_deaths
WHERE continent = ''
	AND location IN (
		'Africa', 'Asia', 'Europe',
        'North America', 'Oceania', 'South America'
    )
GROUP BY location
ORDER BY infection_rate_pct DESC;  

    
-- Q3. Total Deaths by Continent
-- Using continent = '' rows: these are pre-aggregated totals
SELECT
	location       											AS continent, 												
    MAX(total_deaths) 										AS total_deaths,
    MAX(population) 										AS population, 
    ROUND(
		(MAX(total_deaths) / MAX(population))* 1000000,2
    ) 														AS deaths_per_millions
FROM covid_deaths
WHERE continent = ''
	AND location IN (
		'Africa', 'Asia', 'Europe',
        'North America', 'Oceania', 'South America'
    )
GROUP BY location
ORDER BY total_deaths DESC;     
    
    
    
    
    