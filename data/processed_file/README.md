This folder contains the **final, cleaned, transformed, and analysis-ready datasets** used for KPI calculation and Tableau dashboard visualization.

---

**Processed Files Included**

Patient_new.csv               → 1338 records
Doctor_new.csv                → 10 records
Appointment_new.csv           → 987 records
Treatment_new.csv             → 987 records
Billing_new.csv               → 987 records


---

**Tools Used**

--> MySQL – Data cleaning, transformation, joins, and KPI validation
--> Microsoft Excel – Data preparation, validation, and loading

---

**Data Integration & Transformation Logic**

1. The Patients table was populated with 1,338 records, while the remaining tables were populated with 987 records      for consistency across transactional data.
2. The Personal_detail table was fully populated with all Patient IDs to enable seamless integration with the           Patients table through left join. 
3. Non-essential columns that did not contribute to meaningful analysis were removed during the data cleaning           process.
4. A new derived column `discharge_date` was added in the Appointment table only for patients with `status =           'Completed'`.
5. Date columns were standardized and corrected to maintain format consistency across all datasets.
6. Some column names were renamed to shorter, more meaningful labels to improve clarity and usability.

---

 **Key KPIs Supported by This Processed Data** 

1. Total Patients
2. Total Appointments
3. Average Length of Stay
4. Monthly Admission Trend
5. Pateints per Department
6. Revenue by Department
7. Revenue by Treatment Type
8. Average BMI of patients
9. Parent VS Non Parent
10. Average Revenue Per Patient
11. Unique patients per doctor
12. Revisited patient %
13. Status breakdown
14. Smoker Vs Non Smoker
15. Patients by Region

---

**Usage**

The processed datasets in this folder are used for:

1. KPI calculation
2. Business performance analysis
3. Operational trend analysis
4. Tableau dashboard visualization
5. Reporting and insight generation

---

**Disclaimer**

These processed datasets are **derived from publicly available Kaggle data** and have been modified, scaled, and structured strictly for educational and portfolio demonstration purposes only. They do not represent real patient data.

---
