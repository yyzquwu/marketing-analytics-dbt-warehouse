# Paid media reporting with dbt and DuckDB

I built this warehouse to track how much of a campaign's budget we've spent so far and what we paid per conversion each day.

The sample covers six campaigns across Meta, Google Ads, and TikTok over three days. Each platform has its own CSV format. I use dbt to standardize the exports, check for duplicate campaign days, and join daily performance to the campaign budget. Everything runs locally in DuckDB without ad account credentials.

## Build the warehouse

From the repository root, create a Python environment and use the included [DuckDB profile](profiles.yml).

```sh
python -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
dbt seed --profiles-dir .
dbt run --profiles-dir .
dbt test --profiles-dir .
```

For a quick check without dbt, run `python scripts/validate_project.py`. It reads the three sample exports, checks for duplicates and inconsistent metrics, and should report **18 unified campaign-day rows**.

## Follow one campaign

Open `marketing_analytics.duckdb` in a DuckDB client and run this query.

```sql
select
    report_date,
    spend_usd,
    round(cpa_usd, 2) as daily_cpa,
    target_cpa_usd,
    cpa_status,
    round(100 * budget_used_pct, 2) as budget_used_percent
from mart_campaign_performance
where platform = 'google_ads' and campaign_id = 'GOOG-C101'
order by report_date;
```

On April 1, the [Google Ads export](seeds/google_ads_daily.csv) records `2240500000` cost micros. That works out to **$2,240.50** in spend and **$5.44** per conversion across 412 conversions, below the $6 target. By April 3 the campaign has used **10.05%** of its $70,000 budget.

I keep those time periods separate. CPA describes a single day here. Budget usage accumulates from the first available row, so a partial export can understate total spend.

## How the models fit together

| Layer | What to look for |
| --- | --- |
| [Staging views](models/staging/) | `stg_meta_ads`, `stg_google_ads` and `stg_tiktok_ads` translate platform fields to common dates, IDs, spend and counts. |
| [Daily fact](models/marts/fact_paid_media_daily.sql) | One row per platform, campaign and date. CTR, CPC, conversion rate and CPA return `NULL` for a zero denominator. |
| [Campaign dimension](models/marts/dim_campaign.sql) | Campaign metadata and the first and last dates in the exports. |
| [Performance mart](models/marts/mart_campaign_performance.sql) | The daily fact joined to [budgets and CPA targets](seeds/campaign_budget.csv) by platform and campaign ID. |

The [schema tests](models/schema.yml) check keys, required fields and allowed values. [SQL tests](tests/) flag negative metrics, clicks above impressions and conversions above clicks. If a total looks wrong, start with the [investigation SQL](analyses/data_discrepancy_investigation.sql), [data dictionary](docs/data_dictionary.md) and [troubleshooting guide](docs/troubleshooting_runbook.md).

Check platform-specific definitions before combining other metrics. For example, the Google Ads staging view maps view-through conversions into `video_views`, so I wouldn't sum that field across platforms.

## Data sources

The core exports are illustrative. For schema references, see the [Google Analytics sample](https://developers.google.com/analytics/bigquery/web-ecommerce-demo-dataset), [Marketing Campaign Performance](https://www.kaggle.com/datasets/manishabhatt22/marketing-campaign-performance-dataset) and [PPC Campaign Performance](https://www.kaggle.com/datasets/aashwinkumar/ppc-campaign-performance-data).

I also included a [150-row Facebook conversion sample](seeds/meta_ads_public_conversion_sample.csv) with assigned dates and campaign names. Run `python scripts/fetch_public_facebook_ads_sample.py` to refresh it from the public mirror. The reporting models use the three daily exports above.
