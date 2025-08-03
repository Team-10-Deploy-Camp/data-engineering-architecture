-- Bronze layer: Raw user ratings data
{{ config(
    materialized='table',
    schema='l1'
) }}

select
    User_Id,
    Place_Id,
    Place_Ratings,
    now() as loaded_at
from {{ source('raw_tourism', 'ratings') }}