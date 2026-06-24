/*
Question What are the top skills based on salary?
- Look at  the average salary associated with each skill for Data Analyst jobs.
- Focuses on roles with specified salaries, regardless of location
- Why? It reveals how different skills impact salary levels for Data Analysts and
helps identify the most financially rewarding skills to acquire or improve.
*/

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

 /* 
Trends in Top-Paying Data Analyst Skills (2023)
-   Big Data & Engineering tools pay the most 
-   PySpark at $208K sits alone at the top by a wide margin. Skills like Databricks, Airflow, and Kafka-adjacent tooling all signal that analysts who can work at scale get paid like engineers.
-   DevOps/version control showing up is unexpected
-   Bitbucket ($189K) and GitLab ($154K) ranking this high isn't about coding — it's about analysts operating in proper engineering workflows. Companies paying top dollar want people who don't need hand-holding on collaboration infrastructure.
-   Python ecosystem is well represented but not #1
-   Pandas, NumPy, Jupyter, scikit-learn all in the $125K–$152K range. Solid, but they're mid-pack here. Python alone won't get you to the top — it's the entry ticket, not the differentiator.
-   Cloud & infra skills hold steady
-   GCP, Kubernetes, Linux, Elasticsearch all cluster around $122K–$145K. Cloud fluency is basically expected at this level, not a bonus.
-   ML-adjacent tools are in the mix
-   Watson, DataRobot, scikit-learn appearing means the line between analyst and ML practitioner is blurring at high pay brackets.
-   Bottom line: The highest-paying analysts aren't just querying data — they're operating in big data pipelines, engineering environments, and ML workflows. The skill gap between $120K and $200K+ is essentially: can you handle data at scale and work like a software engineer.


[
  {
    "skills": "pyspark",
    "avg_salary": "208172"
  },
  {
    "skills": "bitbucket",
    "avg_salary": "189155"
  },
  {
    "skills": "couchbase",
    "avg_salary": "160515"
  },
  {
    "skills": "watson",
    "avg_salary": "160515"
  },
  {
    "skills": "datarobot",
    "avg_salary": "155486"
  },
  {
    "skills": "gitlab",
    "avg_salary": "154500"
  },
  {
    "skills": "swift",
    "avg_salary": "153750"
  },
  {
    "skills": "jupyter",
    "avg_salary": "152777"
  },
  {
    "skills": "pandas",
    "avg_salary": "151821"
  },
  {
    "skills": "elasticsearch",
    "avg_salary": "145000"
  },
  {
    "skills": "golang",
    "avg_salary": "145000"
  },
  {
    "skills": "numpy",
    "avg_salary": "143513"
  },
  {
    "skills": "databricks",
    "avg_salary": "141907"
  },
  {
    "skills": "linux",
    "avg_salary": "136508"
  },
  {
    "skills": "kubernetes",
    "avg_salary": "132500"
  },
  {
    "skills": "atlassian",
    "avg_salary": "131162"
  },
  {
    "skills": "twilio",
    "avg_salary": "127000"
  },
  {
    "skills": "airflow",
    "avg_salary": "126103"
  },
  {
    "skills": "scikit-learn",
    "avg_salary": "125781"
  },
  {
    "skills": "jenkins",
    "avg_salary": "125436"
  },
  {
    "skills": "notion",
    "avg_salary": "125000"
  },
  {
    "skills": "scala",
    "avg_salary": "124903"
  },
  {
    "skills": "postgresql",
    "avg_salary": "123879"
  },
  {
    "skills": "gcp",
    "avg_salary": "122500"
  },
  {
    "skills": "microstrategy",
    "avg_salary": "121619"
  }
]

*/