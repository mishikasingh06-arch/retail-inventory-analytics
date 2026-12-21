SELECT
    date AS sale_date,
    EXTRACT(YEAR FROM CAST(date AS DATE)) AS sale_year,
    EXTRACT(MONTH FROM CAST(date AS DATE)) AS sale_month,
    store_id,
    region,
    product_id,
    category,
    weather_condition,
    seasonality,
    holiday_promotion,
    inventory_level,
    units_sold,
    units_ordered,
    demand_forecast,
    net_price,
    actual_revenue,
    stockout_units,
    stockout_loss,
    unsold_units,
    CASE 
        WHEN inventory_level = 0 THEN 'Full Stockout'
        WHEN stockout_units > 0 THEN 'Partial Stockout'
        WHEN unsold_units > 150 THEN 'Overstocked'
        ELSE 'Optimal'
    END AS inventory_status
FROM read_csv_auto('../clean_retail.csv')
