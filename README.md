# Mental Health Treatment Database Analysis

A normalized MySQL database built from SAMHSA's 2024 Mental Health Client-Level Data (MH-CLD),
with analytical JOIN queries examining patterns in publicly funded mental health treatment across demographic groups.

## Data
- **Source:** [SAMHSA Mental Health Client-Level Data (MH-CLD), 2024](https://www.samhsa.gov/data/)
- **Size:** nearly 6.9 million client records
- The raw CSV is not included because of its size. Download it from SAMHSA and place it in the project folder before running the script.

## Schema
The raw CSV is first loaded into a `staging` table with `LOAD DATA`, then split into **6 core tables** with `INSERT ... SELECT`, each keyed on `CASEID`:

| Table | What it holds |
|---|---|
| `clients` | Demographics: year, age, sex, race, ethnicity, education, marital status, veteran status |
| `services` | Treatment settings received (state psychiatric hospital, community-based, inpatient, residential, justice system) and number of mental health diagnoses |
| `diagnoses` | Up to three mental health diagnoses and a substance use diagnosis |
| `disorder_flags` | 13 yes/no flags for disorder categories, including trauma, anxiety, ADHD, bipolar, depression, schizophrenia, and substance use |
| `outcomes` | Employment, labor force status, living arrangement, substance use problem, and serious mental illness status |
| `location` | State, census division, and region |

**13 lookup tables** translate SAMHSA's codebook values into readable labels: age, sex, race, ethnicity, education, marital status, veteran status, employment, living arrangement, diagnosis, substance use, SMI/SED status, and region. Foreign key constraints link every core table to its lookup tables.

![ER diagram](er_diagram.png)

## How to run
Run `Database_analysis_on_mental_health_in_America.sql` from top to bottom. It creates the lookup and core tables, loads the CSV through the staging table, and runs the 8 analytical queries.

## Questions explored
1. Which substances do clients with bipolar disorder use most often?
2. Which primary diagnosis has the lowest employment rate among adults?
3. How does education level differ between clients with schizophrenia and depression?
4. What is the most common living situation among clients with co-occurring mental health and substance use diagnoses?
5. How do serious mental illness (SMI) rates compare for veterans vs. non-veterans and homeless vs. housed clients?
6. Among employed clients, how common are mental health and substance use problems?
7. Are young adults (18–24) more likely to be diagnosed with anxiety or trauma disorders than older groups?
8. What is the most common primary mental health diagnosis by race?

## Key findings
- **Mental illness and substance use are common among employed clients.** Among full-time workers, depressive disorders were the most common primary diagnosis (112,537 clients), and 55.9% of them also had a substance use problem. Among mental health diagnoses, bipolar disorder had the highest substance use co-occurrence at 60.4%.
- **Young adults weren't disproportionately diagnosed with anxiety.** Among clients whose primary diagnosis was anxiety or a trauma disorder, the split stayed nearly constant across age groups (anxiety 56–61%, trauma 39–43%), so 18–24-year-olds didn't stand out.

## Limitations
- About 13% of records are missing from the `location` table because of foreign key violations during loading. None of the 8 queries rely on geographic data.
- MH-CLD only covers publicly funded treatment, so results don't generalize to people receiving private care.
- The data has no before/after measures, so it can't show which treatments worked.

## Tools
MySQL, MySQL Workbench, SQL
