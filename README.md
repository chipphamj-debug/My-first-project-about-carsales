# Car Sales Data Analyst Using PostgreSQL
## Project Overview
This project focus on analyzing car sales data of European and USA markets to evaluate business performace, understand customer behavior and determine every car models that have high revenue. 

The analysis covers data cleaning, sales performance, customer segmentation, and product performance to support data-driven business decisions.

## Dataset Description
The dataset contains historical car sales transactions from 2012 to 2015, including information about vehicles, customers, sales prices, and transaction dates.

Key Variables

| Column | Description |
|---|---|
| `invoice_number` | Unique identifier associated with an invoice |
| `invoice_date` | Date of the sales transaction |
| `make` | Car manufacturer or brand |
| `model` | Car model |
| `vehicle_type` | Type of vehicle |
| `sale_price` | Selling price of the vehicle |
| `client_name` | Customer name |
| `client_type` | Customer category |
| `client_size` | Customer segment size |
| `country_iso_code` | Country or market identifier |
| `year` | Year of the sales transaction |

## Requirements
**Database**: PostgreSQL (Data cleaning, transformation, and analysis)

**SQL Client**: DBeaver (Database management and SQL query execution)

**Dataset**: Carsales CSV 

**Language**: SQL (Data manipulation, aggregation, and analytical queries)

**Version Control**: Git & GitHub (Version control and project documentation)

## Usage
The analysis is divided into three main sections:

### 1. Sales Performance Analysis
- Calculate total revenue, total vehicles sold, and average selling price.
- Analyze annual revenue trends and year-over-year (YoY) growth.
- Identify the highest and lowest revenue-generating months.

### 2. Customer Analysis
- Analyze customer distribution by type and size.
- Identify customer segments generating the highest revenue.
- Examine sales distribution across countries.
- Compare revenue contributions among customer segments.

### 3. Product Analysis
- Analyze annual revenue by car brand.
- Identify the top 10 car models by revenue.
- Compare average selling prices across car brands.
- Analyze vehicle type distribution.


## Key Findings

### 1. Data Quality
- Identified duplicate invoice numbers and examined transaction records.
- Standardized date formats to support time-based analysis.
- Handled missing values and standardized customer information.

### 2. Sales Performance
- **Overall Performance:** Analyzed total revenue, vehicle sales volume, and average selling price.
- **Annual Revenue Trends:** Examined revenue changes from 2012 to 2015.
- **Monthly Performance:** Evaluated monthly sales performance to identify the highest and lowest revenue-generating months.

### 3. Customer Analysis
- **Customer Segmentation:** Analyzed revenue contributions across customer types and sizes.
- **Geographic Distribution:** Examined transaction distribution across countries.
- **Revenue Contribution:** Identified the highest revenue-generating customer segments within each customer type.

### 4. Product Analysis
- **Brand Performance:** Compared annual revenue contributions across car brands.
- **Top-Selling Models:** Ranked the top 10 car models based on total revenue.
- **Average Selling Price:** Evaluated price differences across car brands.
- **Vehicle Preferences:** Analyzed vehicle type distribution based on transaction volume.

## Business Recommendations

### 1. Sales Performance
- **Revenue Growth:** Monitor year-over-year (YoY) revenue trends to identify periods of declining sales and develop strategies to improve business performance.
- **Seasonal Sales Strategy:** Use monthly sales patterns to plan promotional campaigns and optimize sales activities during low-performing periods.

### 2. Customer Strategy
- **Customer Segmentation:** Prioritize high-revenue customer segments by developing targeted marketing campaigns and personalized sales strategies.
- **Market Expansion:** Evaluate sales distribution across countries to identify potential markets for business expansion.
- **Customer Retention:** Develop loyalty programs and special offers for valuable customer segments to encourage repeat purchases.

### 3. Product Strategy
- **Product Portfolio Optimization:** Prioritize high-performing car brands and models when planning inventory and sales strategies.
- **Pricing Strategy:** Analyze average selling prices across car brands to support competitive pricing decisions.
- **Inventory Management:** Use vehicle type distribution and sales performance to optimize inventory allocation and reduce the risk of overstocking.
## Folder Structure

CarSales-Analysis/
│
├── data/
│   └── carsales.csv
│
├── sql/
│   └── carsales_project.sql
│
└── README.md
