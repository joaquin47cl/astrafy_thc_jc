view: orders {
  sql_table_name: `astrafy-thc-joaquincerdan.astrafy_thc_marts.exercise_4` ;;

  dimension: order_id {
    primary_key: yes
    type: number
    sql: ${TABLE}.order_id ;;
    label: "Order ID"
  }

  dimension: customer_id {
    type: number
    sql: ${TABLE}.customer_id ;;
    label: "Customer ID"
  }

  dimension_group: order {
    type: time
    timeframes: [date, month, quarter, year]
    datatype: date
    sql: ${TABLE}.order_date ;;
    label: "Order"
  }

  dimension: net_sales_value {
    type: number
    sql: ${TABLE}.net_sales ;;
    label: "Net Sales"
    value_format_name: decimal_2
  }

  dimension: qty_product_value {
    type: number
    sql: ${TABLE}.qty_product ;;
    label: "Quantity of Products"
  }

  measure: net_sales {
    type: sum
    sql: ${TABLE}.net_sales ;;
    label: "Total Net Sales"
    value_format_name: decimal_2
  }

  measure: avg_net_sales {
    type: average
    sql: ${TABLE}.net_sales ;;
    label: "Average Net Sales"
    value_format_name: decimal_2
  }

  measure: qty_product {
    type: sum
    sql: ${TABLE}.qty_product ;;
    label: "Total Quantity of Products"
  }

  measure: avg_qty_product {
    type: average
    sql: ${TABLE}.qty_product ;;
    label: "Average Quantity of Products per Order"
    value_format_name: decimal_2
  }

  measure: order_count {
    type: count
    sql: ${TABLE}.order_id ;;
    label: "Number of Orders"
  }
}