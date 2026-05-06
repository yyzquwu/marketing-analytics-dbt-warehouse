# Data Dictionary

## `fact_paid_media_daily`

| Column | Definition |
| --- | --- |
| `report_date` | Daily reporting date from the source platform export. |
| `platform` | Source ad platform. One of `meta`, `google_ads`, or `tiktok`. |
| `account_id` | Advertising account or customer identifier. |
| `campaign_id` | Platform campaign identifier. |
| `campaign_name` | Human-readable campaign name. |
| `ad_group_id` | Source-specific ad set, channel, placement, or grouping field. |
| `campaign_objective` | Platform objective or bidding strategy. |
| `spend_usd` | Daily media cost in USD. |
| `impressions` | Number of ad impressions. |
| `clicks` | Number of clicks. |
| `conversions` | Number of attributed conversion actions. |
| `video_views` | Video or engagement proxy, depending on source platform. |
| `ctr` | Click-through rate: clicks divided by impressions. |
| `cpc_usd` | Cost per click: spend divided by clicks. |
| `conversion_rate` | Conversion rate: conversions divided by clicks. |
| `cpa_usd` | Cost per acquisition: spend divided by conversions. |

## `mart_campaign_performance`

Adds campaign budget metadata, cumulative spend, budget pacing, and CPA target status for reporting.

## Optional Public Facebook Dataset Mapping

The helper script `scripts/fetch_public_facebook_ads_sample.py` maps the public Facebook conversion dataset into the same seed shape as `meta_ads_daily`.

| Public field | Warehouse field |
| --- | --- |
| `xyz_campaign_id` | `campaign_id` |
| `fb_campaign_id` | `adset_id` |
| `Impressions` | `impressions` |
| `Clicks` | `clicks` |
| `Spent` | `spend_usd` |
| `Total_Conversion` | `conversions` |
| `Approved_Conversion` | `video_views` as an engagement/conversion proxy |
