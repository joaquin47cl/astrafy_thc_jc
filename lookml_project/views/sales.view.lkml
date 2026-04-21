view: sales {
  sql_table_name: `astrafy-thc-joaquincerdan.astrafy_thc_marts.sales_detail` ;;

  dimension: pk {
    primary_key: yes
    hidden: yes
    type: string
    sql: CONCAT(CAST(${TABLE}.order_id AS STRING), '-', CAST(${TABLE}.product_id AS STRING)) ;;
  }

  dimension: order_id {
    type: number
    sql: ${TABLE}.order_id ;;
    label: "Order ID"
  }

  dimension: customer_id {
    type: number
    sql: ${TABLE}.customer_id ;;
    label: "Customer ID"
  }

  dimension: product_id {
    type: number
    sql: ${TABLE}.product_id ;;
    label: "Product ID"
  }

  dimension_group: order {
    type: time
    timeframes: [date, month, quarter, year]
    datatype: date
    sql: ${TABLE}.order_date ;;
    label: "Order"
  }

  measure: net_sales {
    type: sum
    sql: ${TABLE}.net_sales ;;
    label: "Total Net Sales"
    value_format_name: decimal_2
  }

  measure: total_qty {
    type: sum
    sql: ${TABLE}.qty ;;
    label: "Total Quantity"
  }

  measure: avg_qty {
    type: average
    sql: ${TABLE}.qty ;;
    label: "Average Quantity per Line"
    value_format_name: decimal_2
  }
}