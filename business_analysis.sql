create database sales_analysis;
use sales_analysis;

select * from df_orders;

-- find the top 10 highest revenue generating product
SELECT product_id,SUM(quantity * sale_price) AS total_revenue
FROM df_orders
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 10;
-- find the top 5  highest selling product in each region
with cte as ( 
select region,product_id,SUM(quantity) as sales 
from df_orders 
group by region,product_id)
select * from (
select * , row_number() over (partition by region order by sales desc) as rn
from cte) A
where rn<=5

-- find monts over months comparision for 2022 and 2023 sales eg: jan 2022 vs 2023

SELECT 
    MONTH(order_date) AS month_num,
    SUM(CASE WHEN YEAR(order_date) = 2022 THEN sale_price ELSE 0 END) AS sales_2022,
    SUM(CASE WHEN YEAR(order_date) = 2023 THEN sale_price ELSE 0 END) AS sales_2023
FROM df_orders
GROUP BY MONTH(order_date) 	
ORDER BY month_num;

-- FOR EACH CATEGORY WHICH MONTH HAD HIGHEST SALES 
WITH cte AS (
    SELECT 
        category,
        MONTH(order_date) AS month_num,
        YEAR(order_date) AS year_num,
        SUM(sale_price) AS sales
    FROM df_orders
    GROUP BY category, MONTH(order_date), YEAR(order_date)

)
SELECT * FROM (
    SELECT *,
        ROW_NUMBER() OVER (PARTITION BY category ORDER BY sales DESC) AS rn
    FROM cte
) A
WHERE rn = 1;



-- which sub category had highest growth by profit in 2023 compare to 2022

with cte as (
    select sub_category, year(order_date) as order_year,
           sum(sale_price) as sales
    from df_orders
    group by sub_category, year(order_date)
    -- order by year(order_date), month(order_date)
),
cte2 as (
    select sub_category,
           sum(case when order_year = 2022 then sales else 0 end) as sales_2022,
           sum(case when order_year = 2023 then sales else 0 end) as sales_2023
    from cte
    group by sub_category
)

select *
,	(sales_2023 - sales_2022)
from cte2
order by (sales_2023 - sales_2022) desc
limit 1;