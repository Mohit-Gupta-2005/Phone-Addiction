📱 Smartphone Usage & Productivity Analytics
📌 Project Overview

This project analyzes how smartphone usage behavior impacts work productivity using an end-to-end analytics workflow built with Python, SQL, and Power BI.

The objective was to identify key behavioral drivers such as screen time, sleep duration, and stress levels that influence productivity performance.

🛠 Tech Stack

Python (Pandas) – Data cleaning & feature engineering

MySQL – Analytical querying & KPI calculation

Power BI – Interactive dashboard & business visualization

DAX – Calculated columns & measures

🔄 Project Workflow
1️⃣ Data Cleaning (Python)

Removed duplicates and handled missing values

Standardized data types

Created derived features:

Usage Category (Low / Moderate / High)

Sleep Category

Risk Level Flag

Productivity Segmentation

Exported cleaned dataset for SQL and BI analysis

2️⃣ SQL Analysis

Calculated KPIs (Total Users, Avg Productivity, Avg Stress)

Analyzed productivity by usage category

Evaluated sleep and stress impact

Performed occupation-wise performance comparison

Identified high-risk behavioral segments

3️⃣ Power BI Dashboard

Developed an interactive dashboard featuring:

KPI Overview (Users, Productivity, Phone Hours, Stress)

Productivity by Usage, Sleep & Stress

Occupation-wise comparison

Behavioral risk segmentation

Distribution analysis

📊 Key Insights

Higher stress levels are associated with reduced productivity.

Low sleep duration negatively impacts performance scores.

Heavy smartphone usage correlates with increased stress exposure.

Productivity patterns vary across occupation groups.

📁 Project Structure
Smartphone-Productivity-Analytics/
│
├── data/              # Raw and cleaned datasets
├── notebooks/         # Python data cleaning notebook
├── sql/               # SQL analysis queries
├── powerbi/           # Power BI dashboard file
└── README.md
👤 Author

Mohit Gupta
Data Analyst
