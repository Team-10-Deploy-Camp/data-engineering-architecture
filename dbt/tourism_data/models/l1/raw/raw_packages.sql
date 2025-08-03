-- Bronze layer: Raw tourism packages data
{{ config(
    materialized='table',
) }}

select
    Package,
    City,
    Place_Tourism1,
    Place_Tourism2,
    Place_Tourism3,
    Place_Tourism4,
    Place_Tourism5,
    now() as loaded_at
from {{ source('raw_tourism', 'packages') }}