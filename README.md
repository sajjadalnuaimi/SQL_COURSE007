# Introduction
This project uses SQL to analyze the data analyst job market. It investigates salary trends, identifies the highest-paying positions, and explores the skills that appear most frequently in those roles.
SQL queries used in this analysis are available in the [project_sql folder](/project_sql/)

# Background
This project analyzes the data analyst job market using SQL and a dataset of job postings. The goal was to identify which roles pay the most, the skills employers value, and which skills offer the best return in terms of salary and demand.

The dataset used in this project comes from [Luke Barousse's SQL course](https://lukebarousse.com/sql) and includes information on job titles, salaries, locations, and required skills.

### Questions I wanted to answer
1. Which data analyst roles offer the highest salaries?
2. What skills are most common among those high-paying roles?
3. Which skills are most in demand across data analyst jobs?
4. Which skills are associated with higher salaries?
5. What are the most valuable skills to learn based on both demand and salary?

# Tools I Used
- **SQL**: Core of the analysis, used to query, filter, aggregate,
  and extract insights from a large job postings dataset.
- **PostgreSQL**: Database system used to store and manage the data,
  chosen for its reliability with complex queries.
- **Visual Studio Code**: Primary environment for writing and executing
  SQL, with extensions for database integration and workflow efficiency.
- **Git & GitHub**: Used for version control and project documentation,
  keeping the analysis structured, reproducible, and publicly accessible.

# The Analysis
Each query for this project aimed at investigating
specific aspects of the data analyst job market.
Here's how I approached each question:

### 1. Top Paying Data Analyst Jobs
To identify the highest-paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote jobs,
This query highlights the high paying opportunities in the field.

``` sql
SELECT
    job_id,
    job_title,
    job_location,
   job_schedule_type,
   salary_year_avg,
   job_posted_date,
   name AS company_name
FROM
    job_postings_fact
LEFT JOIN 
    company_dim ON job_postings_fact.company_id = company_dim.company_id
 WHERE
    job_title_short = 'Data Analyst' AND
    job_location = 'Anywhere' AND
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 
    10;
  ```
  ####  Top 10 Highest Paying Remote Data Analyst Jobs (2023)
Insights:
- Salaries range from $184K to $650K, showing massive variation at the senior/director level
- Mantys leads at $650K, nearly double the next highest (Meta at $336K)
- Most roles cluster between $184K–$255K, with Meta and Mantys as clear outliers at the top
- SmartAsset appears twice (Principal DA roles at $205K and $186K) consistent payer for senior analysts
- Director/Principal titles dominate the top spots, but Pinterest's "Data Analyst, Marketing" at $232K punches above its title
- All roles are fully remote ("Anywhere"), full-time this is the premium remote market.
- 
### 2. Top Paying Job Skills
to identify the highest_paying roles, I filtered data analyst positions by average yearly salary and location, focusing on remote.
This query highlights the high paying oppurtinites in the field

``` sql
WITH 
        top_paying_jobs AS (
SELECT
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
FROM
        job_postings_fact
LEFT JOIN 
        company_dim ON job_postings_fact.company_id = company_dim.company_id
 WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
 ORDER BY
        salary_year_avg DESC
 LIMIT 
        10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM 
    top_paying_jobs
INNER JOIN 
    skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN 
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
     salary_year_avg DESC;
```
#### Insights:
- **SQL** is non-negotiable. It appears in every top-paying role, making it the single most important technical skill.
- **Python** is nearly as essential, showing up in almost 9 out of 10 roles. Employers clearly value programming for automation, data manipulation, and analysis.
- **Tableau** is the leading visualization tool, appearing in 75% of the jobs. This suggests that presenting insights is just as important as finding them.
- **R** is still relevant, especially for more analytical or statistical positions, but it trails Python.
- **Excel** remains valuable, even in high-paying positions, demonstrating that traditional spreadsheet skills are still expected.

### 3. Top Demanded Skills
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.
``` sql
SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM 
    job_postings_fact
INNER JOIN 
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN 
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_work_from_home = 'Yes'
GROUP BY 
    skills
ORDER BY 
    demand_count DESC
LIMIT
     5;
```
 Here's the breakdown of the most demanded skills for data analysts in 2023
   **SQL** and **Excel** remain fundeamental, emphasizing the need for strong foundations
   Programming and Visuliztion tools like **Python**, **Tableau**, and **Power BI**.

   ### 4. Top Paying Skills
   Exploring the average salaries associated with different skills revealed which skills are the highest paying.

   ```sql
SELECT
    skills,
    ROUND(AVG(salary_year_avg), 0) as avg_salary
FROM
    job_postings_fact
INNER JOIN
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL
    AND job_work_from_home = 'True'
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT
   25;
```
#### Trends in Top-Paying Data Analyst Skills (2023)
-   **Big Data & Engineering** tools pay the most 
-   **PySpark** at $208K sits alone at the top by a wide margin. Skills like Databricks, Airflow, and Kafka-adjacent tooling all signal that analysts who can work at scale get paid like engineers.
-   **DevOps/version** control showing up is unexpected
-   **Bitbucket** ($189K) and **GitLab** ($154K) ranking this high isn't about coding — it's about analysts operating in proper engineering workflows. Companies paying top dollar want people who don't need hand-holding on collaboration infrastructure.
-   **Python ecosystem** is well represented but not #1
-   **Pandas**, **NumPy**, **Jupyter**, **scikit-learn** all in the $125K–$152K range. Solid, but they're mid-pack here. Python alone won't get you to the top — it's the entry ticket, not the differentiator.
-   **Cloud** & **infra** skills hold steady
-   **GCP**, **Kubernetes**, **Linux**, **Elasticsearch** all cluster around $122K–$145K. Cloud fluency is basically expected at this level, not a bonus.
-   **ML-adjacent** tools are in the mix
-   **Watson**, **DataRobot**, **scikit-learn** appearing means the line between analyst and ML practitioner is blurring at high pay brackets.
-   Bottom line: **The highest-paying analysts** aren't just querying data — **they're operating in big data pipelines**, **engineering environments**, and **ML workflows**. The skill gap between $120K and $200K+ is essentially: can you handle data at scale and work like a software engineer.

### 5. Most Optimal Skills To Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and high have salaries,
offering a strategic focus for skill development.

```sql
SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;
```
#### **Optimal Skills** are High Demand + Good Pay

Sweet spot:
- **Snowflake**, **Azure**, **AWS — cloud** pays well and hiring is consistent
- **Python** (236 jobs) and **Tableau** (230 jobs) — lower ceiling but never out of work

High pay, low competition:
- **Go** ($115K) and **Hadoop** ($113K) — niche premium, less applicants

**Legacy stack**:
- **R**, **SAS**, **SQL Server** — still hired but salary tops out around $98-100K.

# What I Learned
Throughout this project, I developed and applied the following **SQL** competencies:

- **Complex Query Design**: Built advanced queries using JOINs across multiple
  tables and CTEs for structured, readable multi-step analysis.
- **Data Aggregation**: Applied GROUP BY logic alongside aggregate functions
  such as COUNT() and AVG() to summarize and interpret large datasets.
- **Analytical Problem Solving**: Translated open-ended business questions
  into precise SQL queries that surface actionable insights.

# Conclusions
### Insights
From the analysis, several general insights emerged:

1. **Top-Paying Data Analyst Jobs:** The highest-paying jobs for data
   analysts that allow remote work offer a wide range of salaries,
   the highest at $650,000!
2. **Skills for Top-Paying Jobs:** High-paying data analyst jobs require
   advanced proficiency in SQL, suggesting it's a critical skill for
   earning a top salary.
3. **Most In-Demand Skills:** SQL is also the most demanded skill in
   the data analyst job market, thus making it essential for job seekers.
4. **Skills with Higher Salaries:** Specialized skills, such as SVN and
   Solidity, are associated with the highest average salaries, indicating
   a premium on niche expertise.
5. **Optimal Skills for Job Market Value:** SQL leads in demand and offers
   a high average salary, positioning it as one of the most optimal skills
   for data analysts to learn to maximize their market value.

### Closing thoughts
This project enhanced my SQL skills and provided valuable insights into
the data analyst job market. The findings from the analysis serve as a
guide to prioritizing skill development and job search efforts. Aspiring
data analysts can better position themselves in a competitive job market
by focusing on high-demand, high-salary skills. This exploration
highlights the importance of continuous learning and adaptation to
emerging trends in the field of data analytics.
   


