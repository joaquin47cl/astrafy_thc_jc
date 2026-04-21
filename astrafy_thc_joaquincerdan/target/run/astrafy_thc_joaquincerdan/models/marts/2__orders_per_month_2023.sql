
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`2__orders_per_month_2023`
      
    
    

    
    OPTIONS()
    as (
      with orders as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
)

select
    extract(month from order_date)          as month_number,
    format_date('%B', order_date)           as month_name,
    count(order_id)                         as total_orders
from orders
where extract(year from order_date) = 2023
group by month_number, month_name
order by month_number
    );
  