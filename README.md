# Data Engineer Assessment (dbt with Snowflake)

## Project Overview
This repository contains the completed **Data Engineer Assessment** using **dbt** with **Snowflake**.  
The objective of this assessment is to build a working dbt project on Snowflake using publicly available TPC-H sample data.

The project demonstrates:
- Setting up a Snowflake environment  
- Creating and connecting a dbt project  
- Building and testing SQL models  
- Implementing data documentation  
- Using Git for version control  
- Setting up a scheduled dbt Cloud job  

---

## Project Structure
```
snowflake_dbt_assessment/
│
├── models/
│   ├── sources.yml
│   ├── silver/
│   │   ├── stg_orders.sql
│   │   └── silver.yml
│   ├── gold/
│   │   ├── customer_revenue.sql
│   │   ├── revenue_by_year.sql
│   │   └── gold.yml
│
├── dbt_project.yml
├── profiles.yml
└── README.md
```

---

## Data Source
**Database:** `SNOWFLAKE_SAMPLE_DATA`  
**Schema:** `TPCH_SF1`  
**Tables Used:**
- `customer`
- `orders`
- `lineitem`

The Snowflake sample data is provided for analytical use and is read-only.

To create the database if it is not visible in your account:
```sql
CREATE DATABASE SNOWFLAKE_SAMPLE_DATA FROM SHARE SFC_SAMPLES.SAMPLE_DATA;
GRANT IMPORTED PRIVILEGES ON DATABASE SNOWFLAKE_SAMPLE_DATA TO ROLE PUBLIC;
```

---

## Environment Setup

### 1. Snowflake Setup
1. Sign up for a **Snowflake Free Trial** (Enterprise Edition).  
2. Create a virtual warehouse:
   ```sql
   CREATE WAREHOUSE DEV_WH WITH WAREHOUSE_SIZE = 'XSMALL' AUTO_SUSPEND = 60;
   ```
3. Verify that `SNOWFLAKE_SAMPLE_DATA` is available.

### 2. dbt Configuration
Create a new **dbt Cloud project** (or use the CLI) named `snowflake_tpch_demo`.  
Connect it to your Snowflake account using credentials similar to the following:


---

## How to Run the Project


### 1. Build the Models
```bash
dbt run
```

### 2. Run Tests
```bash
dbt test
```

### 3. Generate Documentation
```bash
dbt docs generate



## Models and Logic

### 1. `stg_orders` (Silver Layer)
**Purpose:**  
Cleans and enriches the raw `orders` table by joining it with the `customer` table and adding derived fields.

**Key Columns:**
- `o_orderkey`: Unique order identifier  
- `customer_key`: Foreign key referencing `customer.c_custkey`  
- `customer_name`: Joined from the customer table  
- `order_year`: Extracted from `o_orderdate`  

**Tests:**  
- `unique` and `not_null` on `o_orderkey`  
- `relationships` test between `customer_key` and `customer.c_custkey`

---

### 2. `customer_revenue` (Gold Layer)
**Purpose:**  
Aggregates total revenue per customer using the cleaned orders data.

**Logic:**  
Revenue = `SUM(l_extendedprice * (1 - l_discount))`  

**Joins:**  
`stg_orders` with `lineitem`  

**Tests:**  
- `not_null` on `customer_key`

---

### 3. `revenue_by_year` (Gold Layer - Bonus Model)
**Purpose:**  
Aggregates total yearly revenue across all customers.

**Logic:**  
Revenue per year = `SUM(l_extendedprice * (1 - l_discount))` grouped by `order_year`  

**Tests:**  
- `not_null` on `order_year`

---

## Data Quality Tests

| Test Type | Column | Description |
|------------|---------|-------------|
| not_null | `o_orderkey`, `customer_key` | Ensures no null values in key columns |
| unique | `o_orderkey` | Ensures unique order IDs |
| relationships | `customer_key` = `customer.c_custkey` | Checks referential integrity between staging and source tables |

---

## Documentation
All models and columns are documented in:
- `models/sources.yml`
- `models/silver/silver.yml`
- `models/gold/gold.yml`

Generate documentation with:
```bash
dbt docs generate
```

---


## Deliverables
- A working dbt project connected to Snowflake  
- Source definitions (`sources.yml`)  
- SQL models (`stg_orders.sql`, `customer_revenue.sql`, `revenue_by_year.sql`)  
- Tests (`unique`, `not_null`, `relationships`)  
- Documentation (`silver.yml`, `gold.yml`)  
- README file describing setup, execution, and logic  

---

## Author
**Marwan Hossam**  
GitHub: [https://github.com/marwanhoss]
