select user_id, count(view_id) as total_views
from page_views
where viewed_at > "2025-01-01 12:00:00" and viewed_at < "2025-12-29 12:00:00"
group by user_id
