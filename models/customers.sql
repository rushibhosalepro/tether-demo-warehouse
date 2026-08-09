{{ config(materialized='table') }}

select
    customer_id,
    signup_date,
    country,
    lifetime_value,
    segment,
    support_tickets
from {{ source('raw', 'customers') }}
