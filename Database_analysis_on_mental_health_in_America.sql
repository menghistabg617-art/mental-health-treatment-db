DROP DATABASE mhcld_db;
CREATE DATABASE mhcld_db;
USE mhcld_db;

-- LOOKUP TABLES (reference/legend tables)

CREATE TABLE age_codes (
    age_id INT PRIMARY KEY,
    age_label VARCHAR(30)
);
INSERT INTO age_codes VALUES
(1, '0-11 years'), (2, '12-14 years'), (3, '15-17 years'),
(4, '18-20 years'), (5, '21-24 years'), (6, '25-29 years'),
(7, '30-34 years'), (8, '35-39 years'), (9, '40-44 years'),
(10, '45-49 years'), (11, '50-54 years'), (12, '55-59 years'),
(13, '60-64 years'), (14, '65 years and older'), (-9, 'Missing/Unknown');

CREATE TABLE race_codes (
    race_id INT PRIMARY KEY,
    race_label VARCHAR(50)
);
INSERT INTO race_codes VALUES
(1, 'American Indian/Alaska Native'), (2, 'Asian'),
(3, 'Black or African American'),
(4, 'Native Hawaiian or Other Pacific Islander'),
(5, 'White'), (6, 'Some other race/two or more races'),
(-9, 'Missing/Unknown');

CREATE TABLE ethnicity_codes (
    ethnic_id INT PRIMARY KEY,
    ethnic_label VARCHAR(50)
);
INSERT INTO ethnicity_codes VALUES
(1, 'Mexican'), (2, 'Puerto Rican'),
(3, 'Other Hispanic or Latino origin'),
(4, 'Not of Hispanic or Latino origin'),
(-9, 'Missing/Unknown');

CREATE TABLE education_codes (
    educ_id INT PRIMARY KEY,
    educ_label VARCHAR(30)
);
INSERT INTO education_codes VALUES
(1, 'Special education'), (2, '0 to 8th grade'),
(3, '9th to 11th grade'), (4, 'High school / GED'),
(5, 'More than 12 years'), (-9, 'Missing/Unknown');

CREATE TABLE marital_codes (
    marstat_id INT PRIMARY KEY,
    marstat_label VARCHAR(30)
);
INSERT INTO marital_codes VALUES
(1, 'Never married'), (2, 'Now married'),
(3, 'Separated'), (4, 'Divorced/Widowed'),
(-9, 'Missing/Unknown');

CREATE TABLE diagnosis_codes (
    diag_id INT PRIMARY KEY,
    diag_label VARCHAR(60)
);
INSERT INTO diagnosis_codes VALUES
(1, 'Trauma- and stressor-related disorders'),
(2, 'Anxiety disorders'),
(3, 'Attention deficit/hyperactivity disorder (ADHD)'),
(4, 'Conduct disorders'),
(5, 'Delirium/dementia disorders'),
(6, 'Bipolar disorders'),
(7, 'Depressive disorders'),
(8, 'Oppositional defiant disorders'),
(9, 'Pervasive developmental disorders'),
(10, 'Personality disorders'),
(11, 'Schizophrenia or other psychotic disorders'),
(12, 'Alcohol or substance use disorders'),
(13, 'Other disorders/conditions'),
(-9, 'Missing/Unknown/No diagnosis');

CREATE TABLE substance_codes (
    sub_id INT PRIMARY KEY,
    sub_label VARCHAR(50)
);
INSERT INTO substance_codes VALUES
(1, 'Alcohol-induced disorder'), (2, 'Alcohol intoxication'),
(3, 'Substance-induced disorder'), (4, 'Alcohol dependence'),
(5, 'Cocaine dependence'), (6, 'Cannabis dependence'),
(7, 'Opioid dependence'), (8, 'Other substance dependence'),
(9, 'Alcohol abuse'), (10, 'Cocaine abuse'),
(11, 'Cannabis abuse'), (12, 'Opioid abuse'),
(13, 'Other substance related conditions'),
(-9, 'Missing/Unknown/No diagnosis');

CREATE TABLE employment_codes (
    employ_id INT PRIMARY KEY,
    employ_label VARCHAR(50)
);
INSERT INTO employment_codes VALUES
(1, 'Full-time'), (2, 'Part-time'),
(3, 'Employed (not differentiated)'),
(4, 'Unemployed'), (5, 'Not in labor force'),
(6, 'Not applicable (under 16 / institutional)'),
(-9, 'Missing/Unknown');

CREATE TABLE living_codes (
    livarag_id INT PRIMARY KEY,
    livarag_label VARCHAR(40)
);
INSERT INTO living_codes VALUES
(1, 'Homeless'), (2, 'Private residence'),
(3, 'Other'), (-9, 'Missing/Unknown');

CREATE TABLE smised_codes (
    smised_id INT PRIMARY KEY,
    smised_label VARCHAR(40)
);
INSERT INTO smised_codes VALUES
(1, 'Serious Mental Illness (SMI)'),
(2, 'Serious Emotional Disturbance (SED)'),
(3, 'Not SMI/SED'), (-9, 'Missing/Unknown');

CREATE TABLE region_codes (
    region_id INT PRIMARY KEY,
    region_label VARCHAR(20)
);
INSERT INTO region_codes VALUES
(1, 'Northeast'), (2, 'Midwest'),
(3, 'South'), (4, 'West'),
(-9, 'Missing/Unknown');

CREATE TABLE sex_codes (
    sex_id INT PRIMARY KEY,
    sex_label VARCHAR(20)
);
INSERT INTO sex_codes VALUES
(1, 'Male'),
(2, 'Female'),
(-9, 'Missing/Unknown');

CREATE TABLE veteran_codes (
    veteran_id INT PRIMARY KEY,
    veteran_label VARCHAR(20)
);
INSERT INTO veteran_codes VALUES
(1, 'Yes'),
(2, 'No'),
(-9, 'Missing/Unknown');

-- MAIN TABLES 

CREATE TABLE clients (
    CASEID      BIGINT PRIMARY KEY,
    YEAR        INT,
    AGE         INT,
    SEX         INT,
    RACE        INT,
    ETHNIC      INT,
    EDUC        INT,
    MARSTAT     INT,
    VETERAN     INT,
    FOREIGN KEY (AGE)     REFERENCES age_codes(age_id),
    FOREIGN KEY (RACE)    REFERENCES race_codes(race_id),
    FOREIGN KEY (ETHNIC)  REFERENCES ethnicity_codes(ethnic_id),
    FOREIGN KEY (EDUC)    REFERENCES education_codes(educ_id),
    FOREIGN KEY (SEX)     REFERENCES sex_codes(sex_id),
    FOREIGN KEY (VETERAN) REFERENCES veteran_codes(veteran_id),
    FOREIGN KEY (MARSTAT) REFERENCES marital_codes(marstat_id)
);

CREATE TABLE diagnoses (
    CASEID      BIGINT PRIMARY KEY,
    MH1         INT,
    MH2         INT,
    MH3         INT,
    SUB         INT,
    FOREIGN KEY (CASEID) REFERENCES clients(CASEID),
    FOREIGN KEY (MH1)    REFERENCES diagnosis_codes(diag_id),
    FOREIGN KEY (MH2)    REFERENCES diagnosis_codes(diag_id),
    FOREIGN KEY (MH3)    REFERENCES diagnosis_codes(diag_id),
    FOREIGN KEY (SUB)    REFERENCES substance_codes(sub_id)
);

-- 1 means the client received that type of service, 2 means they didn't.
CREATE TABLE services (
    CASEID      BIGINT PRIMARY KEY,
    SPHSERVICE  INT,
    CMPSERVICE  INT,
    OPISERVICE  INT,
    RTCSERVICE  INT,
    IJSSERVICE  INT,
    NUMMHS      INT,
    FOREIGN KEY (CASEID) REFERENCES clients(CASEID)
);

CREATE TABLE outcomes (
    CASEID      BIGINT PRIMARY KEY,
    EMPLOY      INT,
    DETNLF      INT,
    LIVARAG     INT,
    SAP         INT,
    SMISED      INT,
    FOREIGN KEY (CASEID)  REFERENCES clients(CASEID),
    FOREIGN KEY (EMPLOY)  REFERENCES employment_codes(employ_id),
    FOREIGN KEY (LIVARAG) REFERENCES living_codes(livarag_id),
    FOREIGN KEY (SMISED)  REFERENCES smised_codes(smised_id)
);

CREATE TABLE disorder_flags (
    CASEID      BIGINT PRIMARY KEY,
    TRAUSTREFLG INT,
    ANXIETYFLG  INT,
    ADHDFLG     INT,
    CONDUCTFLG  INT,
    DELIRDEMFLG INT,
    BIPOLARFLG  INT,
    DEPRESSFLG  INT,
    ODDFLG      INT,
    PDDFLG      INT,
    PERSONFLG   INT,
    SCHIZOFLG   INT,
    ALCSUBFLG   INT,
    OTHERDISFLG INT,
    FOREIGN KEY (CASEID) REFERENCES clients(CASEID)
);

CREATE TABLE location (
    CASEID      BIGINT PRIMARY KEY,
    STATEFIP    INT,
    DIVISION    INT,
    REGION      INT,
    FOREIGN KEY (CASEID)  REFERENCES clients(CASEID),
    FOREIGN KEY (REGION)  REFERENCES region_codes(region_id)
);
-- LOAD DATA only takes one csv and loads it into one table.
-- we need to create a staging table and pull the right columns from the staging table into each of the 6 main tables.
CREATE TABLE staging (
    YEAR        INT, AGE         INT, EDUC        INT,
    ETHNIC      INT, RACE        INT, SPHSERVICE  INT,
    CMPSERVICE  INT, OPISERVICE  INT, RTCSERVICE  INT,
    IJSSERVICE  INT, MH1         INT, MH2         INT,
    MH3         INT, SUB         INT, MARSTAT     INT,
    SMISED      INT, SAP         INT, EMPLOY      INT,
    DETNLF      INT, VETERAN     INT, LIVARAG     INT,
    NUMMHS      INT, TRAUSTREFLG INT, ANXIETYFLG  INT,
    ADHDFLG     INT, CONDUCTFLG  INT, DELIRDEMFLG INT,
    BIPOLARFLG  INT, DEPRESSFLG  INT, ODDFLG      INT,
    PDDFLG      INT, PERSONFLG   INT, SCHIZOFLG   INT,
    ALCSUBFLG   INT, OTHERDISFLG INT, STATEFIP    INT,
    DIVISION    INT, REGION      INT, CASEID      BIGINT,
    SEX         INT
);

LOAD DATA LOCAL INFILE 'C:/Users/mengh/Downloads/CS3200 SQL/mhcld_puf_2024.csv'
INTO TABLE staging
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(YEAR, AGE, EDUC, ETHNIC, RACE, SPHSERVICE, CMPSERVICE, OPISERVICE, 
RTCSERVICE, IJSSERVICE, MH1, MH2, MH3, SUB, MARSTAT, SMISED, SAP, 
EMPLOY, DETNLF, VETERAN, LIVARAG, NUMMHS, TRAUSTREFLG, ANXIETYFLG, 
ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, 
PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG, STATEFIP, 
DIVISION, REGION, CASEID, SEX);

-- Inserting the csv data from the staging table into the 6 tables we created 
-- clients table
INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO clients (CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN)
SELECT CASEID, YEAR, AGE, SEX, RACE, ETHNIC, EDUC, MARSTAT, VETERAN
FROM staging LIMIT 1000000 OFFSET 6000000;

-- diagnoses table 

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO diagnoses (CASEID, MH1, MH2, MH3, SUB)
SELECT CASEID, MH1, MH2, MH3, SUB
FROM staging LIMIT 1000000 OFFSET 6000000;

-- services 

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO services (CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS)
SELECT CASEID, SPHSERVICE, CMPSERVICE, OPISERVICE, RTCSERVICE, IJSSERVICE, NUMMHS
FROM staging LIMIT 1000000 OFFSET 6000000;

-- outcomes 

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO outcomes (CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED)
SELECT CASEID, EMPLOY, DETNLF, LIVARAG, SAP, SMISED
FROM staging LIMIT 1000000 OFFSET 6000000;

-- disorder flags 

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO disorder_flags (CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG)
SELECT CASEID, TRAUSTREFLG, ANXIETYFLG, ADHDFLG, CONDUCTFLG, DELIRDEMFLG, BIPOLARFLG, DEPRESSFLG, ODDFLG, PDDFLG, PERSONFLG, SCHIZOFLG, ALCSUBFLG, OTHERDISFLG
FROM staging LIMIT 1000000 OFFSET 6000000;

-- location 
INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 0;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 1000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 2000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 3000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 4000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 5000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 6000000;


SELECT DISTINCT REGION FROM staging LIMIT 1000000 OFFSET 6000000;

INSERT INTO location (CASEID, STATEFIP, DIVISION, REGION)
SELECT CASEID, STATEFIP, DIVISION, REGION
FROM staging LIMIT 1000000 OFFSET 5000000
ON DUPLICATE KEY UPDATE location.CASEID = location.CASEID;

-- Join queries

-- Q1: What drugs do people with bipolar disorder depend on most frequently?
SELECT 
    sub.sub_label,
    COUNT(*) as total
FROM disorder_flags df
JOIN diagnoses diag ON df.CASEID = diag.CASEID
JOIN substance_codes sub ON diag.SUB = sub.sub_id
WHERE df.BIPOLARFLG = 1
AND diag.SUB != -9
GROUP BY sub.sub_label
ORDER BY total DESC;

-- Q2: Which primary diagnosis has the lowest employment rate among adult clients?
SELECT 
    d.diag_label,
    e.employ_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY d.diag_label), 2) as percentage
FROM clients c
JOIN diagnoses diag ON c.CASEID = diag.CASEID
JOIN outcomes o ON c.CASEID = o.CASEID
JOIN diagnosis_codes d ON diag.MH1 = d.diag_id
JOIN employment_codes e ON o.EMPLOY = e.employ_id
WHERE c.AGE NOT IN (1, 2, 3)
AND diag.MH1 != -9
AND o.EMPLOY != -9
GROUP BY d.diag_label, e.employ_label
ORDER BY d.diag_label, total DESC;

-- Q3: How does education level differ between clients with schizophrenia vs depression?
SELECT 
    d.diag_label,
    ed.educ_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY d.diag_label), 2) as percentage
FROM clients c
JOIN diagnoses diag ON c.CASEID = diag.CASEID
JOIN diagnosis_codes d ON diag.MH1 = d.diag_id
JOIN education_codes ed ON c.EDUC = ed.educ_id
WHERE diag.MH1 IN (7, 11)
AND c.EDUC != -9
GROUP BY d.diag_label, ed.educ_label
ORDER BY d.diag_label, total DESC;

-- Q4: Among clients with co-occurring disorders, what is the most common living situation?
SELECT 
    l.livarag_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) as percentage
FROM diagnoses diag
JOIN outcomes o ON diag.CASEID = o.CASEID
JOIN living_codes l ON o.LIVARAG = l.livarag_id
WHERE diag.MH1 != -9
AND diag.SUB != -9
AND o.LIVARAG != -9
GROUP BY l.livarag_label
ORDER BY total DESC;

-- Q5: SMI rates among veterans vs non-veterans and homeless vs housed clients
SELECT 
    CASE WHEN c.VETERAN = 1 THEN 'Veteran' ELSE 'Non-Veteran' END as veteran_status,
    CASE WHEN o.LIVARAG = 1 THEN 'Homeless' ELSE 'Housed' END as housing_status,
    sm.smised_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY 
        CASE WHEN c.VETERAN = 1 THEN 'Veteran' ELSE 'Non-Veteran' END,
        CASE WHEN o.LIVARAG = 1 THEN 'Homeless' ELSE 'Housed' END), 2) as percentage
FROM clients c
JOIN outcomes o ON c.CASEID = o.CASEID
JOIN smised_codes sm ON o.SMISED = sm.smised_id
WHERE c.VETERAN IN (1, 2)
AND o.LIVARAG IN (1, 2)
AND o.SMISED != -9
GROUP BY veteran_status, housing_status, sm.smised_label
ORDER BY veteran_status, housing_status, total DESC;

-- Q6: Among employed clients, how many struggle with a mental disorder or substance abuse?
SELECT 
    d.diag_label,
    e.employ_label,
    COUNT(*) as total,
    SUM(CASE WHEN o.SAP = 1 THEN 1 ELSE 0 END) as has_substance_use,
    ROUND(SUM(CASE WHEN o.SAP = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) as pct_substance_use
FROM clients c
JOIN diagnoses diag ON c.CASEID = diag.CASEID
JOIN outcomes o ON c.CASEID = o.CASEID
JOIN diagnosis_codes d ON diag.MH1 = d.diag_id
JOIN employment_codes e ON o.EMPLOY = e.employ_id
WHERE o.EMPLOY IN (1, 2)
AND diag.MH1 != -9
GROUP BY d.diag_label, e.employ_label
ORDER BY total DESC;

-- Q7: Are young adults (18-24) more likely to be diagnosed with anxiety 
-- or trauma disorders compared to older age groups?
SELECT 
    a.age_label,
    d.diag_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY a.age_label), 2) as percentage
FROM clients c
JOIN diagnoses diag ON c.CASEID = diag.CASEID
JOIN age_codes a ON c.AGE = a.age_id
JOIN diagnosis_codes d ON diag.MH1 = d.diag_id
WHERE c.AGE IN (4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14)
AND diag.MH1 IN (1, 2)
AND diag.MH1 != -9
GROUP BY a.age_label, a.age_id, d.diag_label
ORDER BY a.age_id, total DESC;

-- Q8: What is the most common primary mental health diagnosis by race?
SELECT 
    r.race_label,
    d.diag_label,
    COUNT(*) as total,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY r.race_label), 2) as percentage
FROM clients c
JOIN diagnoses diag ON c.CASEID = diag.CASEID
JOIN race_codes r ON c.RACE = r.race_id
JOIN diagnosis_codes d ON diag.MH1 = d.diag_id
WHERE c.RACE != -9
AND diag.MH1 != -9
GROUP BY r.race_label, d.diag_label
ORDER BY r.race_label, total DESC;