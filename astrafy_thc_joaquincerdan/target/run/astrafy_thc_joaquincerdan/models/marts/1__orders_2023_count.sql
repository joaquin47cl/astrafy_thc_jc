
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`1__orders_2023_count`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
)

select
    count(order_id) as total_orders
from orders
where extract(year from order_date) = 2023
    );
  