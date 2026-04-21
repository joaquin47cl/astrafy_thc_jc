
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_3`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
),

-- Reusing the intermediate model for products per order
products_per_order as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_int`.`int_products_per_order`
),

-- Join with orders to get the date and filter by 2023
orders_with_products as (
    select
        o.order_date,
        extract(month from o.order_date)    as month_number,
        format_date('%B', o.order_date)     as month_name,
        p.qty_product
    from orders o
    left join products_per_order p
        on o.order_id = p.order_id
    where extract(year from o.order_date) = 2023
)

-- Calculate the average number of products per order per month
select
    month_number,
    month_name,
    round(avg(qty_product), 2)  as avg_products_per_order
from orders_with_products
group by month_number, month_name
order by month_number
    );
  