Use Pizza;

Select * from dbo.Pizza_Dataa;

KPI

# Total Revenue 

Select Sum(total_price) as Total_Revenue from Pizza_Dataa;= 817860.05083847

# AOV 

Select SUM(total_price)/ count(distinct order_id) from Pizza_Dataa ; = 38.3072623343546

# TOTAL PIZZA SOLD

Select Sum(quantity) from Pizza_Dataa; = 49574

# TOTAL ORDERS

Select count(distinct order_id) as total_order from Pizza_Dataa; = 21350 

# AVGR PIZZA PER ORDERR

Select cast(sum(quantity)as decimal (10,2))/count(distinct order_id) from Pizza_Dataa;= 2.3219672131147  

DAILY TRENDS FOR TOTAL ORDERSB 

Select DATENAME(DW,order_date) as order_day,Count(Distinct order_id) as total_orders from pizza_dataa
group by DATENAME(DW,order_date)

MONTH TRENDS 

Select DATENAME(Month,order_date) as month_name,Count(Distinct order_id) as total_orders from pizza_dataa
group by DATENAME(month,order_date)

% offv sales by category

SELECT
    pizza_category,
    SUM(total_price) * 100.0 /
    (SELECT SUM(total_price) FROM Pizza_Dataa) AS sales_percentage
FROM Pizza_Dataa
GROUP BY pizza_category;*/

# % of sales by pizza size

Select 
    pizza_size,
    Sum(total_price) *100 /
    (Select sum(total_price) from Pizza_Dataa) as sales
    from Pizza_Dataa
    group by pizza_size;

# total pizza sold by pizza category

Select 
    pizza_category,
    Sum(total_price) *100 /
    (Select sum(total_price) from Pizza_Dataa) as sales
    from Pizza_Dataa
    group by pizza_category;

# top 5 best sellers by revenue/(sumtotalqty), total  qty & total order

Select TOP 5 pizza_name,
Sum(total_price) as Revenue,
sum(quantity) as Total_Qty ,
Count(Distinct order_id) AS Total_order from Pizza_Dataa Group by pizza_name
ORDER by Revenue DESC;




