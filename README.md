Of course. Here is the full `README.md` file with the final section on how to inspect the tables included.

-----

# Procurement Data Processing Pipeline with dbt and DuckDB

This project contains a dbt pipeline designed to ingest, process, and standardize procurement data from multiple raw sources. The final output consists of two clean, reliable data marts ready for business intelligence and platform integration.

## Key Features

  * **Modular & Scalable:** The project follows dbt best practices with a clear, layered structure (`base` -\> `staging` -\> `marts`) that is easy to maintain and scale for new data sources.
  * **Data Quality Assured:** Data tests are implemented at each critical stage to ensure the integrity, uniqueness, and validity of the final datasets.
  * **DRY Principles:** Custom macros (e.g., `union_bids`) are used to keep the codebase clean, reusable, and free of repetition.
  * **Comprehensive Documentation:** The project is fully documented, including model and column descriptions, and a generated dbt documentation site.

-----

## 📁 Project Structure

The repository is organized with the dbt project as a sub-directory, separating it from data, contracts, and environment files.

```
📁 procurement-pipeline-assignment/
├── 📄 .gitignore
├── 📄 README.md
├── 📄 requirements.txt
│
├── 📁 data/
│   ├── 📄 bids_12.jsonl
│   └── ...
│
├── 📁 data_contracts/
│   ├── 📄 output_contract.yml
│   └── 📄 source_12.yaml
│   └── ...
│
├── 📁 datenna_procurements/       # ✅ dbt project root
│   ├── 📁 analyses/
│   ├── 📁 macros/
│   ├── 📁 models/
│   │   ├── 📁 base/
│   │   ├── 📁 marts/
│   │   └── 📁 staging/
│   ├── 📁 seeds/
│   ├── 📁 tests/
│   ├── 📄 dbt_project.yml
│   ├── 📄 packages.yml
│   ├── 📄 profiles.yml
│   └── 📄 procurement.duckdb
│
├── 📁 logs/
└── 📁 venv/
```

-----

## ⚙️ Setup Instructions

To set up and run this project locally, follow these steps:

1.  **Prerequisites:**

      * Python 3.8+
      * `pip` and `venv`

2.  **Clone the Repository:**

    ```bash
    git clone <your-repository-url>
    cd <repository-folder-name>
    ```

3.  **Create and Activate Virtual Environment:**

    ```bash
    python3 -m venv venv
    source venv/bin/activate
    ```

4.  **Install Dependencies:**

    ```bash
    pip install -r requirements.txt
    ```

5.  **Navigate into the dbt Project Directory:**
    **Important:** All dbt commands must be run from within the `datenna_procurements` directory.

    ```bash
    cd datenna_procurements
    ```

6.  **Verify dbt Profile:**
    The `profiles.yml` file is included in the dbt project folder. Its path is configured to create the database file within the dbt project directory (`path: procurement.duckdb`).

7.  **Install dbt Packages:**
    This will install `dbt-utils` as defined in `packages.yml`.

    ```bash
    dbt deps --profiles-dir .
    ```

-----

## 🚀 How to Run the Project

Once the setup is complete and **you are inside the `datenna_procurements` directory**, you can run the entire pipeline.

1.  **Run Models and Tests:**
    This command will execute all models and run all defined tests.

    ```bash
    dbt build --profiles-dir .
    ```

    Upon successful completion, the `procurement.duckdb` file will be created or updated.

2.  **View the Documentation:**
    This command generates a documentation website for the project, including data lineage.

    ```bash
    dbt docs generate --profiles-dir .
    dbt docs serve --profiles-dir .
    ```

    Open the URL provided in the terminal (usually `http://127.0.0.1:8080`) to explore the project documentation.

-----

## 🕵️‍♀️ How to Inspect the Final Tables

After a successful `dbt build`, the final data marts (`procurements` and `bids`) are created inside the `procurement.duckdb` file. You can inspect this data directly using the DuckDB Command Line Interface (CLI).

1.  **Activate Your Virtual Environment** (if not already active).

    ```bash
    source venv/bin/activate
    ```

2.  **Navigate to the dbt Project Directory:**
    Make sure you are inside the `datenna_procurements` folder.

3.  **Launch the DuckDB CLI:**
    Open the database file using the `duckdb` command.

    ```bash
    duckdb procurement.duckdb
    ```

4.  **Run SQL Queries:**
    Once inside the DuckDB CLI, you can run any SQL query.

      * To see all the tables created by dbt:

        ```sql
        SHOW TABLES;
        ```

      * To view the first 10 rows of the final `procurements` mart:

        ```sql
        SELECT * FROM main.procurements LIMIT 10;
        ```

      * To view the first 10 rows of the final `bids` mart:

        ```sql
        SELECT * FROM main.bids LIMIT 10;
        ```

      * To exit the DuckDB CLI, type `.quit`.

-----

## 📊 Data Models Overview

The dbt pipeline is structured in three layers:

1.  **Base:** The first layer (`models/base/`) is responsible for reading the raw, multi-structured JSONL data from the `/data` directory. It unions the files from different sources into a single, consistent base view.
2.  **Staging:** The staging layer (`models/staging/`) selects from the base models to perform essential cleaning, casting, and standardization. This includes renaming columns for clarity and coalescing fields from different sources.
3.  **Marts:** The final layer (`models/marts/`) contains the business-facing tables, ready for consumption.
      * **`procurements`**: This table provides one row per procurement, with aggregated details about the winning bid. It is designed to power the "Procurements Page" use case.
      * **`bids`**: This table provides one row for every bid submitted by a supplier. It includes a boolean flag `is_winning_bid` and is designed to power the "Company Profile Page" use case.

-----

## 📈 Data Lineage

The following diagram shows the complete flow of data from the raw sources to the final data marts. It illustrates how the base models feed into the staging layer, which is then transformed into the final `procurements` and `bids` tables.

**DATA LINEAGE DIAGRAM**
![alt text](image.png)
-----

## 📜 Data Contracts

This project uses data contracts to ensure quality and alignment between data producers and consumers.

  * **Input Contracts (`data_contracts/`):** The `source_*.yaml` files in this directory define the expected schema of the raw data provided by the different sources.
  * **Output Contract (`data_contracts/output_contract.yml`):** This file serves as the final deliverable to the consumer team. It formally documents the schema, data types, and business descriptions for the final `procurements` and `bids` data marts, ensuring that the pipeline output meets their exact requirements.# procurements_dummy
# procurements_dummy
