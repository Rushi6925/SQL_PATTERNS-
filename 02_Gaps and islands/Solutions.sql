-- Gaps and Islands

-- Table: events

-- Find the first activity date for each customer.
with  cte_dis as (
select distinct 
	customer_id ,
	event_timestamp
from events 
order by customer_id 
)
, cte_grp as (
select
	customer_id,
	event_timestamp,
	row_number() over(partition by customer_id order by event_timestamp asc ) as numbers
from cte_dis 
)
select
	customer_id,
	event_timestamp
from cte_grp
where numbers = 1 
order by customer_id asc  , event_timestamp asc ;


-- Count distinct activity dates for each customer.
with cte_info as (
select
	customer_id ,
	event_timestamp
from events  
) , cte_dis as (
select
	customer_id,
	count( distinct Date(event_timestamp) )  as dates
from cte_info 
group by customer_id 
)
select
	customer_id,dates
from cte_dis;

-- Identify consecutive activity days for each customer.

with cte_info as (
select distinct 
	customer_id,
	date(event_timestamp) as dates
from events 
), cte_islands as (
select
	customer_id,
	dates,
	row_number () over(partition by customer_id order by dates ) as rn
from cte_info 
), cte_grp  as (
select
	customer_id ,
	date(dates) as act_date,
	date(dates) - (rn * interval '1 day') as grp 
from cte_islands 
)
select
	customer_id,
	grp,
	max(act_date) as maxx,
	min(act_date) as minn,
	count(*) as streak
from cte_grp 
group by customer_id ,
			grp 
having count(*) > 1 
order by customer_id asc ; 

-- Find gaps between consecutive activity dates.

with cte_act as (

select distinct
	customer_id,
	date(event_timestamp) as activity_date
from events 

) ,  cte_previous_date as (

select
	customer_id,
	activity_date,
	lag(activity_date) over(partition by customer_id order by activity_date) as previous_date
from cte_act
)
select
	*,
	activity_date - previous_date as gap 
from cte_previous_date
where activity_date - previous_date > 1 ; 

-- Find the longest consecutive daily activity streak for every customer.

with cte_dup as (

select distinct 
	customer_id,
	date(event_timestamp) as dates
from events 
) , cte_rn as (

select
	*,
	row_number () over(partition by customer_id  order by dates ) as rn
from cte_dup
) , cte_grp as (

select
	customer_id,
	dates,
	dates - rn::int as grp
from cte_rn
) ,cte_st as (
select
	customer_id,
	grp,
	max(dates) as maxx,
	min(dateS) as minn,
	count(*) as streak
from cte_grp
group by customer_id , grp 

), longest_st as (

select
	*,
	max(streak) over(partition by customer_id) as longest_streak 
from cte_st
)
select
	*
from longest_st
where streak = longest_streak 
order by customer_id ; 




