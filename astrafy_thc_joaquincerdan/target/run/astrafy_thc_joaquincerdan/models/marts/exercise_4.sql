
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_4`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
),

-- Reusing the intermediate model for products per order
products_per_order as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_int`.`int_products_per_order`
),

-- Join orders with the product count
final as (
    select
        o.order_date,
        o.customer_id,
        o.order_id,
        o.net_sales,
        p.qty_product
    from orders o
    left join products_per_order p
        on o.order_id = p.order_id
    where extract(year from o.order_date) in (2022, 2023)
)

select * from final
    );
  