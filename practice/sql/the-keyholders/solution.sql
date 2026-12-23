select count(distinct owner_id) as distinct_owners
from api_tokens
where year(issued) = 2026
