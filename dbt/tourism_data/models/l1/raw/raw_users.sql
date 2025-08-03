-- Bronze layer: Raw user demographic data
{{ config(
    materialized='table',
) }}

select
    User_Id,
    Location,
    Age,
    Region,
    City_User,
    now() as loaded_at
from {{ source('raw_tourism', 'users') }}
where 
1=1

