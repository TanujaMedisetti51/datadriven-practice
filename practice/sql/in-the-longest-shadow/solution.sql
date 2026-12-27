SELECT 
    content_id,
    title,
    content_type,
    duration_seconds,
    creator_id,
    publish_date,
    MAX(duration_seconds) OVER () - duration_seconds AS diff_from_longest
FROM content_items;
