
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select qty_product
from `astrafy-thc-joaquincerdan`.`astrafy_thc_int`.`int_products_per_order`
where qty_product is null



  
  
      
    ) dbt_internal_test