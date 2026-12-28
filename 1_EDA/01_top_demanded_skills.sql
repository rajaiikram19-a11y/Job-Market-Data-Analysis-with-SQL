/*
Retrieve the 10 skills with the highest demand in the remote job market
to provide some insights into the most valuable skills for data engineers
seeking remote work. 
*/
SELECT sd.skills,COUNT(jpf.*) AS skill_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim as sd
ON sjd.skill_id=sd.skill_id
WHERE jpf.job_title_short='Data Engineer'
AND jpf.job_work_from_home=True
Group by sd.skills
Order by skill_count DESC
LIMIT 10;


/*
result of this query:
┌────────────┬─────────────┐
│   skills   │ skill_count │
│  varchar   │    int64    │
├────────────┼─────────────┤
│ sql        │       29221 │
│ python     │       28776 │
│ aws        │       17823 │
│ azure      │       14143 │
│ spark      │       12799 │
│ airflow    │        9996 │
│ snowflake  │        8639 │
│ databricks │        8183 │
│ java       │        7267 │
│ gcp        │        6446 │
└────────────┴─────────────┘
  10 rows        2 columns

*/

