--1.Top 10 profitable products
SELECT TOP 10
product_name,
SUM(profit) AS total_profit
FROM [Cleaned Dataset]
GROUP BY product_name
ORDER BY total_profit DESC;


--2.TOP 10 Customers by Sales
SELECT TOP 10
customer_name,
SUM(sales) AS total_sales
FROM [Cleaned Dataset]
GROUP BY customer_name
ORDER BY total_sales DESC;

--3.Region_wise total Sales
SELECT
region,
SUM(sales) AS total_sales
FROM [Cleaned Dataset]
GROUP BY region
ORDER BY total_sales DESC;

--4.Category_wise Average Profit
SELECT
category,
AVG(profit) AS average_Profit
FROM [Cleaned Dataset]
GROUP BY category
ORDER BY average_profit DESC;

--5.Highest Discount Category
SELECT TOP 1
category,
AVG(Discount) AS average_discount
FROM [Cleaned Dataset]
GROUP BY category
ORDER BY average_discount DESC;

--6.Order_wise Negative Profit
SELECT
[order_id],
[product_name],
sales,
profit
FROM [Cleaned Dataset]
WHERE profit<0
ORDER BY profit ASC;

--7.Monthly Sales Trend(year_wise)
SELECT 
YEAR(Order_date) AS sales_year,
MONTH(order_date) AS sales_month,
SUM (sales) AS total_sales
FROM[Cleaned Dataset]
GROUP BY
YEAR(Order_date),
MONTH(Order_date)
ORDER BY
sales_year,
sales_month;
--8.Market_wise revenue Analysis
SELECT
market,
SUM(sales) AS total_revenue
FROM [Cleaned Dataset]
GROUP BY market
ORDER BY total_revenue DESC;


--9. Top Performing sub_categories
SELECT TOP 10
[sub_category],
SUM(sales) AS total_sales
FROM[Cleaned Dataset]
GROUP BY [sub_category]
ORDER BY total_sales DESC;

--10. Ship mode usage Analysis
SELECT
[ship_mode],
COUNT([order_id]) AS total_orders
FROM[Cleaned Dataset]
GROUP BY [ship_mode]
ORDER BY total_orders DESC;


