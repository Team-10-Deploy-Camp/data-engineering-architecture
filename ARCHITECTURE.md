# Tourism Data Analytics Architecture

## Overview

This project implements a modern data engineering stack for processing tourism recommendation data using containerized services and a medallion architecture pattern.

## Technology Stack

### Core Components

- **Apache Airflow** - Workflow orchestration and data pipeline management
- **ClickHouse** - High-performance columnar analytical database
- **dbt (Data Build Tool)** - Data transformation and modeling
- **Metabase** - Business intelligence and analytics dashboard
- **Docker Compose** - Container orchestration for local development

### Supporting Infrastructure

- **PostgreSQL** - Metadata storage for Airflow and Metabase
- **Python** - Primary programming language for data processing
- **SQL** - Data transformation and querying

## Architecture Patterns

### Medallion Architecture (Lakehouse Pattern)

The project follows a three-tier medallion architecture:

```
Raw Data → L1 (Bronze) → L2 (Silver) → L3 (Gold) → Analytics
```

#### L1 - Bronze Layer (Raw Data)
- **Purpose**: Direct ingestion of source data with minimal processing
- **Schema**: `tourism_data_l1`
- **Models**:
  - `raw_packages.sql` - Tourism package offerings
  - `raw_tourism_places.sql` - Master tourism locations
  - `raw_user_ratings.sql` - User rating transactions
  - `raw_users.sql` - User demographic information

#### L2 - Silver Layer (Core Data)
- **Purpose**: Cleaned, validated, and enriched data with business rules applied
- **Schema**: `tourism_data_l2` 
- **Models**:
  - `dim_tourism_places.sql` - Tourism places dimension with categorizations
  - `dim_users.sql` - User dimension with age groupings
  - `fct_user_ratings.sql` - User ratings fact table

#### L3 - Gold Layer (Data Marts)
- **Purpose**: Business-ready aggregated data optimized for analytics
- **Schema**: `tourism_data_l3`
- **Models**:
  - `mart_ratings_per_user.sql` - Denormalized mart combining all dimensions

### Data Modeling Approach

**Dimensional Modeling**: Uses star schema with fact and dimension tables
- **Fact Table**: User ratings (measures: rating values)
- **Dimensions**: Users, Tourism Places
- **Grain**: One row per user-place rating

## Data Flow

```mermaid
graph TD
    A[Source Data] --> B[Airflow DAGs]
    B --> C[ClickHouse Raw Tables]
    C --> D[dbt L1 Models]
    D --> E[dbt L2 Models]
    E --> F[dbt L3 Models]
    F --> G[Metabase Dashboards]
    
    H[dbt Tests] --> E
    H --> F
```

## Infrastructure Architecture

### Service Communication

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Metabase      │    │    Airflow      │    │   dbt Models    │
│   Port: 3000    │    │   Port: 8080    │    │                 │
└─────────┬───────┘    └─────────┬───────┘    └─────────┬───────┘
          │                      │                      │
          │                      │                      │
          └──────────────────────┼──────────────────────┘
                                 │
                    ┌─────────────┴───────────┐
                    │      ClickHouse        │
                    │   Port: 8123 (HTTP)    │
                    │   Port: 9000 (Native)  │
                    └─────────────────────────┘
                                 │
                    ┌─────────────┴───────────┐
                    │     PostgreSQL         │
                    │ (Metadata & Config)     │
                    └─────────────────────────┘
```

### Data Processing Pipeline

1. **Ingestion**: Raw data loaded into ClickHouse via Airflow
2. **Transformation**: dbt processes data through medallion layers
3. **Quality Assurance**: dbt tests validate data integrity
4. **Analytics**: Metabase connects to ClickHouse for visualization

## Data Specifications

### Domain Coverage
- **Geographic Scope**: 5 Indonesian cities (Bandung, Jakarta, Semarang, Surabaya, Yogyakarta)
- **Tourism Categories**: Bahari, Budaya, Cagar Alam, Pusat Perbelanjaan, Taman Hiburan, Tempat Ibadah
- **Scale**: 300 users, 437 tourism places, rating transactions

### Data Quality Rules
- User ratings: 1-5 scale
- User age range: 18-40 years
- Price range: 0-900,000 IDR
- Geographic coordinates for all tourism places

## Development Workflow

### Local Development
1. Start services: `docker-compose up -d`
2. Develop dbt models: `cd dbt/tourism_data && dbt run`
3. Run tests: `dbt test`
4. Access interfaces:
   - Airflow: http://localhost:8080
   - ClickHouse: http://localhost:8123
   - Metabase: http://localhost:3000

### Deployment Strategy
- **Containerization**: All services run in Docker containers
- **Environment Configuration**: Centralized in `.env` file
- **Schema Management**: dbt handles DDL and versioning
- **Monitoring**: Built-in Airflow and Metabase monitoring

## Benefits of This Architecture

### Scalability
- ClickHouse handles large analytical workloads efficiently
- Medallion pattern enables incremental processing
- Container orchestration supports horizontal scaling

### Maintainability
- Clear separation of concerns across layers
- Version-controlled data transformations via dbt
- Automated testing and documentation

### Flexibility
- Modular design allows component replacement
- SQL-based transformations enable broad developer access
- Multiple access patterns (API, SQL, Dashboard)

### Data Governance
- Built-in data lineage tracking
- Comprehensive testing framework
- Standardized data quality checks