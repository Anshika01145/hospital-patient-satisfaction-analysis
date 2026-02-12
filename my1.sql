SELECT COUNT(*) 
FROM cms_analysis.cms_hospital_patient_satisfaction_2020;
DESCRIBE cms_analysis.cms_hospital_patient_satisfaction_2020;
select * from cms_analysis.cms_hospital_patient_satisfaction_2020
limit 10;
SELECT 
  SUM(CASE WHEN `Hospital overall rating` = 'Not Available' THEN 1 ELSE 0 END) AS missing_rating
FROM cms_analysis.cms_hospital_patient_satisfaction_2020;
SELECT 
  `Facility ID`,
  `Facility Name`,
  State,
  `Hospital Ownership`,
  `Emergency Services`,
  AVG(CAST(`HCAHPS Answer Percent` AS DECIMAL(5,2))) AS avg_patient_experience
FROM cms_analysis.cms_hospital_patient_satisfaction_2020
WHERE `HCAHPS Answer Percent` <> 'Not Available'
GROUP BY 
  `Facility ID`, `Facility Name`, State, `Hospital Ownership`, `Emergency Services`;

SELECT 
  State,
  AVG(CAST(`HCAHPS Answer Percent` AS DECIMAL(5,2))) AS avg_score
FROM cms_analysis.cms_hospital_patient_satisfaction_2020
WHERE `HCAHPS Answer Percent` <> 'Not Available'
GROUP BY State
ORDER BY avg_score DESC;
SELECT 
  `Emergency Services`,
  AVG(CAST(`HCAHPS Answer Percent` AS DECIMAL(5,2))) AS avg_score
FROM cms_analysis.cms_hospital_patient_satisfaction_2020
WHERE `HCAHPS Answer Percent` <> 'Not Available'
GROUP BY `Emergency Services`;
select 'Emergency Service',
avg(cast('HCAHPS Answer Percent' as decimal(5,2)))as avg_score
from cms_analysis.cms_hospital_patient_satisfaction_2020
where `HCAHPS Answer Percent` <> 'Not Available'
group by 'Emergency Service';
SELECT 
  `Facility Name`,
  State,
  AVG(CAST(`HCAHPS Answer Percent` AS DECIMAL(5,2))) AS avg_score
FROM cms_analysis.cms_hospital_patient_satisfaction_2020
WHERE `HCAHPS Answer Percent` <> 'Not Available'
GROUP BY `Facility Name`, State
ORDER BY avg_score DESC
LIMIT 10;
ALTER USER 'root'@'localhost' IDENTIFIED BY 'StrongPassword@123';
FLUSH PRIVILEGES;
USE cms_analysis;
SHOW FULL TABLES;
CREATE OR REPLACE VIEW hospital_level_2020 AS
SELECT 
  `Facility ID`,
  `Facility Name`,
  State,
  `Hospital Ownership`,
  `Emergency Services`,
  AVG(CAST(`HCAHPS Answer Percent` AS DECIMAL(10,2))) AS avg_patient_score
FROM cms_hospital_patient_satisfaction_2020
WHERE `HCAHPS Answer Percent` <> 'Not Available'
GROUP BY 
  `Facility ID`,`Facility Name`,State,`Hospital Ownership`,`Emergency Services`;


