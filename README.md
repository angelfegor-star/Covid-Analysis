# COVID-19 Global Death Analysis

## Business Questions
1. Which countries had the highest death rate as a % of confirmed cases?
2. What % of each continent's population was infected?
3. How are the total deaths distributed across continents?

## Key Findings
1.	Yemen recorded the highest death rate at 18.1%, meaning roughly 2 in 10 confirmed cases resulted in death.
2.  Europe recorded the highest absolute death tolls, but South America led on a per-million-basis.
3.  Africa's low official infection rate at 0.9% likely refflects testing gaps rather than genuinely lower spread.

 ## Important Limitation
 All figures depend on each country’s testing capacity.
 Cross-country comparisons are indicative, not definitive.

 ## Tools Used
 MySQL - data import, aggregation queries, death/infection rate calculations
 Python + Matplotlib - chart visualization

 ## Dataset
 Our World in Data COVID-19 Deaths Dataset. 
 ourworldindata.org/covid-deaths

 ## Files
 - /sql/analysis_queries.sql                    all MySQL queries
 - /data/exports/                               CSV exports from MySQL
 - /ccharts/covid_charts.ipynb                  Python chart code
 - /memo/analyst_memo.pdf                       findings summary

## Skills Demonstrated
LOAD DATA INFILE . MAX() on time series data . 
Death rate calculation . Population-adjusted metrics . 
Matplotlib bar charts . Analyst memo writing . 
Data limitation awareness
 
