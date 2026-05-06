with unioned as (
    select * from {{ ref('stg_meta_ads') }}
    union all
    select * from {{ ref('stg_google_ads') }}
    union all
    select * from {{ ref('stg_tiktok_ads') }}
)

select
    report_date,
    platform,
    account_id,
    campaign_id,
    campaign_name,
    ad_group_id,
    campaign_objective,
    spend_usd,
    impressions,
    clicks,
    conversions,
    video_views,
    {{ safe_divide('clicks', 'impressions') }} as ctr,
    {{ safe_divide('spend_usd', 'clicks') }} as cpc_usd,
    {{ safe_divide('conversions', 'clicks') }} as conversion_rate,
    {{ safe_divide('spend_usd', 'conversions') }} as cpa_usd
from unioned

