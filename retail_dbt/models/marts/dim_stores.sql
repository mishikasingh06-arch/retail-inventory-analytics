SELECT
    store_id,
    MIN(region) AS primary_region
FROM read_csv_auto('../clean_retail.csv')
GROUP BY store_id
ORDER BY store_id
