
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_date
from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
where order_date is null



  
  
      
    ) dbt_internal_test