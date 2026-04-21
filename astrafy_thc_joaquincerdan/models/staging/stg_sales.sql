with source as (
    select * from {{ ref('sales_recrutement') }}
),

renamed as (
    select
        date_date       as order_date,
        customer_id,
        order_id,
        products_id     as product_id,
        net_sales,
        qty
    from source
)

select * from renamed