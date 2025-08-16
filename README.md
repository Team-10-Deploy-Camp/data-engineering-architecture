# Tourism Data Analytics Platform

This project provides a comprehensive data engineering platform for analyzing tourism data, built on a modern, containerized stack. It leverages Apache Airflow for orchestration, ClickHouse for high-performance analytics, dbt for data transformation, and Metabase for visualization.

## Technology Stack

*   **Orchestration:** Apache Airflow
*   **Analytical Database:** ClickHouse
*   **Data Transformation:** dbt (Data Build Tool)
*   **Business Intelligence:** Metabase
*   **Containerization:** Docker Compose
*   **Metadata Backend:** PostgreSQL

## Architecture Overview

The platform follows a medallion architecture to progressively refine data from its raw form to aggregated, analytics-ready datasets.

*   **L1 (Bronze):** Raw data ingested directly from sources.
*   **L2 (Silver):** Cleaned, validated, and enriched data.
*   **L3 (Gold):** Aggregated data marts for business intelligence.

Data flows from sources through Airflow, is stored in ClickHouse, transformed by dbt, and finally visualized in Metabase.

## Getting Started

### Prerequisites

*   Docker and Docker Compose installed.

### Setup

1.  **Clone the repository:**
    ```bash
    git clone <repository-url>
    cd astro-airflow-clickhouse
    ```

2.  **Start all services:**
    ```bash
    docker-compose up -d
    ```

## Development

### Running dbt Models

To transform the data, run the dbt models:

```bash
cd dbt/tourism_data
dbt run
```

### Running Data Tests

To validate the data integrity, run the dbt tests:

```bash
dbt test
```

## Accessing Services

Once the services are running, you can access them at the following URLs:

*   **Apache Airflow:** [http://localhost:8080](http://localhost:8080)
*   **ClickHouse (HTTP):** [http://localhost:8123](http://localhost:8123)
*   **Metabase:** [http://localhost:3000](http://localhost:3000)

## Data Specifications

*   **Domain:** Indonesian tourism data.
*   **Categories:** Bahari, Budaya, Cagar Alam, Pusat Perbelanjaan, Taman Hiburan, Tempat Ibadah.
*   **Scale:** 300 users, 437 tourism places.

## Directory Structure

*   `airflow/`: Contains Airflow DAGs, plugins, and configuration.
*   `clickhouse/`: ClickHouse data and configuration.
*   `dbt/`: dbt project for data transformations.
*   `metabase/`: Metabase data and plugins.
*   `docker-compose.yaml`: Defines the services, networks, and volumes for the project.
