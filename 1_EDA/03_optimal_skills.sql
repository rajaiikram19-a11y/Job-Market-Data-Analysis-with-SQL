/*
What are the most optimal skills for data engineers balancing both demand and salary
we are going to create a ranking column that combines demand  count and median salary to identify
the most valuable skills

*/


SELECT sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg),0) AS median_salary,
    COUNT(jpf.*) AS skill_count,
    ROUND(LN(COUNT(jpf.*)),1) AS ln_skill_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1000000,2) AS optimal_score
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
ON jpf.job_id=sjd.job_id
INNER JOIN skills_dim as sd
ON sjd.skill_id=sd.skill_id
WHERE jpf.job_title_short='Data Engineer'
AND jpf.job_work_from_home=True
AND jpf.salary_year_avg IS NOT NULL
Group by sd.skills
HAVING COUNT(jpf.*)>100
Order by optimal_score DESC
LIMIT 25;


/*
use function natural log good at compressing large values


┌────────────┬───────────────┬─────────────┬────────────────┬───────────────┐
│   skills   │ median_salary │ skill_count │ ln_skill_count │ optimal_score │
│  varchar   │    double     │    int64    │     double     │    double     │
├────────────┼───────────────┼─────────────┼────────────────┼───────────────┤
│ terraform  │      184000.0 │         193 │            5.3 │          0.97 │
│ python     │      135000.0 │        1133 │            7.0 │          0.95 │
│ sql        │      130000.0 │        1128 │            7.0 │          0.91 │
│ aws        │      137320.0 │         783 │            6.7 │          0.91 │
│ airflow    │      150000.0 │         386 │            6.0 │          0.89 │
│ spark      │      140000.0 │         503 │            6.2 │          0.87 │
│ snowflake  │      135500.0 │         438 │            6.1 │          0.82 │
│ kafka      │      145000.0 │         292 │            5.7 │          0.82 │
│ azure      │      128000.0 │         475 │            6.2 │          0.79 │
│ java       │      135000.0 │         303 │            5.7 │          0.77 │
│ scala      │      137290.0 │         247 │            5.5 │          0.76 │
│ kubernetes │      150500.0 │         147 │            5.0 │          0.75 │
│ git        │      140000.0 │         208 │            5.3 │          0.75 │
│ databricks │      132750.0 │         266 │            5.6 │          0.74 │
│ redshift   │      130000.0 │         274 │            5.6 │          0.73 │
│ gcp        │      136000.0 │         196 │            5.3 │          0.72 │
│ nosql      │      134415.0 │         193 │            5.3 │          0.71 │
│ hadoop     │      135000.0 │         198 │            5.3 │          0.71 │
│ pyspark    │      140000.0 │         152 │            5.0 │           0.7 │
│ docker     │      135000.0 │         144 │            5.0 │          0.67 │
│ mongodb    │      135750.0 │         136 │            4.9 │          0.67 │
│ r          │      134775.0 │         133 │            4.9 │          0.66 │
│ go         │      140000.0 │         113 │            4.7 │          0.66 │
│ github     │      135000.0 │         127 │            4.8 │          0.65 │
│ bigquery   │      135000.0 │         123 │            4.8 │          0.65 │
└────────────┴───────────────┴─────────────┴────────────────┴───────────────┘
  25 rows                                                         5 columns

Top skills by optimal score:
- Terraform with $184k median salary and 193 postings, resulting in the highest optimal  score
- python and sql dominate demand count or skill count (over 1100 posting) with string median salaries of $135k and $130k
- AWS (783 posting , $137k median), spark (503posting, $140k median), airflow(386 postings ,$150k median)
- kafka offers high compensation ($145k median) and 292 postings
- tools like snowflake,azure and databricks also with 250-475 postings and median salaries between $128-$137k


*/