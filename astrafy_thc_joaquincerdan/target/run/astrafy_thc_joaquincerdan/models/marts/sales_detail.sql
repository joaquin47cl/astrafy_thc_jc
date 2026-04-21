
  
    

    create or replace table `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`sales_detail`
      
    
    

    
    OPTIONS()
    as (
      with sales as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_sales`
),

-- Final sales detail table intended for external consumption (e.g. Looker)
final as (
    select
        order_date,
        customer_id,
        order_id,
        product_id,
        net_sales,
        qty
    from sales
    where extract(year from order_date) in (2022, 2023)
)

select * from final
    );
  