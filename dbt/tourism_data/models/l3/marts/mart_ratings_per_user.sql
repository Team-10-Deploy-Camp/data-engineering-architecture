{{
  config(
    materialized = 'table',
    )
}}

with 
    dim_tourism_places as(
        select * from {{ ref('dim_tourism_places') }}
    ),
    dim_users as (
        select * from {{ ref('dim_users') }}
    ),
    fct_user_ratings as (
        select * from {{ ref('fct_user_ratings') }}
    )

select
    u.user_id as user_id,
    u.location as user_location,
    u.age as user_age,
    u.region as user_region,
    u.city_user as user_city,
    u.age_group as user_age_group,
    p.place_id as place_id,
    p.place_name as place_name,
    p.place_description as place_description,
    p.category as place_category,
    p.city as place_city,
    p.price as place_price,
    p.price_category as place_price_category,
    p.avg_rating as place_average_rating,
    p.rating_category as place_rating_category,
    p.visit_duration_minutes as place_visit_duration_minutes,
    p.duration_category as place_duration_category,
    r.rating as user_rating,
    r.user_rating_category as user_rating_category,
    p.Latitude as place_latitude,
    p.Longitude as place_longitude,
    now() as loaded_at
from
    fct_user_ratings r
    join dim_users u on u.user_id = r.user_id
    join dim_tourism_places p on r.place_id = p.place_id
      