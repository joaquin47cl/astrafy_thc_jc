with orders as (
    select * from {{ ref('stg_orders') }}
)

select
    count(order_id) as total_orders
from orders
where extract(year from order_date) = 2023