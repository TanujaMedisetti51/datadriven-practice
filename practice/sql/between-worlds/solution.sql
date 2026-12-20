-- select u.user_id, d.os_name, d.device_type, u.session_start
-- from user_sessions u
-- join devices d
-- on u.device_id = d.device_id
-- group by u.user_id,device_type


with cte as (select u.user_id, count(distinct d.device_type) as device_count
from user_sessions u
join devices d
on d.device_id = u.device_id
group by u.user_id
having count(distinct d.device_type) > 1)
select c.user_id, d.os_name,d.device_type,u.session_start
from cte c
join user_sessions u
on c.user_id = u.user_id
join devices d
on u.device_id = d.device_id
