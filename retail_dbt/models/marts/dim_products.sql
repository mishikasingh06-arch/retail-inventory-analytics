SELECT
    product_id,
    MIN(category) AS primary_category,
    ROUND(AVG(price), 2) AS avg_base_price,
    ROUND(AVG(competitor_pricing), 2) AS avg_competitor_price
FROM read_csv_auto('../clean_retail.csv')
GROUP BY product_id
ORDER BY product_id
