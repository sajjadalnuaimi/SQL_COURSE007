/* ⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️⚠️
Database Load Issues (follow if receiving permission denied when running SQL code below)

Possible Errors: 
- ERROR >>  duplicate key value violates unique constraint "company_dim_pkey"
- ERROR >> could not open file "C:\Users\...\company_dim.csv" for reading: Permission denied

1. Drop the Database 
            DROP DATABASE IF EXISTS sql_course;
2. Repeat steps to create database and load table schemas
            - 1_create_database.sql
            - 2_create_tables.sql
3. Open pgAdmin
4. In Object Explorer (left-hand pane), navigate to `sql_course` database
5. Right-click `sql_course` and select `PSQL Tool`
            - This opens a terminal window to write the following code
6. Get the absolute file path of your csv files
            1. Find path by right-clicking a CSV file in VS Code and selecting “Copy Path”
7. Paste the following into `PSQL Tool`, (with the CORRECT file path)

\copy company_dim FROM 'C:\Users\sajja\OneDrive\Desktop\SQL_COURSE007\csv_files\csv_files\company_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy skills_dim FROM 'C:\Users\sajja\OneDrive\Desktop\SQL_COURSE007\csv_files\csv_files\skills_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy job_postings_fact FROM 'C:\Users\sajja\OneDrive\Desktop\SQL_COURSE007\csv_files\csv_files\job_postings_fact.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

\copy skills_job_dim FROM 'C:\Users\sajja\OneDrive\Desktop\SQL_COURSE007\csv_files\csv_files\skills_job_dim.csv' WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

*/

-- NOTE: This has been updated from the video to fix issues with encoding
COPY company_dim
FROM 'C:\Program Files\PostgreSQL\16\data\Datasets\sql_course\company_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY skills_dim
FROM 'C:\Program Files\PostgreSQL\16\data\Datasets\sql_course\skills_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY job_postings_fact
FROM 'C:\Program Files\PostgreSQL\16\data\Datasets\sql_course\job_postings_fact.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');

COPY skills_job_dim
FROM 'C:\Program Files\PostgreSQL\16\data\Datasets\sql_course\skills_job_dim.csv'
WITH (FORMAT csv, HEADER true, DELIMITER ',', ENCODING 'UTF8');



SELECT COUNT(*) FROM company_dim;
SELECT COUNT(*) FROM skills_dim;
SELECT COUNT(*) FROM job_postings_fact;
SELECT COUNT(*) FROM skills_job_dim;

SELECT job_posted_date
FROM job_postings_fact
LIMIT 10;

SELECT 
       job_title_short AS title,
       job_location AS location,
       job_posted_date::DATE AS date
FROM
    job_postings_fact;

SELECT salary_hour_avg, salary_year_avg
FROM job_postings_fact
order by salary_hour_avg ASC, salary_year_avg ASC
limit 1000;

SELECT 
    AVG(salary_hour_avg) AS avg_hourly,
    AVG(salary_year_avg) AS avg_yearly
FROM job_postings_fact;

SELECT 
    AVG(salary_hour_avg) AS avg_hourly,
    AVG(salary_year_avg) AS avg_yearly
FROM job_postings_fact
WHERE job_posted_date > '2023-01-01';

SELECT 
    job_schedule_type,
    AVG(salary_hour_avg) AS avg_hourly,
    AVG(salary_year_avg) AS avg_yearly
FROM job_postings_fact
WHERE EXTRACT (MONTH FROM job_posted_date) = 1
GROUP BY job_schedule_type;

SELECT job_location
    CASE
    WHEN job_location LIKE 'Anywhere' THEN 'Remote'
    ELSE 'other'
    FROM job_postings_fact
    LIMIT 1000;


 SELECT
         job_location,
 CASE
 WHEN 
       job_location = 'New York, NY' THEN 'Local' AND
    job_location = 'Anywhere' THEN 'Remote'
ELSE   
        'Other'
 END AS    
        location_type
FROM job_postings_fact
LIMIT 1000;
       

SELECT job_location
from job_postings_fact
limit 1000;


SELECT *,
    CASE
        WHEN job_location = 'New York, NY' THEN 'Local'
        WHEN job_location = 'Anywhere' THEN 'Remote'
        ELSE 'Other'
    END AS location_type
FROM job_postings_fact
ORDER BY location_type ASC
LIMIT 1000;

