# hospital-patient-satisfaction-analysis
Power BI and MySQL project analyzing hospital patient satisfaction to identify performance trends across states and ownership types.
# Hospital Patient Satisfaction Analysis (2020)

##  Problem Statement

The objective of this project is to analyze hospital patient satisfaction data to identify performance variations across states, ownership types, and emergency service availability. The goal is to derive actionable insights that can support healthcare decision-making.

---

##  Dataset Information

Source: CMS Hospital Patient Satisfaction Dataset (2020)

Key Columns Used:
- Facility ID
- Facility Name
- State
- Hospital Ownership
- Emergency Services
- HCAHPS Answer Percent

##  Data Cleaning & Preparation

- Removed records with "Not Available" values.
- Converted percentage values to numeric format.
- Aggregated survey-level data into hospital-level average scores using SQL.
- Created a cleaned analytical dataset (`hospital_level_2020`) for reporting.

##  Tools & Technologies

- MySQL (Data cleaning & aggregation)
- Power BI (Dashboard creation)
- DAX (KPI and analytical measures)
- SQL (Data transformation)

##  Key Performance Indicators (KPIs)

- Average Patient Satisfaction Score
- Total Active Hospitals
- % Hospitals Providing Emergency Services
- % Hospitals Performing Above National Average

##  Dashboard Overview

The interactive Power BI dashboard includes:

- KPI summary section (Overall performance metrics)
- State-wise performance comparison
- Ownership type vs satisfaction analysis
- Emergency services impact analysis

##  Key Insights

1. Private hospitals demonstrate higher average patient satisfaction compared to government-owned hospitals.
2. Certain states consistently outperform the national average.
3. Hospitals providing emergency services show slightly lower satisfaction scores, likely due to higher patient volume.
4. Top-performing hospitals maintain significantly higher consistency in patient satisfaction scores.

##  Recommendations

- Implement targeted improvement programs in underperforming states.
- Enhance operational efficiency in emergency departments.
- Introduce patient communication training in lower-performing hospitals.
- Conduct detailed audits for bottom-performing facilities.

##  Conclusion

This project demonstrates how data analytics and visualization tools can uncover performance gaps within healthcare systems. The insights generated can assist stakeholders in making informed, data-driven decisions to improve patient satisfaction outcomes.


## 📁 Project Files

- `analysis.sql` – SQL queries used for data transformation
- `Hospital_Satisfaction_Dashboard.pbix` – Power BI dashboard file
- `README.md` – Project documentation
