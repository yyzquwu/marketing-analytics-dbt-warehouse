select
    cast(date as date) as report_date,
    'meta' as platform,
    cast(account_id as varchar) as account_id,
    cast(campaign_id as varchar) as campaign_id,
    cast(campaign_name as varchar) as campaign_name,
    cast(adset_id as varchar) as ad_group_id,
    cast(objective as varchar) as campaign_objective,
    cast(spend_usd as double) as spend_usd,
    cast(impressions as integer) as impressions,
    cast(clicks as integer) as clicks,
    cast(conversions as integer) as conversions,
    cast(video_views as integer) as video_views
from {{ ref('meta_ads_daily') }}

