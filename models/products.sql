{{ config(materialized='table') }}

select
    product_id,
    sku,
    category,
    list_price
from {{ source('raw', 'products') }}
