# Marketing Analytics dbt Warehouse

Portfolio project for a Marketing Data Operations Analyst role supporting paid media reporting for a streaming business.

This repo demonstrates how raw platform-specific campaign exports from Meta, Google, and TikTok can be standardized into a trusted reporting layer for marketing analysts.

## Why This Project Exists

Marketing teams often make budget and creative decisions from dashboards that depend on many upstream ad-platform feeds. When one platform changes a field, sends late data, or produces duplicates, downstream reporting can break quietly.

This project shows how I would build the transformation layer that makes that data reliable.

## What It Does

- Loads sample paid media data from Meta, Google Ads, and TikTok-style CSV exports.
- Stages each platform into a consistent naming convention.
- Unifies campaign-level daily performance into one fact table.
- Adds campaign metadata and budget pacing.
- Defines dbt tests for uniqueness, accepted values, non-null keys, and metric sanity.
- Includes investigation SQL for common data discrepancies.

## Data Sources

The included CSVs are small, privacy-safe sample extracts modeled after public marketing datasets and public analytics schemas:

- [Google Analytics Sample Dataset for BigQuery](https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset)
- [Kaggle: Marketing Campaign Performance Dataset](https://www.kaggle.com/datasets/manishabhatt22/marketing-campaign-performance-dataset)
- [Kaggle: PPC Campaign Performance Data](https://www.kaggle.com/datasets/aashwinkumar/ppc-campaign-performance-data)

Real ad-platform exports from Meta, Google Ads, and TikTok usually require account credentials, so this repo keeps the runnable project offline while preserving realistic paid media fields.

## Repo Structure

```text
.
├── seeds/                 # Raw platform-style campaign extracts
├── models/
│   ├── staging/           # Platform-specific standardization
│   └── marts/             # Reporting-ready dimensions and facts
├── analyses/              # Ad hoc investigation SQL
├── docs/                  # Data dictionary and runbook
└── scripts/               # Lightweight project validation
```

## Core Models

| Model | Purpose |
| --- | --- |
| `stg_meta_ads` | Standardizes Meta campaign export fields |
| `stg_google_ads` | Standardizes Google Ads campaign export fields |
| `stg_tiktok_ads` | Standardizes TikTok campaign export fields |
| `fact_paid_media_daily` | Unified daily campaign performance table |
| `dim_campaign` | Campaign metadata across platforms |
| `mart_campaign_performance` | Analyst-ready reporting mart with pacing and efficiency metrics |

## Skills Demonstrated

- SQL transformations
- dbt modeling and tests
- Marketing analytics metrics: CTR, CPC, CPA, CVR, ROAS
- Paid media data normalization
- Data quality thinking
- Documentation for non-technical stakeholders
- GitHub-ready analytics engineering workflow

## Quick Start

Install dependencies:

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

Run the project with DuckDB:

```bash
dbt seed --profiles-dir .
dbt run --profiles-dir .
dbt test --profiles-dir .
```

Run the lightweight validation script without dbt:

```bash
python scripts/validate_project.py
```

The repo also includes `seeds/meta_ads_public_conversion_sample.csv`, a 150-row normalized sample from the public Facebook ads conversion dataset mirror. To regenerate it:

```bash
python scripts/fetch_public_facebook_ads_sample.py
```

That file is not required for the core dbt run, because the default demo uses tiny platform-style seed files for fast review, but it gives reviewers a real public dataset sample they can inspect without network access.

## Business Impact

This warehouse helps marketing analysts trust campaign performance reporting by making platform-specific data consistent, testable, and easy to investigate when anomalies appear.

## How I Would Explain This In An Interview

> I built this to mirror the transformation layer behind a streaming marketing analytics team. The goal is not just to calculate CTR or ROAS, but to make paid media data reliable enough for weekly spend decisions, campaign pacing reviews, and downstream BI dashboards.
