# Digital-Marketing-Campaign-Analysis

A data analysis project on digital marketing campaigns using **MySQL**, **Power BI** and **DAX**. It combines SQL-based business querying with an interactive dashboard to compare reach, clicks, conversion rate and ROI.

## 📌 Project Overview

This project analyzes 68K marketing campaigns across 5 companies, 6 channels and 5 campaign types, and presents the results in a 2-page Power BI dashboard.

## 🎯 Objectives

- Query campaign data with SQL to answer business questions
- Compare performance across companies, channels and campaign types
- Track monthly click trends
- Build an interactive dashboard to explore key KPIs

## 🛠 Tools & Technologies

| Tool | Purpose |
|------|---------|
| **MySQL** | Data checks and business queries |
| **Power BI** | Interactive dashboard and visualizations |
| **DAX** | KPI calculations |
| **CSV** | Raw data source |

## 📂 Dataset

- **Records:** about 68K campaigns
- **Key fields:** Campaign_ID, Company, Campaign_Type, Channel_Used, Duration, Conversion_Rate, Acquisition_Cost, ROI, Clicks, Impressions, Date

## 🔄 Project Workflow

### 1. Data Loading and Checks (MySQL)
- Loaded the CSV file into a `marketing` database
- Checked column types, duplicates and missing values

### 2. Business Querying (MySQL)
- Total campaigns, clicks and impressions
- Average ROI and conversion rate
- Clicks and click-through rate by company, channel and campaign type
- Monthly trends, average duration and top 10 acquisition costs

### 3. Dashboard Development (Power BI)
- Built KPI cards for campaigns, ROI, conversion rate, clicks and impressions
- Created bar, column, donut, line, area, scatter and treemap visuals
- Added slicers for campaign type, channel and company

## 📊 Dashboard Highlights

| Metric | Value |
|--------|-------|
| Total Campaigns | 68K |
| Total Impressions | 377M |
| Total Clicks | 38M |
| Click-Through Rate | ~10% |
| Average Conversion Rate | 8.02% |
| Average ROI | 5.01 |

## 💡 Key Insights

- Campaigns and clicks are spread almost evenly across companies and campaign types.
- Average duration is about 37.5 days for every campaign type.
- February has about 11% fewer clicks than March, mainly because it has fewer days.

## 📁 Repository Structure

```
digital-marketing-campaign-analysis/
│
├── data/
│   └── marketing_campaign_dataset.csv
│
├── sql/
│   └── business_queries.sql
│
├── powerbi/
│   └── marketing_campaign_dashboard.pbix
│
├── screenshots/
│   ├── dashboard_page1.png
│   └── dashboard_page2.png
│
└── README.md
```

## 🖼 Dashboard Preview

![Dashboard page 1](screenshots/dashboard_page1.png)

![Dashboard page 2](screenshots/dashboard_page2.png)

## 🚀 Future Improvements

- Compare ROI and conversion rate by channel
- Add cost-based measures to support budget decisions
- Publish the dashboard to Power BI Service

## 🧠 Skills Demonstrated

`SQL` `Power BI` `DAX` `Data Visualization` `KPI Dashboard Design` `Marketing Analytics`

## 📬 Connect With Me

- LinkedIn: [linkedin.com/in/veligandlaharinath](https://linkedin.com/in/veligandlaharinath)
- Email: [veligandlaharinath470@gmail.com](mailto:veligandlaharinath470@gmail.com)
