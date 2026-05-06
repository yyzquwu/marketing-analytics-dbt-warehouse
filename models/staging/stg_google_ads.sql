select
    cast(segments_date as date) as report_date,
    'google_ads' as platform,
    cast(customer_id as varchar) as account_id,
    cast(campaign_id as varchar) as campaign_id,
    cast(campaign_name as varchar) as campaign_name,
    cast(advertising_channel_type as varchar) as ad_group_id,
    cast(bidding_strategy_type as varchar) as campaign_objective,
    cast(cost_micros as double) / 1000000 as spend_usd,
    cast(impressions as integer) as impressions,
    cast(clicks as integer) as clicks,
    cast(conversions as integer) as conversions,
    cast(view_through_conversions as integer) as video_views
from {{ ref('google_ads_daily') }}

