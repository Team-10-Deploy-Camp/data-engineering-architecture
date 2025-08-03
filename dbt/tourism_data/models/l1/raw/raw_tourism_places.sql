-- Bronze layer: Raw tourism places data
{{ config(
    materialized='table',
    
) }}

select
    Place_Id,
    Place_Name,
    Description,
    Category,
    City,
    Price,
    Rating,
    Time_Minutes,
    Latitude,
    Longitude,
    now() as loaded_at
from {{ source('raw_tourism', 'tourism') }}