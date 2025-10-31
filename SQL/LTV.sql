-- Рассчитываем величину комиссии с каждого заказа, отбираем заказы по дате и городу
WITH orders AS (
    SELECT 
        analytics_events.rest_id,
        analytics_events.city_id,
        revenue * commission AS commission_revenue
    FROM analytics_events
    JOIN cities ON analytics_events.city_id = cities.city_id
    WHERE revenue IS NOT NULL
      AND log_date BETWEEN '2021-05-01' AND '2021-06-30'
      AND city_name = 'Саранск'
),

means AS (
    SELECT 
        rest_id,
       round(SUM(commission_revenue)::numeric, 2) AS LTV
    FROM orders
    GROUP BY rest_id
)

SELECT
    m.rest_id,
    p.chain AS "Название сети",
    p.type AS "Тип кухни",
    m.LTV
FROM means m
JOIN partners p USING (rest_id)
ORDER BY m.LTV DESC
limit 3
