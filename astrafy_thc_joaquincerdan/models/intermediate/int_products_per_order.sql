with sales as (
    select * from {{ ref('stg_sales') }}
),

-- Sum the total quantity of products per order
final as (
    select
        order_id,
        sum(qty)    as qty_product
    from sales
    group by order_id
)

select * from final