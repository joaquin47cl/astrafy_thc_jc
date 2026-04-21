
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select customer_id
from `astrafy-thc-joaquincerdan`.`astrafy_thc_marts`.`exercise_5`
where customer_id is null



  
  
      
    ) dbt_internal_test