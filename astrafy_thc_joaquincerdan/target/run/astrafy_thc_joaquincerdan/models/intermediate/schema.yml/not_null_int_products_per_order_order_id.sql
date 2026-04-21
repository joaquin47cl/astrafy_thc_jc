
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_id
from `astrafy-thc-joaquincerdan`.`astrafy_thc_int`.`int_products_per_order`
where order_id is null



  
  
      
    ) dbt_internal_test