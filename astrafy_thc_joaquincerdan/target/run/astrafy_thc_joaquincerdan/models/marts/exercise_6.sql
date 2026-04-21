
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_6`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
),

-- Reusing the segmentation model
orders_segmentation as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_5`
),

-- Join orders with the segmentation
final as (
    select
        o.order_date,
        o.customer_id,
        o.order_id,
        o.net_sales,
        s.order_segmentation
    from orders o
    left join orders_segmentation s
        on o.order_id = s.order_id
    where extract(year from o.order_date) = 2023
)

select * from final
order by order_date, customer_id
    );
  