{{
  config(
    materialized = 'table',
    )
}}

with user as (
select
    User_Id as user_id,
    trim(Location) as location,
    Age as age,
    trim(Region) as region,
    trim(City_User) as city_user
    from {{ ref('raw_users') }}
    )

select
    *,
    case when age <= 24 then '18-24'
         when age >= 25 and age <= 30 then '25-30'
         when age >= 31 and age <= 34 then '31-34'
         when age >= 35 and age <= 40 then '35-40'
    else '40+' end as age_group
    from user