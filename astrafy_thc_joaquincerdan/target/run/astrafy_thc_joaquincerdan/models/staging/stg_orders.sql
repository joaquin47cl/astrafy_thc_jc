

  create or replace view `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_orders`
  OPTIONS()
  as with source as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_raw`.`orders_recrutement`
),

renamed as (
    select
        date_date       as order_date,
        customers_id    as customer_id,
        orders_id       as order_id,
        net_sales
    from source
)

select * from renamed;

