-- Part 1: Data Profiling & Data Cleaning
alter table carsales
alter column invoice_date type date
using to_date(invoice_date, 'MM/DD/YYYY');

-- Null handling
update carsales
set client_type = 'Individual'
where client_type = 'NULL';

update carsales
set client_size = 'Medium'
where client_type = 'Dealer' and client_size = 'NULL';

update carsales
set client_size = 'Small'
where client_type = 'Wholesaler' and client_size = 'NULL';

-- Model and vehicle type of each car brands 
select distinct
	make,
	model,
	vehicle_type
from carsales 
order by 1, 2, 3;

select 
	count(invoice_number) as number_of_transaction
from carsales;

-- Duplicate invoices
select 
	invoice_number,
	count(invoice_number) as duplicate_invoice
from carsales
group by 1
having count(invoice_number) > 1;

-- Two invoices have the same Invoice Date, so customer buys two cars
select * from carsales where invoice_number = '500B375B-C86D-4023-A9F1-B6E8095AB7D3';
select * from carsales where invoice_number = 'CFC6726D-1522-4981-BC6B-766AE2C6EED0';

-- Customer infromations
select
	client_name,
	client_type,
	count(*) as number_of_transactions
from carsales
group by client_name, client_type
order by
	client_type,
	number_of_transactions desc,
	client_name
;
-- Part 2: Sales Perfomance Analyst
-- Total car revenue, number of car sold and average car price
select 
	sum(sale_price) as total_car_revenue,
	count(line_item) as car_sold,
	round(avg(sale_price), 1) as avg_price_car
from carsales;

-- Revenue grownth rate YoY
with year_sale_cte as(
select
	year,
	sum(sale_price) as total_sale_of_year
from carsales
group by year
order by year
)
select
	year,
	total_sale_of_year,
	change_each_year,
	round(change_each_year * 100.00 / total_sale_of_year, 2) as yoy_pct
from(
	select
		year,
		total_sale_of_year,
		total_sale_of_year - lag(total_sale_of_year) over(order by year) as change_each_year
	from year_sale_cte
);

-- Months that have the highest and lowest sales
with month_sale_cte as (
select
	extract(month from invoice_date) as month,
	sum(sale_price) as total_sale_of_month
from carsales
where year = 2012
group by 1
order by 1
)
select
	month,
	total_sale_of_month,
	case
		when rnk = 1 then 'Highest sale'
		when rnk = 12 then 'Lowest sale'
	end sale_rnk
from (
	select
		month,
		total_sale_of_month,
		dense_rank() over(order by total_sale_of_month desc) as rnk
	from month_sale_cte
	)
where rnk = 12 or rnk = 1;

-- Part 3: Customer Analyst
-- Types of customer
select
	client_type,
	client_size,
	count(*) as total
from carsales
group by client_type, client_size
order by client_type, total desc;

-- Percentage of each country
select
	country_iso_code as country_market,
	count(*) as car_sold,
	round(count(*) * 100.00 / (select count(*) from carsales), 1) as pct
from carsales 
group by country_market
order by car_sold desc

-- Customer segments account for the largest share of revenue
select
	client_type,
	client_size,
	contribution
from(
select
	client_type,
	client_size,
	sum(sale_price) as contribution,
	row_number() over(partition by client_type order by sum(sale_price) desc) as rnk
from carsales
group by 1, 2)
where rnk = 1;

-- Part 4: Product Analyst
-- Car brands revenue contribution 
select
	distinct make as car_brand,
	sum(sale_price) filter(where year=2012) over(partition by make)  as revenue_contribution_2012,
	sum(sale_price) filter(where year=2013) over(partition by make)  as revenue_contribution_2013,
	sum(sale_price) filter(where year=2014) over(partition by make)  as revenue_contribution_2014,
	sum(sale_price) filter(where year=2015) over(partition by make)  as revenue_contribution_2015
from carsales
order by car_brand;

-- Top 10 best-selling vehicle model
with model_contribution_cte as(
select
	make,
	model,
	sum(sale_price) as contribution
from carsales
group by make, model
order by make, model
),
model_rnk_cte as(
select
	make,
	model,
	contribution,
	dense_rank() over(order by contribution desc) as contribution_rnk
from model_contribution_cte
)
select * from model_rnk_cte
where contribution_rnk between 1 and 10
order by contribution_rnk;

-- Which car brand has the highest average sale price
select
	make as car_brand,
	round(avg(sale_price), 1) as avg_price,
	dense_rank() over(order by avg(sale_price) desc) as rnk
from carsales
group by make
order by avg_price desc;

-- Vehicle type that exists the most in the market
with vehicle_cte as(
select
	country_iso_code as country_market,
	vehicle_type,
	count(vehicle_type) as quantity
from carsales 
group by country_market, vehicle_type 
order by country_market, quantity desc
)
select 
	vehicle_type,
	sum(quantity) as total,
	sum(quantity) * 100.00 / (select sum(quantity) from vehicle_cte) as vehicle_type_pct
from vehicle_cte
group by vehicle_type
order by 2 desc; 