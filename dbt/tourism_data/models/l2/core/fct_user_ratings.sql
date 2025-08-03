{{config(
    materialized='table',
)}}

with ratings as (
    select
        User_Id as user_id,
        Place_Id as place_id,
        Place_Ratings as rating
    from {{ ref('raw_user_ratings') }}
)

select *,
    case when rating < 2 then 'Poor'
         when rating < 4 then 'Average'
         else  'Good' end as user_rating_category
from ratings