SELECT
  log_date,
  ROUND(
    COUNT(DISTINCT user_id) FILTER (WHERE event = 'order') 
    / COUNT(DISTINCT user_id)::numeric, 
    2
  ) AS CR
FROM analytics_events
JOIN cities USING(city_id)
WHERE log_date BETWEEN '2021-05-01' AND '2021-07-01'
  AND city_name = 'Саранск'
GROUP BY log_date
ORDER BY log_date 
LIMIT 10;
