# Total Revenue

SELECT sum(total_price) AS Total_Revene FROM pizza_sales;

# Average Order Value

SELECT ROUND(SUM(total_price)/COUNT(DISTINCT order_id),2) AS Average_Order_Value FROM pizza_sales;

# Total Quantity Sold

SELECT SUM(quantity) as Total_Pizzas_Sold FROM pizza_sales;

-- Sales Percentage by Category for a single month

SELECT
    pizza_category AS Category,
    SUM(total_price) AS Total_Sales,
    -- Window function calculates the total sales for ALL January filtered rows
    ROUND(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (),2) AS Sales_Percentage_January
FROM
    pizza_sales
WHERE
    -- Use the correct function to filter for January (Month 1)
    MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) = 1
GROUP BY
    pizza_category
ORDER BY
    Sales_Percentage_January DESC;
    
-- Percentage of Sales by Pizza Category

SELECT 
	pizza_category AS Category, 
	SUM(total_price) AS Total_Sales, 
	ROUND(
		SUM(total_price)*100/(
			SELECT SUM(total_price) 
            FROM pizza_sales), 2
            ) AS Sales_Percentage
FROM pizza_sales
GROUP BY pizza_category
ORDER BY Sales_Percentage;

-- Sales Percentage by Size for a single month

SELECT
    pizza_size AS Size,
    SUM(total_price) AS Total_Sales,
    -- Window function calculates the total sales for ALL January filtered rows
    ROUND(SUM(total_price) * 100.0 / SUM(SUM(total_price)) OVER (),2) AS Sales_Percentage_January
FROM
    pizza_sales
WHERE
    MONTH(STR_TO_DATE(order_date, '%d-%m-%Y')) = 1     -- Use the correct function to filter for January (Month 1)
GROUP BY
    pizza_size
ORDER BY
    Sales_Percentage_January DESC;
    
-- Sales Percentage by Size

SELECT 
	pizza_size AS Size, 
	SUM(total_price) AS Total_Sales, 
	ROUND(SUM(total_price)*100/ (SELECT SUM(total_price) FROM pizza_sales), 2) AS Sales_Percentage
FROM pizza_sales
GROUP BY Size
Order by Sales_Percentage;

-- Top 5 Ordered Pizzas

SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC LIMIT 5;

-- Bottom 5 Ordered Pizzas

SELECT pizza_name, COUNT(DISTINCT order_id) AS Total_Orders FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders LIMIT 5;

-- Top 5 Pizzas by Most Quantity Sold

SELECT pizza_name, SUM(quantity) AS Total_Quantity FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity DESC LIMIT 5;

-- Bottom 5 Pizzas by Least Quantity Sold

SELECT pizza_name, SUM(quantity) AS Total_Quantity FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Quantity LIMIT 5;

-- Top 5 Best Selling Pizzas

SELECT pizza_name, SUM(total_price) AS Total_Revenue FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC LIMIT 5;

-- Bottom 5 Least selling Pizzas

SELECT pizza_name, SUM(total_price) AS Total_Revenue FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue Limit 5;

-- DAILY TREND OF ORDERS

SELECT
    DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY order_day
ORDER BY Total_Orders DESC;

-- MONTHLY TREND OF ORDERS

SELECT
    MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y'))  AS order_month,
    COUNT(DISTINCT order_id)AS Total_Orders
FROM pizza_sales
GROUP BY
    MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y'))
ORDER BY Total_Orders DESC;



