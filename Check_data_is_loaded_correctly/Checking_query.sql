-- Checking data is loaded properly 

select 'employees' as tablename , count(*) as total from employees
union all
select 'customers' as tablename , count(*) as total from customers
union all
select 'events' as tablename , count(*) as total from events
union all
select 'order_items' as tablename , count(*) as total from order_items
union all
select 'orders' as tablename , count(*) as total from orders
union all
select 'products' as tablename , count(*) as total from products
union all
select 'promotions' as tablename , count(*) as total from promotions
union all
select 'raw_customer_import' as tablename , count(*) as total from raw_customer_import ; 

