select i.content_type, count(v.view_id) as view_count
from content_items i
join content_views v
on i.content_id = v.content_id
group by i.content_type
