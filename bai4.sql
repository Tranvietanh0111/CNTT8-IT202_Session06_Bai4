-- cách 1
SELECT hotel_id,
count(case when status = 'completed' then 1 end) as total_completed,
avg(case when status = 'completed' then total_price end) as avg_price
from bookings
group by hotel_id
having count(case when status = 'completed' then 1 end) >= 50
and avg(case when status = 'completed' then total_price end) > 3000000;
/*
tốn RAM (lưu group trung gian)
tốn CPU (aggregate dư thừa)
 chậm query (scan + compute nhiều)
*/

-- cách 2
SELECT hotel_id,
count(*) as total_completed,
avg(total_price) as avg_price
from bookings
where status = 'completed'
group by hotel_id
having count(*) >= 50
and avg(total_price) > 3000000;
/*
giảm lượng row trước khi group
giảm RAM dùng cho aggregation
giảm CPU
*/