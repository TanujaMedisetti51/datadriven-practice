select ad_campaign, count(impression_id) as impressions,
sum(revenue) as total_revenue, round(sum(clicked) * 100.0/nullif(count(impression_id),0),1) as ctr
from ad_impressions
group by ad_campaign
having count(impression_id) > 15
order by ctr desc
