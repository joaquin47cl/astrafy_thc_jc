
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_5`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
),

-- Count the number of orders per customer in the 12 months prior to each order
orders_with_previous_count as (
    select
        order_date,
        customer_id,
        order_id,
        count(order_id) over (
            partition by customer_id
            order by unix_date(order_date)
            range between 365 preceding and 1 preceding
        )                       as previous_orders_count
    from orders
),

-- Assign the segment based on the number of previous orders
orders_with_segment as (
    select
        order_date,
        customer_id,
        order_id,
        previous_orders_count,
        case
            when previous_orders_count = 0  then 'New'
            when previous_orders_count <= 3 then 'Returning'
            else                                 'VIP'
        end                     as order_segmentation
    from orders_with_previous_count
    where extract(year from order_date) = 2023
)

select * from orders_with_segment
order by order_date, customer_id
    );
  