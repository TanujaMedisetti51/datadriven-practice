select user_id, count(session_id) as total_sessions
from user_sessions
group by user_id
having count(session_id) >(    SELECT COUNT(session_id) * 1.0 / COUNT(DISTINCT user_id)
from user_sessions)
order by total_sessions desc, user_id
