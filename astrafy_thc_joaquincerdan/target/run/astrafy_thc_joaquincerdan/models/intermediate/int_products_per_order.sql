

  create or replace view `astrafy-thc-joaquincerdan`.`astrafy_thc_int`.`int_products_per_order`
  OPTIONS()
  as with sales as (
    select * from `astrafy-thc-joaquincerdan`.`astrafy_thc_staging`.`stg_sales`
),

-- Sum the total quantity of products per order
final as (
    select
        order_id,
        sum(qty)    as qty_product
    from sales
    group by order_id
)

select * from final;

