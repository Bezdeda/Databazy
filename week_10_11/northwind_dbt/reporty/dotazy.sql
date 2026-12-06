SELECT month_start, order_count, units
FROM northwind_reporting.rpt_orders_by_month ORDER BY month_start;

SELECT country, order_count
FROM northwind_reporting.rpt_orders_by_country ORDER BY order_count DESC, country LIMIT 10;

SELECT category_name, units, order_count
FROM northwind_reporting.rpt_units_by_category ORDER BY units DESC, category_name;
