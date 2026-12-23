USE SalesDB;
SELECT NAME FROM SYS.TABLES;

SELECT COUNT(*) AS Total_Orders from Sales;
SELECT SUM(sales) as 
Total_Sales, SUM(profit) as 
Total_Profit from sales;

select Region, SUM(sales) as
Total_Sales from Sales group by
Region Order by Total_Sales
desc;

Select category, SUM(sales) as 
Total_sales from Sales group by
category order by Total_sales 
desc;

select Payment_mode ,count(*)
as Total_orders,SUM(sales) as
Total_sales from sales group by
payment_mode order by
total_sales desc;

select datename(month,order_date) as
Month_Name,month(order_date) as month_No,
sum(sales) as Total_sales from sales group by datename(month,order_date),
month(order_date)
order by month_no;

select top 5 city, SUM(sales) as Total_sales from sales group by city order by Total_sales desc;

select customer_type , count(*)
as Total_orders ,sum(sales) as
total_sales from sales group by 
customer_type order by
total_sales desc;

select avg(sales) as
Avg_order_value from sales;

