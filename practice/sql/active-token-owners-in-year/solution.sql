select count(distinct owner_id) as distinct_owners
from api_tokens
where token_id is not null and issued >= "2026-01-01" and issued < "2027-01-01"
