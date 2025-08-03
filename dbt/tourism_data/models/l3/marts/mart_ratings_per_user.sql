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
    u.user_id,
    u.location,
    u.age,
    u.region,
    u.city_user,
    u.age_group,
    p.place_id,
    p.place_name,
    p.place_description,
    p.category,
    p.city,
    p.price,
    p.price_category,
    p.avg_rating,
    p.rating_category,
    p.visit_duration_minutes,
    p.duration_category,
    r.rating as user_rating,
    r.user_rating_category,
    now() as loaded_at
from
    fct_user_ratings r
    join dim_users u on u.user_id = r.user_id
    join dim_tourism_places p on r.place_id = p.place_id
      