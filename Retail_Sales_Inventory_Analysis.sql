select * from retail_sales_inventory_analysis limit(20)

--Q1. What is the overall sales and profitability performance of the business?

select
    count(distinct order_id) as total_orders,
    count(distinct customer_name) as total_customers,
    sum(quantity) as total_quantity,

    round(sum(sales)::numeric, 2) as total_sales,

    round(sum(profit)::numeric, 2) as total_profit,

    round(
        (
            sum(profit)::numeric
            / nullif(sum(sales)::numeric, 0)
        ) * 100,
        2
    ) as profit_margin_pct

from retail_sales_inventory_analysis;

--Q2. How have sales and profit changed over time?

select
    year,
	round(sum(sales)::numeric, 2) as total_sales,

	round(sum(profit)::numeric, 2) as total_profit,

	round(
         (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	) as profit_margin_pct

from retail_sales_inventory_analysis

group by year

order by year;

--Q3. Which categories and sub-categories contribute the most to profitability?

select
     category,
	 sub_category,
	 round(sum(sales)::numeric, 2) as total_sales,

	 round(sum(profit)::numeric, 2) as total_profit,

	 sum(quantity) as total_quantity,

	 round(
          (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	 ) as profit_margin_pct

from retail_sales_inventory_analysis

group by 
    category,
	sub_category

order by total_profit desc;

--Q4. Which customer segments generate the highest sales and profit?

select
     segment,
	 count(distinct customer_name) as total_customers,
	 count(distinct order_id) as total_orders,

	 round(sum(sales)::numeric, 2) as total_sales,

	 round(sum(profit)::numeric, 2) as total_profit,

	 round(
         (sum(profit) / nullif(sum(sales), 0) * 100)::numeric,2
	 ) as profit_margin_pct

from retail_sales_inventory_analysis

group by segment 

order by total_profit desc;

--Q5. Which markets and regions are the most profitable?

select
     market,
	 region,

	 round(sum(sales)::numeric, 2) as total_sales,

	 round(sum(profit)::numeric, 2) as total_profit,

	 round(
	     (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	 ) as profit_margin_pct

from retail_sales_inventory_analysis

group by 
    market,
	region

order by total_profit desc;
--Q6. How does discounting affect profitability?

select
    case
	    when discount = 0 then '0%'
		
		when discount <= 0.10 then '1-10%'
		
		when discount <= 0.20 then '11-20%'
		
		when discount <= 0.30 then '21-30%'

		else 'above 30%'
	end as discount_range,

	count(*) as total_records,

	round(sum(sales)::numeric, 2) as total_sales,

	round(sum(profit)::numeric, 2) as total_profit,

	round(
        (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	) as profit_margin_pct

from retail_sales_inventory_analysis

group by
    case
	    when discount = 0 then '0%'
		when discount <= 0.10 then '1-10%'
		when discount <= 0.20 then '11-20%'
		when discount <= 0.30 then '21-30%'

		else 'above 30%'
	end

order by min(discount);
		
--Q7. How does shipping mode affect delivery time, cost, and profitability?

select
     ship_mode,
	 count(distinct order_id) as total_orders,

	 round(avg(shipping_days)::numeric, 2) as avg_shipping_days,
	 
	 round(avg(shipping_cost)::numeric, 2) as avg_shipping_cost,

	 round(sum(sales)::numeric, 2) as total_sales,
	 
	 round(sum(profit)::numeric, 2) as total_profit

from retail_sales_inventory_analysis

group by ship_mode

order by avg_shipping_days;

--Q8. Which products are the most profitable?

select 
    product_id,
	product_name,
	category,
	sub_category,
	sum(quantity) as total_quantity,

	round(sum(sales)::numeric, 2) as total_sales,
	
	round(sum(profit)::numeric, 2) as total_profit,

	round(
        (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	) as profit_margin_pct

from retail_sales_inventory_analysis

group by
    product_id,
	product_name,
	category,
	sub_category

order by total_profit desc
limit(20);

--Q9. Which products generate high sales but negative profit?

with product_performance as (
   select
       product_id,
	   product_name,
	   category,
	   sub_category,
	   sum(sales) as total_sales,
	   sum(profit) as total_profit,
	   sum(quantity) as total_quantity
   from retail_sales_inventory_analysis
   group by 
       product_id,
	   product_name,
	   category,
	   sub_category
),

sales_threshold as (
    select
	    percentile_cont(0.75)
		within group (order by total_sales) as high_sales_threshold	
	from product_performance
)

select
    p.product_id,
	p.product_name,
	p.category,
	p.sub_category,
	p.total_quantity,
	
	round(p.total_sales::numeric, 2) as total_sales,
	
	round(p.total_profit::numeric, 2) as total_profit,

	round(
        (p.total_profit / nullif(p.total_sales, 0) * 100)::numeric, 2
	) as profit_margin_pct
from product_performance as p
cross join sales_threshold as s
where p.total_sales >= s.high_sales_threshold and p.total_profit < 0
order by p.total_sales desc;

--Q10. Which products are consistently loss_making?

select
    product_id,
	product_name,
	category,
	sub_category,
	sum(quantity) as total_quantity,

	round(sum(sales)::numeric, 2) as total_sales,
	
	round(sum(profit)::numeric, 2) as total_profit,

	round(
        (sum(profit) / nullif(sum(sales), 0) * 100)::numeric, 2
	) as profit_margin_pct

from retail_sales_inventory_analysis

group by
    product_id,
	product_name,
	category,
	sub_category

having sum(profit) < 0

order by total_profit asc;
