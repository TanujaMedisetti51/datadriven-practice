-- select u.user_id, d.os_name, d.device_type, u.session_start
-- from user_sessions u
-- join devices d
-- on u.device_id = d.device_id
-- group by u.user_id,device_type

WITH session_devices AS (
    SELECT 
        u.user_id,
        d.os_name,
        d.device_type,
        u.session_start,
        MIN(d.device_type) OVER (PARTITION BY u.user_id) AS min_device,
        MAX(d.device_type) OVER (PARTITION BY u.user_id) AS max_device
    FROM user_sessions u
    JOIN devices d
        ON u.device_id = d.device_id
)
SELECT 
    user_id, 
    os_name, 
    device_type, 
    session_start
FROM session_devices
WHERE min_device <> max_device;


-- with cte as (select u.user_id, count(distinct d.device_type) as device_count
-- from user_sessions u
-- join devices d
-- on d.device_id = u.device_id
-- group by u.user_id
-- having count(distinct d.device_type) > 1)
-- select c.user_id, d.os_name,d.device_type,u.session_start
-- from cte c
-- join user_sessions u
-- on c.user_id = u.user_id
-- join devices d
-- on u.device_id = d.device_id
