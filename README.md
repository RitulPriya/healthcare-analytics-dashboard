# 🏥 Healthcare Analytics Dashboard  
**End-to-End Hospital Operations & Patient Analytics System using SQL & Tableau**

---

## 📌 Project Overview

This project is an **end-to-end healthcare analytics system** designed to analyze hospital operations, patient flow, treatments, billing, and doctor performance. The complete data pipeline covers:

**Raw Data → SQL Cleaning & Transformation → KPI Validation → Tableau Dashboard Visualization**

The goal of this project is to enable **data-driven decision-making** for hospital management using real-world operational KPIs.

---

## 🛠 Tools & Technologies Used

- **MySQL** – Data cleaning, transformation, joins, and KPI calculations  
- **Microsoft Excel** – Data validation and loading  
- **Tableau** – Interactive dashboard and visualization  
- **GitHub** – Project version control & documentation  

---

## 📂 Project Structure

healthcare-analytics-dashboard/
│
├── data/
│ ├── raw/ → Original Kaggle datasets
│ └── processed/ → Cleaned & analysis-ready data
│
├── dashboard/ → Tableau (.twb) dashboard file
│
├── screenshots/ → Dashboard preview images
│
├── SQL scripts/ → SQL scripts for KPI calculations 
│
└── README.md → Main project documentation



---

## 🔄 Data Pipeline

1. Raw datasets sourced from **Kaggle**
2. Data imported into **MySQL**
3. Data cleaning performed:
   - Removal of irrelevant columns  
   - Handling of NULL values  
   - Standardization of date formats  
   - Column renaming for clarity  
4. Table integration using **LEFT JOINS**
5. Derived fields created (e.g., `discharge_date`)
6. KPI validation using SQL
7. Final processed datasets used in **Tableau dashboards**

---

## 📊 Key KPIs Covered

This project includes **15+ hospital KPIs**, including:

- Total Patients  
- Total Appointments  
- Completed, Cancelled & Pending Appointments (%)  
- Total Revenue  
- Average Bill Amount  
- Doctor-wise Patient Load  
- Department-wise Appointment Distribution  
- Average Treatment Cost  
- Insurance vs Self-Pay Patient Ratio  
- Average Patient BMI  
- Smoking vs Non-Smoking Patient Distribution  
- Daily Appointment Trends  

---

## 📈 Tableau Dashboard

The interactive Tableau dashboard visualizes:

- Patient & appointment trends  
- Doctor and department performance  
- Billing & revenue insights  
- Treatment and operational efficiency  

📁 **Dashboard File Location:**  

ℹ️ **Note:** Since this is a `.twb` file, it uses external CSV files from the `data/processed` folder. Users may need to reconnect the data source when opening the dashboard.

---

## 📸 Dashboard Preview

Preview images of the dashboard are available inside the `screenshots` folder for quick visual reference.

---

## 🧮 SQL KPI Scripts

All KPI calculation and validation queries are available in the `SQL scripts` folder. These SQL scripts were used to:

- Validate processed data  
- Calculate operational KPIs  
- Support Tableau visualizations  

---

## 📚 Data Source

- **Primary Source:** Kaggle (Public Healthcare Dataset)  
- Dataset was **scaled and modified** for learning and portfolio demonstration.

---

## ⚠️ Disclaimer

This project is created strictly for **educational and portfolio purposes only**.  
The datasets used are derived from publicly available sources and **do not represent real patient data**.

---

## 👤 Author

**RITUL PRIYA**  
Aspiring Data Analyst | SQL | Tableau | Healthcare Analytics
