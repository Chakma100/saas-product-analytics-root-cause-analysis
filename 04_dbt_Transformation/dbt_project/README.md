
# SaaS Product Analytics — dbt Project

## Project Overview
This dbt project transforms raw SaaS product data in Snowflake
into clean and analytics-ready datasets.

## Data Warehouse
- Platform: Snowflake
- Database: SAAS_PRODUCT_ANALYTICS_DB
- Raw Schema: RAW
- Staging Schema: STAGING
- Analytics Schema: ANALYTICS

## Transformation Layers

### Staging
Clean and standardize raw source data.

### Intermediate
Combine related datasets and prepare reusable business logic.

### Marts
Create analytical tables for product performance,
user behavior, retention, feature adoption, and revenue.
