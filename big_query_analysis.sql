SELECT 
    product_name,
    category,
    COUNT(*) AS total_days_tracked,
    SUM(CASE WHEN is_out_of_stock = TRUE THEN 1 ELSE 0 END) AS out_of_stock_days,
    ROUND(AVG(stock_left), 1) AS avg_daily_stock
FROM `quick_commerce_db.daily_tracker`
GROUP BY product_name, category
ORDER BY out_of_stock_days DESC, avg_daily_stock ASC;



SELECT 
    category,
    CASE 
        WHEN EXTRACT(DAYOFWEEK FROM date) IN (1, 7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    ROUND(AVG(discount_pct), 2) AS avg_discount_pct,
    ROUND(AVG(selling_price), 2) AS avg_selling_price
FROM `quick_commerce_db.daily_tracker`
GROUP BY category, day_type
ORDER BY category, day_type;



SELECT 
    date,
    product_name,
    selling_price AS today_price,
    LAG(selling_price) OVER (PARTITION BY product_id ORDER BY date) AS yesterday_price,
    ROUND(selling_price - LAG(selling_price) OVER (PARTITION BY product_id ORDER BY date), 2) AS price_change
FROM `quick_commerce_db.daily_tracker`
WHERE product_id = 'P005'
ORDER BY date;
