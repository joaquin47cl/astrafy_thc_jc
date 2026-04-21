connection: "bigquery_astrafy"

include: "../views/*.view.lkml"

explore: orders {
  label: "Orders 2022-2023"
  description: "Orders and sales data for 2022 and 2023, including customer segmentation for 2023"

  join: sales {
    type: left_outer
    sql_on: ${orders.order_id} = ${sales.order_id} ;;
    relationship: one_to_many
  }

  join: orders_segmented {
    type: left_outer
    sql_on: ${orders.order_id} = ${orders_segmented.order_id} ;;
    relationship: one_to_one
  }
}