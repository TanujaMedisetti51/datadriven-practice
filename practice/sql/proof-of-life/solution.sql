select server_name, max(log_timestamp) as last_activity
from server_logs
group by server_name
order by last_activity desc
