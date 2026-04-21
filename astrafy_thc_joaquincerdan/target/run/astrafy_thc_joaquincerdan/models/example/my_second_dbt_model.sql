

  create or replace view `astrafy-thc-joaquincerdan`.`astrafy_thc`.`my_second_dbt_model`
  OPTIONS()
  as -- Use the `ref` function to select from other models

select *
from `astrafy-thc-joaquincerdan`.`astrafy_thc`.`my_first_dbt_model`
where id = 1;

