with daily as (
    select * from {{ ref('fact_paid_media_daily') }}
),

budget as (
    select
        platform,
        campaign_id,
        business_unit,
        cast(campaign_start_date as date) as campaign_start_date,
        cast(campaign_end_date as date) as campaign_end_date,
        cast(total_budget_usd as double) as total_budget_usd,
        primary_kpi,
        cast(target_cpa_usd as double) as target_cpa_usd
    from {{ ref('campaign_budget') }}
),

joined as (
    select
        daily.report_date,
        daily.platform,
        daily.campaign_id,
        daily.campaign_name,
        budget.business_unit,
        budget.primary_kpi,
        budget.total_budget_usd,
        budget.target_cpa_usd,
        daily.spend_usd,
        daily.impressions,
        daily.clicks,
        daily.conversions,
        daily.video_views,
        daily.ctr,
        daily.cpc_usd,
        daily.conversion_rate,
        daily.cpa_usd,
        sum(daily.spend_usd) over (
            partition by daily.platform, daily.campaign_id
            order by daily.report_date
            rows between unbounded preceding and current row
        ) as cumulative_spend_usd
    from daily
    left join budget
        on daily.platform = budget.platform
        and daily.campaign_id = budget.campaign_id
)

select
    *,
    {{ safe_divide('cumulative_spend_usd', 'total_budget_usd') }} as budget_used_pct,
    case
        when cpa_usd is null then 'no_conversions'
        when cpa_usd <= target_cpa_usd then 'at_or_below_target'
        else 'above_target'
    end as cpa_status
from joined

