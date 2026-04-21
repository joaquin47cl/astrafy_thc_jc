# dbt project

## Project Overview
This project is a dbt + BigQuery implementation of the Astrafy take-home challenge.
It covers a series of analytical exercises on orders and sales data from 2022 and 2023.

## Project Architecture

The project follows a layered architecture:

- **Raw**: Seeds loaded from CSV files (orders and sales data)
- **Staging**: Cleaned and renamed raw data, one model per source
- **Intermediate**: Reusable models shared across multiple marts
- **Marts**: Final models answering the business questions

## Data Sources

- `orders_recrutement`: One row per order between 2022 and 2023
- `sales_recrutement`: One row per order and per product between 2022 and 2023

## Exercises

| Exercise | Model | Description |
|----------|-------|-------------|
| 1 | `exercise_1` | Total number of orders in 2023 |
| 2 | `exercise_2` | Number of orders per month in 2023 |
| 3 | `exercise_3` | Average number of products per order per month in 2023 |
| 4 | `exercise_4` | Orders table for 2022 and 2023 with total quantity of products |
| 5 | `exercise_5` | Order segmentation (New, Returning, VIP) for 2023 |
| 6 | `exercise_6` | Orders table for 2023 with order segmentation |

## Setup

### Requirements
- Python 3.8+
- dbt-bigquery

### Installation

1. Clone the repository:
\```bash
git clone https://github.com/joaquin47cl/astrafy_thc_jc.git
\```

2. Install dbt:
\```bash
pip install dbt-bigquery
\```

3. Configure your `profiles.yml` with your BigQuery credentials.

4. Load the raw data:
\```bash
dbt seed
\```

5. Run the models:
\```bash
dbt run
\```

6. Run the tests:
\```bash
dbt test
\```

7. Generate and serve the documentation:
\```bash
dbt docs generate
dbt docs serve
\```

## Project Structure

\```
├── models/
│   ├── staging/        # Cleaned raw data
│   ├── intermediate/   # Reusable intermediate models
│   └── marts/          # Final analytical models
├── seeds/              # Raw CSV data files
└── README.md
\```


## Comments

### Data Preparation

- The data had to be converted to CSV format
- Configured dbt to use `;` as delimiter (`dbt_project.yml`)
- Configured the seeds dataset to be suffixed as `raw` (`dbt_project.yml`)
- Initially tried to specify the column data types in BigQuery using `properties.yml` in the seeds directory
- Finally modified the CSV to replace commas with dots so BigQuery parses decimals automatically, but kept the `properties.yml` as good practice and documentation

Ran `dbt seed` and `dbt seed --full-refresh` throughout the process

### Exercises

- Built the exercises using staging and marts layers
- Halfway through I realized exercises 1, 2 and 3 could have been placed in `analyses/`, but decided to keep them in marts for simplicity and to have everything in a single dataset
- After completing exercise 4, I realized that part of the logic from exercises 3 and 4 could be reused, so I extracted it into the intermediate layer (`int_products_per_order.sql`)