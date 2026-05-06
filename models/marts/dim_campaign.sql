select
    platform,
    campaign_id,
    max(campaign_name) as campaign_name,
    max(campaign_objective) as campaign_objective,
    max(account_id) as account_id,
    min(report_date) as first_report_date,
    max(report_date) as last_report_date
from {{ ref('fact_paid_media_daily') }}
group by 1, 2

