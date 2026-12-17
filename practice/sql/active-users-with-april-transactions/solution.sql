-- select count(transaction_id) as active_users_with_transactions
-- group by user_id
-- ftom transactions
select count(distinct u.user_id) as active_users_with_transactions
from transactions t
join users u
on t.user_id = u.user_id
where u.account_status = 'active' and t.transaction_date >= '2026-04-01' AND t.transaction_date < '2026-05-01'
