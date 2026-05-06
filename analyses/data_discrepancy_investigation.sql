-- Use this analysis when a dashboard total does not match platform exports.
-- It compares spend by platform and campaign for the latest available reporting date.

with latest_date as (
    select max(report_date) as report_date
    from {{ ref('fact_paid_media_daily') }}
),

campaign_totals as (
    select
        platform,
        campaign_id,
        campaign_name,
        sum(spend_usd) as spend_usd,
        sum(impressions) as impressions,
        sum(clicks) as clicks,
        sum(conversions) as conversions
    from {{ ref('fact_paid_media_daily') }}
    where report_date = (select report_date from latest_date)
    group by 1, 2, 3
)

select
    *,
    spend_usd / nullif(sum(spend_usd) over (partition by platform), 0) as platform_spend_share
from campaign_totals
order by platform, spend_usd desc

