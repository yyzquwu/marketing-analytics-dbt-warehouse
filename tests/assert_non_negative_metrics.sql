select *
from {{ ref('fact_paid_media_daily') }}
where spend_usd < 0
   or impressions < 0
   or clicks < 0
   or conversions < 0
   or video_views < 0

