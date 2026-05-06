select
    cast(stat_time_day as date) as report_date,
    'tiktok' as platform,
    cast(advertiser_id as varchar) as account_id,
    cast(campaign_id as varchar) as campaign_id,
    cast(campaign_name as varchar) as campaign_name,
    cast(placement_type as varchar) as ad_group_id,
    cast(objective_type as varchar) as campaign_objective,
    cast(spend as double) as spend_usd,
    cast(impressions as integer) as impressions,
    cast(clicks as integer) as clicks,
    cast(conversion as integer) as conversions,
    cast(likes + shares as integer) as video_views
from {{ ref('tiktok_ads_daily') }}

