SELECT * FROM pizza.pizza_sales;

ALTER TABLE pizza.pizza_sales ADD order_date_new DATE;
UPDATE pizza.pizza_sales
SET order_date_new = STR_TO_DATE(order_date, '%m/%d/%Y');

ALTER TABLE pizza.pizza_sales DROP COLUMN order_date;
ALTER TABLE pizza.pizza_sales CHANGE order_date_new order_date DATE;

---- KPIs

select sum(total_price) as total_Revenue from pizza.pizza_sales;

Select sum(total_price)/count(distinct(order_id)) as Average_order_value from pizza.pizza_sales;

Select sum(quantity) as Total_piuzza_sold from pizza.pizza_sales;

Select count(distinct(order_id)) as Total_Orders from pizza.pizza_sales;

SELECT 
    CAST(
        SUM(quantity) AS DECIMAL(10,2)
    ) / CAST(
        COUNT(DISTINCT order_id) AS DECIMAL(10,2)
    ) AS Average_Pizza_Order
FROM pizza.pizza_sales;

-- Hourly Trend

SELECT 
    HOUR(order_time) AS order_hour, 
    SUM(quantity) AS Total_pizza_sold
FROM pizza.pizza_sales
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

-- weekly trend

SELECT 
    WEEK(order_date, 3) AS week_number,
    YEAR(order_date) AS order_year,
    COUNT(DISTINCT order_id) AS total_orders
FROM pizza.pizza_sales
GROUP BY YEAR(order_date), WEEK(order_date, 3)
ORDER BY order_year, week_number;

-- percentage of sales by pizza category

SELECT 
    pizza_category, 
    SUM(total_price) as total_sales, SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza.pizza_sales) as PCT
FROM pizza.pizza_sales
GROUP BY pizza_category;

SELECT 
    pizza_size, 
    cast(SUM(total_price) as decimal(10,2)) as total_sales, cast(SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza.pizza_sales) as decimal (10,2)) as PCT
FROM pizza.pizza_sales
GROUP BY pizza_size
order by PCT desc;

select pizza_name, sum(total_price) as total_revenue from pizza.pizza_sales
group by pizza_name
order by total_revenue desc
limit 5;

select pizza_name, sum(quantity) as total_quantity from pizza.pizza_sales
group by pizza_name
order by total_quantity desc
limit 5;

select pizza_name, count(distinct(order_id)) as Total_orders from pizza.pizza_sales
group by pizza_name
order by Total_orders desc
limit 5;






