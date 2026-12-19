-- 1 Find duplicate email addresses.
select
	email,
	count(*) as total
from raw_customer_import
group by email 
having count(*) > 1 
order by  email ;

with cte_remove_duplicate as ( -- removing duplicate  emails 
select
	*,
	row_number() over(partition by email order by imported_at asc) as xy
from raw_customer_import
)
select
	customer_id,
	email,
	city,
	imported_at
from cte_remove_duplicate  
where xy = 1 ;



-- 2 Count how many times each customer name appears. and remove deduplicate

select
	customer_name,
	count(*) as total
from raw_customer_import 
group by customer_name
order by customer_name asc ;

with cte_dup as (
select
	*,
	row_number() over( partition by customer_name order by imported_at asc ) as total
from raw_customer_import
)
select
	*
from cte_dup 
where total = 1 ;


-- 3 Identify duplicate customers using both name and email.

select
	customer_name,
	email,
	count(*) as total
from raw_customer_import
group by customer_name,
			email
having count(*) > 1 
order by customer_name asc; 

with cte_dup as (
select
	*,
	row_number () over(partition by customer_name,email order by imported_at asc ) as total
from raw_customer_import 
)
select
	customer_name,
	email,
	city,
	imported_at
from cte_dup
where total = 1 ;



-- 4 Use ROW_NUMBER() to keep the earliest imported record for each email.

with cte_dup as (
select
	*,
	row_number() over(partition by email order by imported_at asc) as total
from raw_customer_import
)
select
	*
from cte_dup
where total = 1 ;


-- 5 Remove duplicate records while keeping the latest imported record for each customer.

with cte_dup as (

select
	*,
	row_number() over(partition by customer_id order by imported_at desc) as total
from raw_customer_import
)
select
	*
from cte_dup
where total = 1 ;
