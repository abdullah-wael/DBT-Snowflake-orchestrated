# 🏗️ Northwind Data Warehouse — dbt + Snowflake

A production-style data warehouse built on the [Northwind](https://github.com/jpwhite3/northwind-SQLite3) database using **dbt Core** and **Snowflake**, following the **Medallion Architecture** (Bronze → Silver → Gold) and **Kimball dimensional modeling** principles.

Orchestrated with **Apache Airflow** running in Docker.

---

## 🗂️ Project Structure

```
snowflake_project/
├── models/
│   ├── bronze/       # Raw source views (pass-through from Snowflake RAW schema)
│   ├── silver/       # Cleaned & standardized models
│   └── gold/         # Dimensional models (facts & dims) ready for analytics
├── macros/
├── seeds/
├── tests/
├── dbt_project.yml
└── profiles.yml
```

---

## 🏛️ Architecture

### Medallion Layers

| Layer  | Materialization | Purpose |
|--------|----------------|---------|
| Bronze | `view`         | Direct pass-through from `PROJECT_DATA.RAW` source tables — no transformation |
| Silver | `view`         | Cleaning: TRIM, COALESCE, date validation, deduplication |
| Gold   | `table`        | Star schema: fact tables + dimension tables ready for BI tools |

---

## 📐 Data Model (Mermaid)

```mermaid
erDiagram
    dim_date {
        date date_day PK
    }
    dim_customer {
        string customer_key PK
        int customer_id
        string company_name
        string city
        string country_region
    }
    dim_employee {
        string employee_key PK
        int employee_id
        string first_name
        string last_name
        string job_title
    }
    dim_products {
        string product_key PK
        int product_id
        string product_name
        string category
        float list_price
    }
    dim_shipper {
        string shipper_key PK
        int shipper_id
        string company_name
    }
    dim_supplier {
        string supplier_key PK
        int supplier_id
        string company
    }
    dim_order_status {
        string order_status_key PK
        int order_status_id
        string order_status_name
    }
    dim_order_details_status {
        string order_details_status_key PK
        int order_details_status_id
        string order_details_status_name
    }
    dim_purchase_order_status {
        string purchase_order_status_key PK
        int purchase_order_status_id
        string purchase_order_status_name
    }
    dim_inventory_transaction_types {
        string transaction_type_key PK
        int transaction_type_id
        string transaction_type_name
    }

    fact_order_details {
        string order_detail_key PK
        string product_key FK
        string customer_key FK
        string employee_key FK
        string shipper_key FK
        date date_day FK
        int quantity
        float unit_price
        float discount
    }

    fact_purchase_order_details {
        string purchase_order_detail_key PK
        string product_key FK
        string supplier_key FK
        string employee_key FK
        string purchase_order_status_key FK
        date date_day FK
        int quantity
        float unit_cost
    }

    fact_inventory_transactions {
        string inventory_transaction_key PK
        string product_key FK
        string transaction_type_key FK
        date created_date_day FK
        date modified_date_day FK
        int quantity
    }

    fact_order_details ||--o{ dim_customer : "customer_key"
    fact_order_details ||--o{ dim_employee : "employee_key"
    fact_order_details ||--o{ dim_products : "product_key"
    fact_order_details ||--o{ dim_shipper : "shipper_key"
    fact_order_details ||--o{ dim_date : "date_day"

    fact_purchase_order_details ||--o{ dim_supplier : "supplier_key"
    fact_purchase_order_details ||--o{ dim_employee : "employee_key"
    fact_purchase_order_details ||--o{ dim_products : "product_key"
    fact_purchase_order_details ||--o{ dim_purchase_order_status : "purchase_order_status_key"
    fact_purchase_order_details ||--o{ dim_date : "date_day"

    fact_inventory_transactions ||--o{ dim_products : "product_key"
    fact_inventory_transactions ||--o{ dim_inventory_transaction_types : "transaction_type_key"
    fact_inventory_transactions ||--o{ dim_date : "created_date_day"
    fact_inventory_transactions ||--o{ dim_date : "modified_date_day"
```

---

## ⚙️ Tech Stack

| Tool | Role |
|------|------|
| **dbt Core 1.11** | Transformation, testing, documentation |
| **Snowflake** | Cloud data warehouse |
| **Apache Airflow 3.x** | Orchestration (Docker) |
| **dbt-utils** | Surrogate key generation (`generate_surrogate_key`) |
| **dbt-date** | Date dimension generation |
| **Docker + Docker Compose** | Airflow containerization |

---

## 🧪 Testing

127 data tests defined in `sources.yaml` covering:

- `not_null` on all critical columns
- `unique` on all primary keys
- `relationships` (FK integrity) across all source tables

```bash
dbt test
```

**Results:** 121 passed / 6 failures — failures are **known data quality issues in the raw source** (duplicate customer/product IDs, orphaned FK references), not pipeline bugs.

---

## 🔁 Airflow DAG

The pipeline is orchestrated via a DAG that runs dbt commands in sequence:

```
dbt_run_bronze → dbt_run_silver → dbt_run_gold → dbt_test
```

Each step uses `BashOperator` pointing to the dbt project mounted inside the Airflow container at `/opt/airflow/dbt_project/snowflake_project`.

---

## 🚀 Getting Started

### 1. Clone the repo

```bash
git clone https://github.com/<your-username>/northwind-dbt-snowflake.git
cd northwind-dbt-snowflake
```

### 2. Configure dbt profile

Create `~/.dbt/profiles.yml`:

```yaml
snowflake_project:
  target: dev
  outputs:
    dev:
      type: snowflake
      account: <your_account>
      user: <your_user>
      password: <your_password>
      role: <your_role>
      warehouse: <your_warehouse>
      database: PROJECT_DATA
      schema: RAW
      threads: 4
```

### 3. Install dependencies

```bash
dbt deps
```

### 4. Run the pipeline

```bash
dbt run --select bronze
dbt run --select silver
dbt run --select gold
dbt test
```

### 5. Generate docs

```bash
dbt docs generate
dbt docs serve
```

---

### 6. Run with Airflow (Docker)

```bash
# Setup
mkdir -p ./dags ./logs ./plugins ./config
echo "AIRFLOW_UID=$(id -u)" > .env

# Start
docker compose up -d
```

Access Airflow UI at `http://localhost:8080` (default credentials: `airflow` / `airflow`).

---

## 📁 Source Data

The raw data comes from the **Northwind** sample database loaded into Snowflake under `PROJECT_DATA.RAW`. Tables include:

`CUSTOMERS` · `EMPLOYEES` · `EMPLOYEE_PRIVILEGES` · `PRIVILEGE` · `ORDERS` · `ORDER_DETAILS` · `ORDER_DETAILS_STATUS` · `PRODUCTS` · `SUPPLIERS` · `SHIPPERS` · `INVOICES` · `INVENTORY_TRANSACTIONS` · `INVENTORY_TRANSACTION_TYPES` · `PURCHASE_ORDERS` · `PURCHASE_ORDER_DETAILS` · `PURCHASE_ORDER_STATUS` · `ORDERS_STATUS` · `ORDERS_TAX_STATUS`

---

## 👤 Author

**Abdullah Wael**  
Data Engineering Student  
[GitHub](https://github.com/abdullah-wael)