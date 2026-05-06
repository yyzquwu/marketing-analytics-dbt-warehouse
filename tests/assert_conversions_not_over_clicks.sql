select *
from {{ ref('fact_paid_media_daily') }}
where conversions > clicks

