view: orders_segmented {
  sql_table_name: `astrafy-thc-joaquincerdan.astrafy_thc_marts.exercise_6` ;;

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

  dimension: order_segmentation {
    type: string
    sql: ${TABLE}.order_segmentation ;;
    label: "Order Segmentation"
  }

  dimension: net_sales_value {
    type: number
    sql: ${TABLE}.net_sales ;;
    label: "Net Sales"
    value_format_name: decimal_2
  }

  measure: net_sales {
    type: sum
    sql: ${TABLE}.net_sales ;;
    label: "Total Net Sales"
    value_format_name: decimal_2
  }

  measure: order_count {
    type: count
    sql: ${TABLE}.order_id ;;
    label: "Number of Orders"
  }

  measure: new_orders {
    type: count
    sql: ${TABLE}.order_id ;;
    filters: {
      field: order_segmentation
      value: "New"
    }
    label: "New Orders"
  }

  measure: returning_orders {
    type: count
    sql: ${TABLE}.order_id ;;
    filters: {
      field: order_segmentation
      value: "Returning"
    }
    label: "Returning Orders"
  }

  measure: vip_orders {
    type: count
    sql: ${TABLE}.order_id ;;
    filters: {
      field: order_segmentation
      value: "VIP"
    }
    label: "VIP Orders"
  }
}