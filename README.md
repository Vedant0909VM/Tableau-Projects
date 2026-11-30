# Tableau Data Visualization & Interactive Dashboards Portfolio
![Tableau](https://img.shields.io/badge/Tableau-Desktop-E97627?style=flat)
![SQL Server](https://img.shields.io/badge/SQL%20Server-TSQL-CC2927?style=flat)
![Data Visualization](https://img.shields.io/badge/Data%20Visualization-Interactive%20Dashboards-1F77B4?style=flat)

A collection of end-to-end visual analytics workbooks built in **Tableau Desktop**. These projects demonstrate SQL Server and Excel data connectivity, Tableau calculated fields, geospatial mapping, multi-chart dashboard layouts, quick-filter panels, and interactive cross-sheet filter actions.

---

## Repository Structure

```text
├── Project Student Depression Data.twb   # Student Mental Health & Academic Stress Analysis
├── Tableau Dashboard 1.twb               # Superstore Regional Sales & Profitability Dashboard
├── Tableau Dashboard 2.twb               # UPI Digital Payments & Geospatial Analytics Dashboard
└── README.md                             # Data sources, calculated fields & visual documentation
```

> **Tip for Viewing:** Open any `.twb` file in **Tableau Desktop** or **Tableau Public** (if exporting for standalone sharing without local data sources, use **File → Export Packaged Workbook (`.twbx`)** so Hyper extracts remain bundled inside the file).

---

## Portfolio Overview

| Workbook File | Business Domain | Data Source | Key Tableau Features | Views & Interactivity |
| :--- | :--- | :--- | :--- | :--- |
| **`Project Student Depression Data.twb`** | Education & Mental Health Analytics | SQL Server (`Tableau Project`) | Multi-mark distribution analysis (Area, Pie, Square, Circle, Bar), Cross-Sheet Filter Actions | 5 Worksheets \| 1 Dashboard \| 5 Filter Actions |
| **`Tableau Dashboard 1.twb`** | Retail & E-Commerce Sales | Excel (`Superstore Sales`) | Conditional `Unit Price` Tiering, Customer-Level Scatter Plot, `% of Total` Sales Pie, Time-Series Line | 4 Worksheets \| 1 Dashboard (`2150×860`) \| 4 Filter Actions |
| **`Tableau Dashboard 2.twb`** | FinTech & UPI Digital Payments | Excel (`UPI+Transactions.xlsx`) | Geospatial City Mapping, Demographic `Age Groups` Calculation, 5-Filter Control Panel, Nested Bar Chart | 3 Worksheets \| 1 Dashboard (`1650×860`) \| 3 Filter Actions |

---

## Project 1: Student Mental Health & Academic Stress Analysis (`Project Student Depression Data.twb`)

### Objective
Explore behavioral, financial, and academic drivers across student cohorts to identify how study habits, sleep duration, financial stress, and academic pressure distribute across the student population.

### Data Connection & Schema
* **SQL Server (`localhost` → `Tableau Project` → `[dbo].[Depression+Student+Dataset]`):** Connected to 13 structured attributes (`Gender`, `Age`, `Age_Group`, `Academic_Pressure`, `Study_Satisfaction`, `Sleep_Duration`, `Dietary_Habits`, `Study_Hours`, `Financial_Stress`, `Family_History_of_Mental_Illness`, `Have_you_ever_had_suicidal_thoughts`, `Depression`, `Index_Column`).

### Dashboard Architecture (`Student Account Analysis`)
* **Academic Pressure & Student Count (`AP & SC`):** Plots student headcount (`COUNT(Index_Column)`) across ordinal `Academic Pressure` ratings using labeled Square marks.
* **Financial Stress & Student Count (`FS & SC`):** Visualizes student distribution across ordinal `Financial Stress` levels using labeled Circle marks.
* **Sleep Duration & Student Count (`SD & SC`):** Breaks down student proportions across `Sleep Duration` categories via a labeled Pie chart.
* **Study Hours & Student Count (`SH & SC`):** Tracks student count volume across daily `Study Hours` using an Area chart.
* **Study Satisfaction & Student Count (`SS & SC`):** Compares student counts across ordinal `Study Satisfaction` tiers via a Bar chart.
* **Interactivity:** Configured **5 generated dashboard filter actions** so clicking any academic, financial, or lifestyle tier dynamically filters the remaining four views.

---

## Project 2: Superstore Regional Sales & Profitability Dashboard (`Tableau Dashboard 1.twb`)

### Objective
Evaluate regional revenue share, segment profitability, monthly order volume seasonality, and customer-level profit-to-sales efficiency across retail operations.

### Data Preparation & Calculated Field
* **Data Source:** Connected to `Sample+-+Superstore+Sales+(Excel).xls` (`Orders$`, 23 fields) backed by a Tableau Hyper data extract.
* **Calculated Field (`Grouping based on Unit Price`):** Segments products into three price tiers (`A`, `B`, `C`) for dynamic dashboard filtering:
  ```tableau
  IF [Unit Price] <= 2500 THEN 'A'
  ELSEIF [Unit Price] <= 5000 THEN 'B'
  ELSE 'C'
  END
  ```

### Dashboard Architecture (`Dashboard 1` — `2150 × 860`)
* **Profit by Region and Customer Segment (`Bar Chart`):** Horizontal bar chart comparing `SUM(Profit)` across `Region`, color-encoded and labeled by `Customer Segment`.
* **Order Quantity by Month (`Line Chart`):** Time-series line chart tracking `SUM(Order Quantity)` across monthly `Order Date` intervals.
* **% Sales Contribution and Sales by Region (`Pie Chart`):** Displays regional `SUM(Sales)` alongside `% of Total Sales` table calculations.
* **Profit v/s Sales (`Scatter Plot`):** Plots `SUM(Profit)` against `SUM(Sales)` at the `Customer Name` level of detail to spotlight high-revenue, low-margin outliers.
* **Interactivity:** Includes a `Grouping based on Unit Price` filter control and **4 cross-filter actions** driven by `Region`, `Customer Segment`, `MONTH(Order Date)`, and `Customer Name`.

---

## Project 3: UPI Digital Payments & Geospatial Analytics (`Tableau Dashboard 2.twb`)

### Objective
Monitor digital payment volume across Indian cities, compare payment method adoption across merchants, and segment transaction frequency by customer age cohorts.

### Data Preparation & Calculated Field
* **Data Source:** Connected to `UPI+Transactions (1).xlsx` (`Sheet1$`, 19 transactional and banking attributes) backed by a Tableau Hyper extract.
* **Calculated Field (`Age Groups`):** Classifies customers into three age brackets:
  ```tableau
  IF [CustomerAge] <= 25 THEN 'Age Group 1'
  ELSEIF [CustomerAge] <= 35 THEN 'Age Group 2'
  ELSE 'Age Group 3'
  END
  ```

### Dashboard Architecture (`Dashboard 1` — `1650 × 860`)
* **Total Transactions by City (`Map Visual`):** Geospatial map plotting generated `Latitude` and `Longitude` coordinates by `City`, color-coded and labeled with total transaction `Amount`.
* **Total Transactions by Payment Method and Merchants (`Transactions`):** Nested bar chart breaking down `SUM(Amount)` across `PaymentMethod` and `MerchantName`, color-encoded by payment channel.
* **Number of Transactions by Age Groups (`Age Group`):** Summarizes `COUNT(TransactionID)` across `Age Group 1` ($\le 25$), `Age Group 2` ($26\text{–}35$), and `Age Group 3` ($> 35$).
* **Interactivity:** Features **5 quick-filter dropdowns** (`Purpose`, `PaymentMode`, `DeviceType`, `Currency`, `BankNameReceived`) and **3 cross-sheet filter actions** across `City`, `PaymentMethod`, and `MerchantName`.

---

## Tools & Skills Demonstrated
* **Tableau Desktop:** Calculated Fields (`IF/ELSEIF`), Table Calculations (`% of Total`), Geospatial Mapping (`Latitude`/`Longitude`), Level of Detail (`LOD`) Encodings, Quick Filters, Cross-Sheet Dashboard Filter Actions
* **Data Connectivity & BI:** SQL Server & Excel Integration, Hyper Data Extracts, Cohort Segmentation, Multi-Dimensional Visual Storytelling

---

## Author
**Vedant Mankar** — [GitHub Profile](https://github.com/Vedant0909VM)
