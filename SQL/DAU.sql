select 
log_date, 
count(distinct user_id) as DAU
from analytics_events
join cities using(city_id)
where log_date between '01.05.2021' and '01.07.2021' and city_name = 'Саранск' and event = 'order'
group by log_date
order by log_date 
limit 10