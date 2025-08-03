{{
  config(
    materialized = 'table',
    )
}}

with 
raw_places as (
    select
        Place_Id as place_id,
        Place_Name as place_name,
        Description as place_description,
        Category as category,
        City as city,
        Price as price,
        Rating as avg_rating,
        Time_Minutes as visit_duration_minutes,
        Latitude,
        Longitude
    from {{ ref('raw_tourism_places') }}
)

select 
*,
case when price = 0 then 'Free' 
     when price < 10000 then 'Cheap' 
     when price < 50000 then 'Medium' 
     else 'Expensive' end as price_category, 
case when avg_rating is null then 'No Rating' 
     when avg_rating < 2 then 'Poor' 
     when avg_rating < 4 then 'Average' 
     else 'Good' end as rating_category,
case
when visit_duration_minutes is null or visit_duration_minutes = 0 then 'Unknown Duration'
when visit_duration_minutes < 30 then 'Short Visit'
     when visit_duration_minutes < 120 then 'Medium Visit' 
     else 'Long Visit' end as duration_category
from raw_places
