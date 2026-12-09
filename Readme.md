# Amazon Retail Business Intelligence Dashboard

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![Jupyter](https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white)

## Project Overview

An end-to-end retail business intelligence project designed to transform raw e-commerce data into meaningful and actionable business insights using Python, PostgreSQL and Power BI.

The project simulates an Amazon-inspired Indian retail business and analyses sales performance, product profitability, customer behaviour, payment transactions, delivery efficiency, product returns and inventory management across 2021–2025.

This project demonstrates the complete data analytics lifecycle, from data understanding and cleaning to SQL-based business analysis, data modelling and interactive dashboard development.

> **Disclaimer:** This project uses synthetic data created for educational and portfolio purposes. It is not affiliated with Amazon and does not represent actual Amazon business performance.

---

## Table of Contents

- [Business Objectives](#business-objectives)
- [Tools and Technologies](#tools-and-technologies)
- [Dataset Overview](#dataset-overview)
- [Project Structure](#project-structure)
- [Project Workflow](#project-workflow)
- [Key Performance Indicators](#key-performance-indicators)
- [Power BI Dashboard](#power-bi-dashboard)
- [Key Business Insights](#key-business-insights)
- [Business Recommendations](#business-recommendations)
- [Data Quality and Limitations](#data-quality-and-limitations)
- [How to Run the Project](#how-to-run-the-project)
- [Future Enhancements](#future-enhancements)
- [Skills Demonstrated](#skills-demonstrated)
- [Author](#author)

---

## Business Objectives

- Monitor overall revenue, order volume, average order value and year-over-year growth.
- Evaluate product category performance and estimated profitability.
- Analyse relationships between product discounts and sales volume.
- Understand customer demographics, purchase frequency and repeat purchasing behaviour.
- Identify high-performing geographical markets and sales channels.
- Evaluate payment success rates and delivery efficiency.
- Analyse product returns and associated refund amounts.
- Identify inventory replenishment requirements and stock classification inconsistencies.
- Develop an interactive business intelligence solution to support data-driven decision-making.

---

## Tools and Technologies

| Technology | Purpose |
|---|---|
| Python | Data understanding, cleaning and exploratory analysis |
| Pandas | Data manipulation, transformation and validation |
| Jupyter Notebook | Reproducible analytical workflow |
| PostgreSQL | Relational database management and business analysis |
| SQL | Data extraction, aggregation and analytical queries |
| Power BI Desktop | Interactive dashboard development and reporting |
| DAX | Calculated measures, columns and time intelligence |
| VS Code | Development environment and project organisation |
| Git & GitHub | Version control and project presentation |

---

## Dataset Overview

The project uses eight interconnected datasets representing different stages of the e-commerce business lifecycle.

| Dataset | Cleaned Records | Description |
|---|---:|---|
| Customers | 50,000 | Customer profiles, demographics and segments |
| Products | 2,000 | Product catalogue, categories, prices and costs |
| Orders | 200,000 | Order details, dates, statuses and sales channels |
| Order Items | 326,414 | Product quantities, discounts and transaction values |
| Payments | 200,000 | Payment methods, amounts and transaction statuses |
| Shipping | 183,988 | Delivery partners, shipping costs and delivery performance |
| Returns | 15,893 | Return reasons, refund amounts and approval statuses |
| Inventory | 9,056 | Warehouse stock quantities and reorder thresholds |
| **Total** | **987,351** | **Combined cleaned dataset** |

### Dataset Characteristics

- **Industry:** Retail and E-commerce
- **Data Type:** Synthetic relational dataset
- **Time Period:** 2021–2025
- **Geographical Coverage:** India
- **Currency:** Indian Rupee (INR)
- **Number of Tables:** 8
- **Total Cleaned Records:** 987,351

### Dataset Access

- [Raw Datasets](dataset/raw_dataset/)
- [Cleaned Datasets](dataset/cleaned_dataset/)

---

## Project Structure

```text
Amazon-sales-Data-Analysis/
│
├── dataset/
│   ├── raw_dataset/
│   └── cleaned_dataset/
│
├── documentation/
│
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_exploratory_data_analysis.ipynb
│
├── powerbi/
│   └── Amazon Sales.pbix
│
├── screenshots/
│   ├── Page1.png
│   ├── Page2.png
│   ├── Page3.png
│   └── Page4.png
│
├── sql/
│   └── amazon_retail_analysis.sql
│
└── Readme.md
```

---

## Project Workflow

```mermaid
flowchart TD
    A[Raw E-commerce Data] --> B[Data Understanding]
    B --> C[Data Cleaning and Validation]
    C --> D[Cleaned Datasets]
    D --> E[Exploratory Data Analysis]
    D --> F[PostgreSQL Analysis]
    D --> G[Power BI Data Modelling]
    G --> H[DAX Measures and KPIs]
    H --> I[Interactive Dashboards]
    E --> J[Business Insights]
    F --> J
    I --> J
    J --> K[Business Recommendations]
```

### Phase 1: Data Understanding

**Notebook:** [01_data_understanding.ipynb](notebooks/01_data_understanding.ipynb)

The initial phase focused on understanding the structure, characteristics and quality of the raw datasets.

Activities performed:

- Inspected dataset dimensions and column names.
- Examined data types and numerical distributions.
- Identified missing values.
- Detected duplicate records and duplicate identifiers.
- Examined categorical values and date ranges.
- Identified invalid dates and negative numerical values.
- Analysed primary and foreign key relationships.
- Performed referential integrity checks.

### Phase 2: Data Cleaning and Transformation

**Notebook:** [02_data_cleaning.ipynb](notebooks/02_data_cleaning.ipynb)

The raw datasets were cleaned and transformed to improve their reliability and suitability for business analysis.

Activities performed:

- Removed 5,109 duplicate records across transactional tables.
- Standardised data types.
- Converted date columns into appropriate date formats.
- Reconstructed missing discount values using available pricing information.
- Handled missing categorical values.
- Identified and handled invalid numerical records.
- Validated primary key uniqueness.
- Examined unmatched foreign key records.
- Exported cleaned datasets for SQL and Power BI analysis.

### Phase 3: Exploratory Data Analysis

**Notebook:** [03_exploratory_data_analysis.ipynb](notebooks/03_exploratory_data_analysis.ipynb)

Exploratory data analysis was performed to identify meaningful patterns, trends, anomalies and business opportunities.

Key analytical areas:

- Revenue and sales performance.
- Yearly sales trends.
- Product category performance.
- Customer purchasing behaviour.
- Payment transaction patterns.
- Delivery performance.
- Product returns.
- Inventory management.

The findings from this phase helped define the business KPIs and dashboard requirements.

### Phase 4: PostgreSQL Analysis

**SQL Script:** [amazon_retail_analysis.sql](sql/amazon_retail_analysis.sql)

The cleaned datasets were imported into a PostgreSQL database named `amazon_retail`.

The SQL analysis consists of 17 business analysis sections.

| No. | Analysis |
|---:|---|
| 1 | Overall Sales KPIs |
| 2 | Yearly Sales Performance |
| 3 | Year-over-Year Revenue Growth |
| 4 | Product Category Performance |
| 5 | Top-Performing Products |
| 6 | Top-Spending Customers |
| 7 | Customer Segment Analysis |
| 8 | Payment Method Analysis |
| 9 | Payment Success Rate Analysis |
| 10 | Delivery Partner Performance |
| 11 | Delivery Status Analysis |
| 12 | Return Reason Analysis |
| 13 | Return Status Analysis |
| 14 | Inventory Status Analysis |
| 15 | Inventory Data Consistency |
| 16 | Products Requiring Reorder |
| 17 | Warehouse Replenishment Requirements |

#### SQL Concepts Applied

- SELECT statements
- Filtering and sorting
- Aggregate functions
- GROUP BY and HAVING
- Table joins
- Conditional expressions
- Window functions
- Year-over-year growth calculations
- Data validation queries
- Business KPI calculations

### Phase 5: Power BI Data Modelling

**Power BI File:** [Amazon Sales.pbix](powerbi/Amazon%20Sales.pbix)

The cleaned datasets were imported into Power BI and connected through a relational data model.

Activities performed:

- Established relationships between the eight datasets.
- Created a dedicated Date Table.
- Configured relationships and filter directions.
- Created a dedicated `_Measures` table.
- Developed DAX measures for business KPIs.
- Created calculated columns for customer segmentation.
- Implemented time intelligence calculations.
- Developed interactive charts and visualisations.
- Added slicers, drill-down functionality and tooltips.
- Applied conditional formatting to improve readability.

#### DAX Measures and Calculations

| Category | Measures |
|---|---|
| Sales | Total Revenue, Total Orders, Average Order Value, Total Units Sold |
| Growth | Previous Year Revenue, YoY Revenue Growth % |
| Profitability | Estimated Gross Profit, Gross Profit Margin %, Average Discount % |
| Customers | Total Customers, Revenue Per Customer, Repeat Customers, Repeat Customer Rate % |
| Payments | Successful Payments, Payment Success Rate % |
| Shipping | Total Shipments, Delayed Shipments, Delayed Shipment % |
| Returns | Total Returns, Approved Returns, Return Approval Rate %, Recorded Refund Amount |
| Inventory | Products Requiring Reorder, Replenishment Gap, Zero Stock Records, Positive Stock Records, Missing Stock Records |

---

## Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Recorded Revenue | ₹188.11 Crore |
| Total Orders | 200,000 |
| Average Order Value | ₹9,405.72 |
| Total Units Sold | 418,122 |
| Registered Customers | 50,000 |
| Active Customers | 49,071 |
| Total Products | 2,000 |
| Total Shipments | 183,988 |
| On-Time Delivery Rate | 83.97% |
| Delayed Shipment Rate | 16.03% |
| Total Return Records | 15,893 |
| Approved Return Records | 8,050 |
| Inventory Records Requiring Reorder | 469 |

> These figures represent baseline project metrics before interactive dashboard filters are applied.

---

## Power BI Dashboard

The Power BI report consists of four analytical pages, each designed to address a specific business area.

### Page 1: Executive Overview

Provides a high-level overview of overall business performance through key performance indicators and strategic visualisations.

#### Key Features

- Total Revenue
- Total Orders
- Average Order Value
- Total Customers
- Total Units Sold
- Yearly Revenue Performance
- Revenue by Product Category
- Category Revenue vs Sales Volume
- Top 10 Products by Revenue
- Customer Segment Revenue Contribution
- Customer Acquisition Trend

![Executive Overview Dashboard](screenshots/Page1.png)

[View Full-Size Dashboard](screenshots/Page1.png)

---

### Page 2: Operations Analysis

Evaluates operational efficiency across delivery management, payment transactions, product returns and inventory management.

#### Key Features

- Delivery Reliability Analysis
- Delivery Partner Performance
- Average Delivery Time Comparison
- Shipping Cost Comparison
- Return Reasons Analysis
- Payment Method Performance
- Payment Success Rate Analysis
- Warehouse Replenishment Requirements
- Inventory Status vs Actual Stock Availability

#### Interactive Filters

- Delivery Partner
- Delivery Status
- Payment Method
- Return Status
- Warehouse ID

![Operations Analysis Dashboard](screenshots/Page2.png)

[View Full-Size Dashboard](screenshots/Page2.png)

---

### Page 3: Product & Sales Analysis

Provides detailed insights into product performance, profitability, sales patterns and revenue-generating channels.

#### Key Features

- Product Category and Subcategory Performance
- Category-Level Drill-Down Analysis
- Estimated Gross Profit by Category
- Gross Profit Margin Analysis
- Discount vs Sales Volume
- Monthly Sales Performance by Year
- Sales Channel Performance by Year

#### Interactive Filters

- Year
- Product Category
- Product Subcategory
- Sales Channel

![Product and Sales Analysis Dashboard](screenshots/Page3.png)

[View Full-Size Dashboard](screenshots/Page3.png)

---

### Page 4: Customer Analysis

Focuses on customer purchasing behaviour, demographics, geographical distribution and customer value.

#### Key Features

- Customer Purchase Frequency Distribution
- Revenue by Age Group and Gender
- State-wise Revenue Distribution
- Customer Segment Spending Behaviour
- Revenue Per Customer
- Yearly Repeat Customer Rate
- Top 10 Customers by Revenue

#### Interactive Filters

- Year
- State
- Gender
- Customer Segment

![Customer Analysis Dashboard](screenshots/Page4.png)

[View Full-Size Dashboard](screenshots/Page4.png)

---

## Key Business Insights

### 1. Revenue Growth

| Year | Recorded Revenue | YoY Growth |
|---|---:|---:|
| 2021 | ₹17.31 Cr | — |
| 2022 | ₹25.01 Cr | 44.48% |
| 2023 | ₹33.03 Cr | 32.05% |
| 2024 | ₹45.37 Cr | 37.39% |
| 2025 | ₹67.02 Cr | 47.71% |

- Revenue increased consistently throughout the five-year period.
- 2025 recorded the highest annual revenue of approximately ₹67.02 crore.
- The highest annual growth rate was recorded in 2025 at 47.71%.
- Annual totals exclude records with invalid order dates.

### 2. Product Performance

- Electronics emerged as the highest revenue-generating category, contributing approximately ₹50.94 crore.
- Musical Instruments ranked second with approximately ₹33.44 crore.
- Electronics and Musical Instruments together accounted for approximately 44.8% of revenue associated with matched product records.
- Eight of the ten highest revenue-generating products belonged to the Electronics category.

### 3. Customer Behaviour

- 49,071 out of 50,000 registered customers had recorded orders.
- Customers initially classified as New contributed approximately 55.11% of recorded revenue.
- Regular customers contributed approximately 34.92%.
- High Value customers contributed approximately 9.98%.
- Purchase frequency analysis provides a foundation for identifying repeat customers and inactive registered customers.

### 4. Payment Performance

- Known payment methods recorded success rates ranging between approximately 92.68% and 93.13%.
- Cash on Delivery recorded the highest success rate among known payment methods.
- Net Banking recorded the lowest success rate among known payment methods.
- Differences between payment methods were relatively small, indicating broadly consistent transaction performance.

### 5. Delivery Performance

- A total of 183,988 shipments were recorded.
- 154,496 shipments were delivered on time.
- 29,492 shipments were delayed.
- The overall on-time delivery rate was 83.97%.
- The delayed shipment rate was 16.03%.
- Delivery partner performance was evaluated using average delivery time and average shipping cost.

### 6. Product Returns

- A total of 15,893 return records were identified.
- Late delivery was the most frequently recorded return reason, accounting for 2,319 records.
- 8,050 return records were approved.
- Approved return records represented approximately ₹4.71 crore in approved refund amounts.
- Return analysis provides opportunities to investigate fulfilment efficiency and product quality.

### 7. Inventory Management

- 469 warehouse-product inventory records were at or below their reorder thresholds.
- WH-04 recorded the highest aggregate replenishment gap of 964 units.
- 140 inventory records contained missing or invalid available stock quantities.
- 2,935 records classified as Out Of Stock actually contained positive available stock quantities.
- This inconsistency highlights the importance of validating inventory classifications before making replenishment decisions.

---

## Business Recommendations

| Business Area | Recommendation |
|---|---|
| Sales Growth | Use historical and seasonal sales patterns to support demand planning. |
| Product Performance | Monitor category-level profitability alongside revenue contribution. |
| Revenue Concentration | Evaluate dependency on high-performing product categories. |
| Discount Strategy | Investigate discount effectiveness while protecting product margins. |
| Customer Engagement | Develop targeted loyalty and re-engagement campaigns. |
| Geographic Performance | Investigate underperforming regional markets before allocating marketing resources. |
| Delivery Management | Analyse delivery delays by partner and shipment characteristics. |
| Product Returns | Investigate frequent return reasons and improve fulfilment processes. |
| Inventory Management | Prioritise warehouse-product records requiring replenishment review. |
| Data Quality | Validate stock classifications against actual quantities and reorder thresholds. |

These recommendations are illustrative actions derived from synthetic data and demonstrate how analytical findings can support business decision-making.

---

## Data Quality and Limitations

Maintaining transparency regarding data quality and analytical limitations is an important part of this project.

### Data Quality Issues Identified

| Issue | Observation |
|---|---|
| Duplicate Records | 5,109 duplicate records removed |
| Invalid Order Dates | 350 records identified |
| Unmatched Product IDs | 80 order-item records |
| Missing Inventory Quantities | 140 records |
| Inventory Classification Issues | Recorded stock statuses inconsistent with actual quantities |

### Analytical Limitations

- The dataset is synthetic and does not represent actual Amazon business operations.
- Total revenue is calculated from recorded order-item line totals across all order statuses and does not represent verified collected revenue.
- Invalid order dates are excluded from date-based analysis.
- Unmatched product identifiers may be excluded from product-level calculations or appear under a blank category.
- Estimated gross profit excludes shipping expenses, refunds and other operating costs.
- Approved refund amounts do not necessarily represent completed refund payments.
- Inventory data represents a single snapshot dated 31 December 2025.
- Historical inventory trends cannot be inferred from a single snapshot.
- Replenishment gaps represent differences from reorder thresholds rather than definitive purchase quantities.
- Customer segments represent initial classifications rather than dynamically updated customer segments.
- Repeat customer rate measures multiple purchases within a selected period rather than retention across consecutive periods.
- Lifetime purchase frequency groups do not dynamically recalculate with date filters.
- Relationships between discounts and sales volume do not establish causation.

---

## How to Run the Project

### Prerequisites

Ensure the following tools are installed:

- Python
- Jupyter Notebook
- PostgreSQL
- Power BI Desktop
- VS Code
- Git (Optional)

### Step 1: Download the Repository

Download the repository using the GitHub **Code → Download ZIP** option.

Alternatively, clone the repository using the URL available under the GitHub Code button.

### Step 2: Set Up the Python Environment

Open a terminal in the project directory.

Create a virtual environment:

```powershell
python -m venv .venv
```

Activate the virtual environment on Windows:

```powershell
.\.venv\Scripts\Activate.ps1
```

Install the required analytical libraries:

```powershell
python -m pip install pandas numpy matplotlib seaborn jupyter
```

Install any additional dependencies required by the notebooks.

### Step 3: Execute the Python Notebooks

Run the notebooks in the following order:

1. `01_data_understanding.ipynb`
2. `02_data_cleaning.ipynb`
3. `03_exploratory_data_analysis.ipynb`

Update local dataset paths if necessary.

### Step 4: Execute PostgreSQL Analysis

Create a PostgreSQL database:

```sql
CREATE DATABASE amazon_retail;
```

Create the required tables according to the cleaned dataset schemas.

Import all eight cleaned CSV datasets into their respective tables.

Execute the SQL analysis script:

[amazon_retail_analysis.sql](sql/amazon_retail_analysis.sql)

The SQL analysis assumes that the required database tables have already been created and populated.

### Step 5: Open the Power BI Dashboard

1. Open Power BI Desktop.
2. Open [Amazon Sales.pbix](powerbi/Amazon%20Sales.pbix).
3. Navigate to **Transform Data → Data Source Settings** if source paths need to be updated.
4. Connect the report to the cleaned datasets.
5. Refresh the data.
6. Explore the four interactive dashboard pages.

If the map visual is disabled, navigate to:

**File → Options and Settings → Options → Security**

Enable Map and Filled Map visuals if permitted.

---

## Future Enhancements

- Automated data ingestion and transformation pipelines.
- Automated data quality validation.
- Sales forecasting and demand prediction.
- Customer cohort retention analysis.
- RFM-based customer segmentation.
- Customer lifetime value prediction.
- Historical inventory tracking.
- Advanced profitability analysis incorporating operational expenses.
- Automated dashboard refresh and reporting.
- Integration with cloud-based data platforms.

---

## Skills Demonstrated

### Technical Skills

- Python Programming
- Pandas
- Data Cleaning
- Data Transformation
- Exploratory Data Analysis
- SQL Querying
- PostgreSQL
- Relational Database Management
- Data Modelling
- DAX
- Power BI
- Data Visualisation
- Business Intelligence

### Analytical Skills

- Business Requirement Understanding
- KPI Development
- Sales Performance Analysis
- Customer Behaviour Analysis
- Operational Performance Analysis
- Inventory Analysis
- Data Quality Assessment
- Trend Analysis
- Business Problem Solving
- Data Storytelling
- Business Recommendation Development

---

## Author

### Sanyuj Rathod

**Data Analytics | Business Intelligence**

Passionate about transforming raw data into meaningful insights through analytical thinking, data visualisation and business intelligence.

**Technical Expertise:** Python, SQL, PostgreSQL, Power BI, Excel and Data Analytics.

---

## Acknowledgement

This project was independently developed as part of a data analytics portfolio to demonstrate practical expertise in end-to-end business intelligence, relational data analysis and interactive dashboard development.

---

<p align="center">
  <b>Beyond Numbers, Into Insights</b>
</p>

<p align="center">
  If you found this project useful, consider giving the repository a star.
</p>