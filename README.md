<div align="center">

# ⚡ -- ! WattWatch: Urban Energy Consumption Analytics ! -- ⚡
### *SQL + Power BI Case Study for Smarter, Greener Cities*

[![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://powerbi.microsoft.com/)
[![MySQL](https://img.shields.io/badge/MySQL-Analysis-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![DAX](https://img.shields.io/badge/DAX-Measures-CC0000?style=for-the-badge&logo=microsoft&logoColor=white)](https://learn.microsoft.com/en-us/dax/)
[![Dataset](https://img.shields.io/badge/Dataset-SmartCityEnergy%20CSV-13A89E?style=for-the-badge&logo=files&logoColor=white)](#-dataset)
[![Status](https://img.shields.io/badge/Status-Completed-9C27B0?style=for-the-badge)](#)

<br/>

> *"A smart city starts with smart meters, and smart decisions start with smart data."* ⚡

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Project Structure](#️-project-structure)
- [🔄 Project Workflow](#-project-workflow)
- [📂 Dataset](#-dataset)
- [🧠 SQL Analysis](#-sql-analysis)
- [🖼️ Screenshots](#️-screenshots)
- [🎥 Project Video](#-project-video)
- [🪜 Steps to Build the Project](#-steps-to-build-the-project)
- [🛠️ Tools & Technologies](#️-tools--technologies)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [🚀 How to Run](#-how-to-run)
- [📄 License](#-license)
- [👤 Author](#-author)
- [🙏 Acknowledgements](#-acknowledgements)

---

## 📌 Overview

**WattWatch** is a data-driven urban analytics project that studies **energy usage across the zones of a smart city**. It combines **MySQL** for deep analysis with an interactive **Power BI** dashboard to uncover consumption trends, spot energy wastage and unreliable power supply, and suggest data-backed strategies for sustainability.

This project is designed to:
- 🧠 Explore a large smart-meter dataset using **SQL queries**
- 📊 Turn query results into clear, visual business insights
- 🗺️ Build an interactive dashboard with a **geo heatmap, trends, KPIs and slicers**
- 💡 Convert findings into **actionable recommendations** for city planners

---

## 🎯 Problem Statement

> **Objective:** Work with a municipal data team to assess energy usage across city zones, find trends in power consumption, identify energy wastage and propose strategies for sustainability.

Business questions answered by this project:

| ❓ Question | 📊 Where It Is Answered |
|------------|-------------------------|
| Which zones are energy hotspots or inefficient? | SQL Q1, Q6 + Geo Heatmap |
| Which consumer type uses the most power? | SQL Q2 + Bar Chart |
| Are certain days or times linked to high peak usage? | SQL Q7 + Line Chart |
| How does consumption change month by month? | SQL Q3 + Line Chart |
| Which areas have unreliable power supply (frequent outages)? | SQL Q5, Q6 + Meter Health Table |
| What is the estimated cost of energy per zone? | SQL Q4 + KPI Card |

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🗺️ **Geo Heatmap** | Energy use by zone plotted on a map of the city |
| 📈 **Monthly Trend Line Chart** | Total kWh by month for every zone |
| 📊 **Consumer Type Bar Chart** | Compare Residential, Commercial and Industrial usage |
| 💳 **4 KPI Cards** | Total Consumption, Avg Peak Usage, Total Outage Minutes, Total Estimated Cost |
| 🎛️ **Interactive Slicers** | Filter the whole dashboard by **Zone**, **Consumer Type** and **Date Range** |
| 🩺 **Meter Health Table** | Outage minutes by zone and meter status (Active vs Faulty) |
| 🎨 **Custom Theme** | Teal, amber and navy colour palette (`WattWatch_Theme.json`) |
| 🧠 **7 SQL Analyses** | Zone, consumer, trend, cost, fault, efficiency and peak-pattern queries |

---

## 🏗️ Project Structure

```
📦 WattWatch-Urban-Energy-Analytics/
│
├── 📄 SmartCityEnergy.csv                ← Raw dataset (10,000 meter readings)
│
├── 📊 Power BI/
│   ├── 📄 WattWatchDashboard.pbix        ← Main Power BI report
│   ├── 🎨 WattWatch_Theme.json           ← Custom colour theme
│   └── 📁 assets/
│       ├── 🖼️ wattwatch-dashboard.png    ← Dashboard screenshot
│       └── 🖼️ dataset-preview.png        ← Dataset preview screenshot
│
├── 🧠 SmartCity_SQL.sql                  ← All SQL queries (MySQL)
│
├── 💡 EnergyFindings.txt                 ← 7 actionable insights
│
└── 📄 README.md                          ← Project documentation
```

---

## 🔄 Project Workflow

```
Raw Dataset (SmartCityEnergy.csv)
      │
      ▼
┌─────────────────────────────┐
│   Load Data into MySQL      │  ← Database: smartcity, Table: energy_data
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   SQL Based Analysis        │  ← 7 queries (SmartCity_SQL.sql)
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Import Data in Power BI   │  ← Get Data → Text/CSV
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Create DAX Measures       │  ← Consumption, Peak, Outage, Cost
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Build Visuals & Slicers   │  ← Heatmap, Line, Bar, KPIs
└────────────┬────────────────┘
             │
             ▼
┌─────────────────────────────┐
│   Write Insights            │  ← EnergyFindings.txt
└────────────┬────────────────┘
             │
             ▼
     Present / Share Project ✅
```

---

## 📂 Dataset

| 📌 Detail | 📄 Information |
|-----------|----------------|
| **Name** | SmartCityEnergy |
| **File** | `SmartCityEnergy.csv` |
| **Rows** | 10,000 smart-meter readings |
| **Columns** | 9 |
| **Unique Meters** | 1,985 |
| **Period** | 01 Jan 2025 – 31 Dec 2025 |
| **Zones** | Central, East, North, South, West |
| **Consumer Types** | Residential, Commercial, Industrial |
| **Meter Status** | Active (9,394), Faulty (606) |
| **Source** | AI-generated synthetic dataset |

**📑 Columns in the dataset:**

| Column Name | Description |
|-------------|-------------|
| 🔢 `MeterID` | Unique identifier for each smart meter |
| 📍 `Zone` | City zone (Central, East, North, South, West) |
| 🏭 `ConsumerType` | Residential / Commercial / Industrial |
| 📅 `Date` | Reading date |
| ⚡ `EnergyConsumed_kWh` | Total kilowatt-hours consumed |
| 📈 `PeakUsage_kW` | Max kWh drawn in a single hour |
| 🔌 `OutageMinutes` | Power outage duration in minutes |
| 🩺 `MeterStatus` | Active / Faulty |
| 💰 `TariffRate` | Price per kWh at the time of billing |

---

## 🧠 SQL Analysis

All queries are written in **MySQL** and saved in `SmartCity_SQL.sql`.

| # | 🔍 Analysis | 🧩 Key Functions Used |
|---|-------------|-----------------------|
| **Q1** | Total and average daily energy consumption by zone | `SUM`, `AVG`, `GROUP BY` |
| **Q2** | Top highest energy-consuming meters and consumer types | `SUM`, `ORDER BY`, `LIMIT` |
| **Q3** | Monthly consumption trend across zones | `DATE_FORMAT`, `GROUP BY` |
| **Q4** | Average cost per zone (EnergyConsumed × TariffRate) | `AVG`, `SUM` |
| **Q5** | Meters with the highest number of faults or outages | Conditional `SUM`, `LIMIT` |
| **Q6** | Zones with lowest efficiency (high usage + frequent outages) | Ratio of outage minutes per kWh |
| **Q7** | Peak usage patterns: weekdays vs weekends | `CASE WHEN`, `DAYOFWEEK` |

**Sample query (Q1):**

```sql
SELECT Zone,
       ROUND(SUM(EnergyConsumed_kWh),2) AS Total_kWh,
       ROUND(AVG(EnergyConsumed_kWh),2) AS Avg_Daily_kWh
FROM energy_data
GROUP BY Zone
ORDER BY Total_kWh DESC;
```

---

## 🖼️ Screenshots

### 📊 1. WattWatch Dashboard

> Main report page with slicers, KPI cards, geo heatmap, monthly trend, consumer-type bar chart and meter health table.

<div align="center">

![Dataset Preview](assets/dataset-preview.png)

</div>

<br/>

### 📊 1. WattWatch Dashboard

> Main report page with slicers, KPI cards, geo heatmap, monthly trend, consumer-type bar chart and meter health table.

<div align="center">

![WattWatch Dashboard](assets/wattwatch-dashboard.png)

</div>

---

## 🪜 Steps to Build the Project

### 🔹 Step 1 — Prepare the Data
- Generate / download `SmartCityEnergy.csv`
- Check the columns, data types and missing values

### 🔹 Step 2 — Load Data into MySQL
- Create the database `smartcity` and the table `energy_data`
- Import the CSV using **MySQL Workbench → Table Data Import Wizard**

### 🔹 Step 3 — Run SQL Analysis
- Open `SmartCity_SQL.sql` and run all 7 queries
- Export every result as **CSV / Excel** for dashboarding

### 🔹 Step 4 — Import Data in Power BI
- Open **Power BI Desktop** → **Home → Get Data → Text/CSV**
- Select `SmartCityEnergy.csv` and click **Load**
- Check that `Date` is a Date type and numeric columns are decimal numbers

### 🔹 Step 5 — Create Measures (DAX)
```DAX
Total Consumption (kWh) = SUM(SmartCityEnergy[EnergyConsumed_kWh])
Avg Peak Usage (kW)     = AVERAGE(SmartCityEnergy[PeakUsage_kW])
Total Outage Minutes    = SUM(SmartCityEnergy[OutageMinutes])
Total Estimated Cost    = SUMX(SmartCityEnergy,
                               SmartCityEnergy[EnergyConsumed_kWh] * SmartCityEnergy[TariffRate])
```

### 🔹 Step 6 — Add Slicers
- Add slicers for **Zone**, **Consumer Type** and a **Date Range** slider

### 🔹 Step 7 — Add KPI Cards
- Add 4 **Card visuals**: Total Consumption, Avg Peak Usage, Total Outage Minutes, Total Estimated Cost

### 🔹 Step 8 — Build the Charts
- 🗺️ **Energy Use by Zone** → Map (geo heatmap)
- 📈 **Monthly kWh Trend by Zone** → Line Chart
- 📊 **Energy Usage by Consumer Type** → Bar Chart
- 🩺 **Meter Health: Outage Minutes by Zone & Meter Status** → Matrix

### 🔹 Step 9 — Design & Formatting
- Import `WattWatch_Theme.json` (**View → Themes → Browse for themes**)
- Add the title, subtitle and icons; keep fonts and spacing consistent

### 🔹 Step 10 — Write Findings & Save
- Write 7 actionable insights in `EnergyFindings.txt`
- Save as `WattWatchDashboard.pbix`
- Take screenshots and add them in the `assets/` folder

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|------|---------|
| 🐬 **MySQL / Workbench** | Data storage and SQL analysis |
| 🟨 **Power BI Desktop** | Dashboard design & reporting |
| 🧮 **DAX** | Measures & calculations |
| 🎨 **JSON Theme** | Custom dashboard colour scheme |
| 📄 **CSV** | Source data format |
| 🖼️ **PNG Screenshots** | Project preview in README |
| 🐙 **GitHub** | Project hosting & documentation |

---

## 📈 Results & Insights

Key numbers shown in the dashboard (Jan – Dec 2025 · All zones):

| 💳 KPI | 📊 Value |
|--------|----------|
| ⚡ **Total Consumption** | **279.25K kWh** |
| 📈 **Avg Peak Usage** | **6.97 kW** |
| 🔌 **Total Outage Minutes** | **89K (88,900)** |
| 💰 **Total Estimated Cost** | **2.04M** |

**🔍 Key Insights:**

- 🔥 **North** is the energy hotspot with **58,609 kWh** (about 21% of the total) and the highest average cost per reading (**219.43**).
- 🏭 **Industrial** users consume the most power (**118,861 kWh, 42.6%**), followed by **Commercial** (104,676 kWh) and **Residential** (55,715 kWh). All top 5 meters are Industrial.
- 📅 **Weekends** show higher average peak usage (**7.27 kW**) than weekdays (**6.84 kW**), and **Sunday** is the highest day.
- 🌞 Monthly demand is highest in **July (26,609 kWh)** and lowest in **November (20,013 kWh)**.
- ⚠️ **Central** (18,495 minutes) and **West** (18,115 minutes, most outage events) have the most unreliable supply and the lowest efficiency.
- 🩺 **606 readings (6.1%)** come from **Faulty** meters, which show about **16% more** outage time than Active meters.
- 💸 **Commercial + Industrial** account for about **86%** of the total estimated cost.

> 📝 Full list of actionable recommendations: see [`EnergyFindings.txt`](EnergyFindings.txt)

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🧠 **SQL + BI Combined** | Shows the full flow from raw data to dashboard |
| 🎛️ **Interactive** | Slicers update every visual instantly |
| 🗺️ **Location Aware** | Geo heatmap highlights hotspot zones on the map |
| 🎨 **Clean Design** | Consistent custom theme and layout |
| 📊 **Decision Focused** | Ends with clear, actionable recommendations |
| 🔄 **Reusable** | Same structure works for water, gas or any utility data |

---

## 🚀 How to Run

1. **Clone** or **download** this repository
   ```bash
   git clone https://github.com/priyashihora/WattWatch-Urban-Energy-Analytics.git
   ```
2. **SQL:** Import `SmartCityEnergy.csv` into MySQL (database `smartcity`, table `energy_data`) and run `SmartCity_SQL.sql`
3. Install **Power BI Desktop** (free) from the Microsoft website
4. Open `Power BI/WattWatchDashboard.pbix`
5. If asked, update the data source path to `SmartCityEnergy.csv`
6. Click **Refresh** and explore the dashboard 🎉

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

---

## 👤 Author

<div align="center">

### Priya Shihora

[![GitHub](https://img.shields.io/badge/GitHub-PriyaShihora-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/PriyaShihora)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/priyashihora)

> *"Good dashboards don't just show data — they tell decisions."*

**🎓 Role:** Data Analyst | Power BI Enthusiast \
**📍 Location:** India \
**🛠️ Skills:** SQL · Power BI · DAX · Data Visualization · Excel

</div>

---

## 🙏 Acknowledgements

- 📚 [Microsoft Power BI Docs](https://learn.microsoft.com/en-us/power-bi/) — Official Power BI documentation
- 🧮 [DAX Guide](https://dax.guide/) — DAX function reference
- 🐬 [MySQL Documentation](https://dev.mysql.com/doc/) — SQL reference
- 🎥 [YouTube Power BI Tutorials](https://www.youtube.com/) — Learning & inspiration
- 💬 [Power BI Community](https://community.powerbi.com/) — Problem-solving support

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 7 December, 2026*

</div>
